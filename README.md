# devenv for Frappe bench

## Start services
Bring up Redis and MariaDB with `devenv up -d`

## Setup
Create a new bench with `bench init mybech`.

Note this command requires `/usr/bin/crontab`. On Nixos you 
may want to enable `envfs`, e.g. `services.envfs.enable = true;`.

On [https://github.com/nix-community/NixOS-WSL](Nixos-WSL) `envfs` 
caused my nixos installation to permantely hang and I created a 
symbolic link instead with `cd /usr/bin && ln -s $(which cront b)`.

Create a new app and site and install the app.

```
cd mybench
bench new-app myapp
bench new-site mysite.localhost
bench --site mysite.localhost install-app myapp
bench start
```

Go to http://mysite.localhost:8000 

## Developer mode
Enable developer mode with: `bench set-config -g developer_mode true`


## Trouble shooting
If devenv complains about the binary cache add your user to the trusted
users set.

``` configuration.nix
nix.settings.trusted-users = [ "youser" ]

