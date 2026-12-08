# rt-launcher

Start an application with real-time priority, the way KDE Plasma starts
applications.

Without arguments a window lists the applications of the start menu; the
chosen one is started with real-time priority (SCHED_RR 40 by default).
With arguments it starts a desktop entry or a command from the command
line. `rt-launcher --help` lists the options.

Like Plasma (KIO 6, systemd 250 or later), it starts the application as a
transient user service `app-<desktop file ID>@<random>.service` in
`app.slice` (see <https://systemd.io/DESKTOP_ENVIRONMENTS/>), with
`systemd-run --user`, and adds the real-time settings: the scheduling
policy and priority, `LimitRTPRIO=95` and `LimitMEMLOCK=infinity`. With
`--cpus auto` (the default) the application runs on the CPUs listed in
`/sys/devices/system/cpu/isolated` (kernel `isolcpus=`), and on all CPUs
when none are isolated.

## Requirements

* Python 3 with PyQt6 (the window; the command line does not need it).
* systemd with a user service manager.
* Real-time limits for the user service manager: it can only hand out
  what it has itself. For example, a PAM limits file that gives the
  user's group `rtprio 95` and `memlock unlimited`.

## Install

```sh
make install                       # /usr/local/bin and /usr/local/share/applications
make install PREFIX=/usr DESTDIR=/tmp/stage   # staged, for packaging
```

`make check` parses the script with Python.

## Packages

* Debian: `devjam-rt-launcher` in the apt repository
  <https://dev-jam.github.io/debian/>. Its packaging lives in
  <https://github.com/dev-jam/debian-devjam-sources/tree/main/devjam-rt-launcher>.

## License

GPL-3.0-or-later, see [LICENSE](LICENSE).
