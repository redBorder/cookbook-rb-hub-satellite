cookbook-rb-hub-satellite CHANGELOG
===============

## 2.2.3

  - Miguel Negrón
    - [c069b40] Merge pull request #18 from redBorder/improvement/#28026_cookbook_sbom_deps
  - manegron
    - [316984d] Add the cookbook dependencies and the installed packages to the SBOM

## 2.2.2

  - Miguel Negrón
    - [0694cbd] Merge pull request #17 from redBorder/improvement/#28023_actions_node24
  - manegron
    - [9acefdd] Update the pinned actions to their Node 24 versions

## 2.2.1

  - Miguel Negrón
    - [99b5969] Merge pull request #13 from redBorder/improvement/#27985_pin_ci_tools
  - manegron
    - [107cafd] Pin the CI tools and restrict the workflow token

## 2.2.0

  - Miguel Negrón
    - [2ca1d88] Merge pull request #12 from redBorder/improvement/#27940_monitor_status_command
  - manegron
    - [a50e39e] Add the monitor_status command to redborder-satellite

## 2.1.1

  - Miguel Negrón
    - [992c9c6] Merge pull request #11 from redBorder/feature/sbom
  - manegron
    - [992c9c6] Generate the SBOM and the vulnerability report of each release

## 2.1.0

  - Miguel Negrón
    - [d744b9a] Merge pull request #10 from redBorder/feature/mail_quarantine_commands
  - manegron
    - [d744b9a] Merge pull request #10 from redBorder/feature/mail_quarantine_commands
    - [fadfa7e] Add the mail quarantine commands to the satellite

## 2.0.0

  - Miguel Negrón
    - [a2d292e] Merge pull request #7 from redBorder/improvement/#27292_remove_consul
  - manegron
    - [a2d292e] Merge pull request #7 from redBorder/improvement/#27292_remove_consul
    - [ebbc792] Merge branch 'development' into improvement/#27292_remove_consul
    - [c0e5a29] Remove consul dependencies

## 1.2.0

  - Miguel Negrón
    - [2186daf] Merge pull request #8 from redBorder/rework_scanner_module
  - manegron
    - [2186daf] Merge pull request #8 from redBorder/rework_scanner_module
    - [997ae71] New scanner

## 1.1.0

  - Miguel Negrón
    - [5472f4f] Merge pull request #5 from redBorder/feature/#26715_make_backup_policy_compatible_with_proxies
  - manegron
    - [5472f4f] Merge pull request #5 from redBorder/feature/#26715_make_backup_policy_compatible_with_proxies
    - [4fdcafe] Merge branch 'development' into feature/#26715_make_backup_policy_compatible_with_proxies
  - Juan Soto
    - [300a899] Add device_shell option to rbsat_config to register the device_shell command
    - [3ba28c9] Add device_shell satellite command to run rb_device_shell on proxies
    - [15c198d] Add ftp_backup option to rbsat_config to register the FTP backup commands
    - [b50e4df] Add ftp_backup satellite commands to manage config-backup FTP accounts

## 1.0.0

  - Miguel Negrón
    - [d915256] Merge pull request #6 from redBorder/improvement/#157_do_not_use_a_standard_auth_token
  - Juan Soto
    - [463beb2] Restrict rendered satellite.json permissions to 0640
    - [ff7ef4b] Skip hub configuration without an auth_token, render registration_token and use 0640 for hub.json
    - [bf556cc] Remove the hardcoded default auth_token from the hub and satellite resources

## 0.1.1

  - manegron
    - [3e80963] Upload cookbook only if opscode-erchef is active

## 0.1.0

  - Nils
    - [01da697] fix bug if redborder-hub was down on 1 node

## 0.0.2

  - vimesa
    - [2daeedc] Add cookbook-rb-hub-satellite

## 0.0.1

  - vimesa
    - [aa2d5c7] Initial skel

