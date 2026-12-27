# 2. Splunk Enterprise on Ubuntu Server

## Install

Update Ubuntu, then download the current `.deb` package from Splunk. The download page provides a `wget` command after you sign in.

```bash
sudo apt update && sudo apt upgrade -y
sudo dpkg -i splunk.deb
sudo chown -R splunk:splunk /opt/splunk
sudo -u splunk /opt/splunk/bin/splunk start --accept-license
```

On first start, Splunk asks you to create the administrator username and password. There is no default password to log in with.

Enable start on boot:

```bash
sudo -u splunk /opt/splunk/bin/splunk stop
sudo /opt/splunk/bin/splunk enable boot-start -user splunk
sudo /opt/splunk/bin/splunk start
```

Splunk Web listens on port 8000.

## Create the indexes and open the receiving port

Copy the files from [`configs/splunk-server`](../configs/splunk-server) into `/opt/splunk/etc/system/local/`. If a file already exists there, merge the settings instead of overwriting it.

- `indexes.conf` creates the `windows` and `sysmon` indexes.
- `inputs.conf` listens for forwarders on TCP 9997.
- `savedsearches.conf` adds the three alerts used in this lab.

```bash
sudo chown splunk:splunk /opt/splunk/etc/system/local/*.conf
sudo /opt/splunk/bin/splunk restart
```

If the Ubuntu firewall is on, allow the forwarder:

```bash
sudo ufw allow from <LAB_SUBNET> to any port 9997 proto tcp
```

## Install the Sysmon add-on

Install the *Splunk Add-on for Sysmon* from Splunkbase through **Apps > Find More Apps**. Sysmon events are collected as XML, and the add-on extracts fields such as `Image`, `CommandLine` and `ParentImage`. The Sysmon searches here depend on it.

## Licensing

A new install includes a 60-day Enterprise trial. The Free license that can follow it allows 500 MB of indexing per day but turns off scheduled alerts and user logins. The detection searches can still be run by hand.
