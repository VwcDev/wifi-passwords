# wifi-passwords

Show the saved password for every Wi-Fi network this PC has connected to.

Lists every Wi-Fi network saved on this PC together with its password. For when you need the Wi-Fi password for a new phone or laptop and nobody remembers it.

## Usage

```
wifi-passwords
wifi-passwords --save            # also write wifi.txt
```

## Notes

- Only reads profiles stored on this machine, it does not touch other networks.
- `wifi.txt` contains passwords in plain text. Delete it when you are done.

## Install

Download `wifi-passwords.cmd` (or clone the repo) and run it from a terminal. Put it in a folder that is on your PATH to call it from anywhere. Windows 10 and 11, nothing else to install.

---

Part of a set of small Windows tools. More on [my profile](https://github.com/VwcDev). MIT licensed.
