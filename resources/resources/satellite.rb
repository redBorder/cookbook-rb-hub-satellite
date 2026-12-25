# Cookbook:: rb-hub-satellite
# Resource:: satellite

unified_mode true

resource_name :rbsat_config
provides :rbsat_config

actions :add, :remove
default_action :add

attribute :user, kind_of: String, default: 'redborder-satellite'
attribute :config_dir, kind_of: String, default: '/etc/redborder-satellite'
attribute :hub_url, kind_of: String, default: lazy { "wss://redborder-hub.#{node['redborder']['cdomain']}/ws" }
# Registration token of the hub cluster, only used to enrol the satellite key.
# There is intentionally no default value.
attribute :auth_token, kind_of: String, default: ''
attribute :private_key_path, kind_of: String, default: '/etc/redborder-satellite/redborder-satellite.key'
attribute :agent_id, kind_of: String, default: lazy { node['hostname'] }
attribute :insecure_skip_verify, kind_of: [TrueClass, FalseClass], default: true
attribute :commands, kind_of: Hash, default: {}
# Also register the config-backup FTP account commands
# (HubSatellite::Commands#ftp_backup_satellite_commands).
attribute :ftp_backup, kind_of: [TrueClass, FalseClass], default: false
# Also register the device_shell command, which runs redborder-proxy's
# rb_device_shell (HubSatellite::Commands#device_shell_satellite_commands).
attribute :device_shell, kind_of: [TrueClass, FalseClass], default: false
# Also register the vulnerability scanner commands (rb-scanner of
# redborder-scanner, HubSatellite::Commands#scanner_satellite_commands).
attribute :scanner, kind_of: [TrueClass, FalseClass], default: false
# Also register the mail quarantine commands (rb_mail_quarantine of
# redborder-mailgateway, HubSatellite::Commands#mail_quarantine_satellite_commands).
attribute :mail_quarantine, kind_of: [TrueClass, FalseClass], default: false
