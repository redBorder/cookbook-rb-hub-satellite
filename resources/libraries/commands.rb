module HubSatellite
  module Commands
    def default_satellite_commands
      {
        'service_ctl' => {
          'executable' => '/usr/bin/systemctl',
          'args' => ['$action', '$service'],
          'param_rules' => {
            'action' => {
              'allowed_values' => %w(status restart reload),
              'required' => true,
            },
            'service' => {
              'regex' => '^[a-zA-Z0-9_-]+$',
              'required' => true,
            },
          },
          'timeout_seconds' => 30,
        },
        'cat_log' => {
          'type' => 'file_read',
          'allowed_paths' => [
            '/var/log/kafka/*.log',
            '/var/log/syslog',
          ],
          'max_bytes' => 524288,
        },
      }
    end

    # Lets redborder-webui manage its ephemeral config-backup FTP/SFTP
    # accounts on a node it can't SSH into (a client proxy), through
    # cookbook-vsftpd's account script. Every argument is checked here and
    # again by the script itself. read's output (gzipped, base64) is capped
    # below the hub's 512 KB message limit; write takes its content on stdin,
    # which needs redborder-satellite's stdin_param support.
    def ftp_backup_satellite_commands
      script = '/usr/lib/redborder/bin/rb_ephemeral_ftp_account.sh'
      username = { 'regex' => '^ftp-[0-9a-f]{20}$', 'required' => true }
      filename = { 'regex' => '^[A-Za-z0-9][A-Za-z0-9._-]{0,127}$', 'required' => true }
      {
        'ftp_backup_account_create' => {
          'executable' => script,
          'args' => ['create'],
          'timeout_seconds' => 30,
        },
        'ftp_backup_account_delete' => {
          'executable' => script,
          'args' => ['delete', '$username'],
          'param_rules' => { 'username' => username },
          'timeout_seconds' => 30,
        },
        'ftp_backup_file_read' => {
          'executable' => script,
          'args' => ['read', '$username', '$filename'],
          'param_rules' => { 'username' => username, 'filename' => filename },
          'max_bytes' => 491520,
          'timeout_seconds' => 60,
        },
        'ftp_backup_file_write' => {
          'executable' => script,
          'args' => ['write', '$username', '$filename'],
          'stdin_param' => 'content',
          'param_rules' => {
            'username' => username,
            'filename' => filename,
            'content' => { 'regex' => '^[A-Za-z0-9+/=]+$', 'required' => true },
          },
          'timeout_seconds' => 60,
        },
      }
    end

    # Lets redborder-webui back up network devices only a client proxy can
    # reach: redborder-proxy's rb_device_shell opens an interactive SSH shell
    # on the device and prints the session transcript. The request (with the
    # device password) goes on stdin, never in args, and is validated by the
    # script itself. Its output (gzipped, base64) is capped below the hub's
    # 512 KB message limit. The script ends the session on its own (connect
    # plus max_session, at most 600s, the longest a hub /dispatch waits), so
    # timeout_seconds is only a backstop.
    # Lets redborder-webui run vulnerability scans from a client proxy with
    # redborder-scanner's rb-scanner engine. scanner_start reads the job (with
    # the per-run callback token) on stdin, validates it and starts the scan
    # detached, so it returns at once; the engine reports to the webui over
    # HTTPS by itself. The job is JSON built by the webui: it is only checked
    # here to be a JSON object, rb-scanner validates every field.
    def scanner_satellite_commands
      engine = '/usr/lib/redborder/bin/rb-scanner'
      {
        'scanner_start' => {
          'executable' => engine,
          'args' => ['start'],
          'stdin_param' => 'job',
          'param_rules' => { 'job' => { 'regex' => '^\\{[\\s\\S]+\\}$', 'required' => true } },
          'timeout_seconds' => 30,
        },
        'scanner_cancel' => {
          'executable' => engine,
          'args' => ['cancel', '-run-id', '$run_id'],
          'param_rules' => { 'run_id' => { 'regex' => '^[0-9]{1,12}$', 'required' => true } },
          'timeout_seconds' => 30,
        },
        'scanner_status' => {
          'executable' => engine,
          'args' => ['status'],
          'timeout_seconds' => 15,
        },
      }
    end

    # Lets redborder-webui manage the quarantine of a mail gateway
    # (redborder-mailgateway's rb_mail_quarantine) without ssh. The script runs
    # as rb_filter, the owner of the quarantined mails, and prints its result
    # as JSON. Mail ids are <sensor_uuid>_<number>, comma separated, or 'all'.
    def mail_quarantine_satellite_commands
      runuser = ['/usr/sbin/runuser', '-u', 'rb_filter', '--', '/usr/lib/redborder/bin/rb_mail_quarantine']
      mails = {
        'regex' => '^(all|[0-9a-f-]{36}_[0-9]{1,25}(,[0-9a-f-]{36}_[0-9]{1,25})*)$',
        'required' => true,
      }
      {
        'mail_quarantine_list' => {
          'executable' => runuser.first,
          'args' => runuser.drop(1) + ['--list', '--json'],
          'max_bytes' => 491520,
          'timeout_seconds' => 30,
        },
        'mail_quarantine_release' => {
          'executable' => runuser.first,
          'args' => runuser.drop(1) + ['--release', '--json', '--mails', '$mails'],
          'param_rules' => { 'mails' => mails },
          'timeout_seconds' => 120,
        },
        'mail_quarantine_drop' => {
          'executable' => runuser.first,
          'args' => runuser.drop(1) + ['--drop', '--json', '--mails', '$mails'],
          'param_rules' => { 'mails' => mails },
          'timeout_seconds' => 60,
        },
      }
    end

    # Status of the local redborder-monitor (errors per sensor and monitor) for
    # Monitor > redborder-monitor of the webui. Fixed arguments, no params: it
    # only asks the daemon for the counters it keeps ("status", never "reset").
    # Under the hub's 512 KB message limit (about a thousand sensors).
    def monitor_status_satellite_commands
      {
        'monitor_status' => {
          'executable' => '/usr/bin/redborder-monitor',
          'args' => ['-t', '-c', '/etc/redborder-monitor/config.json'],
          'max_bytes' => 491520,
          'timeout_seconds' => 10,
        },
      }
    end

    def device_shell_satellite_commands
      {
        'device_shell' => {
          'executable' => '/usr/lib/redborder/bin/rb_device_shell',
          'stdin_param' => 'request',
          'param_rules' => { 'request' => { 'required' => true } },
          'max_bytes' => 491520,
          'timeout_seconds' => 600,
        },
      }
    end
  end
end
