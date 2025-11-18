## About

This repository provides a Bash script designed to quickly fix Kerberos clock skew issues.
It disables NTP and then synchronizes the system time with the specified domain controller using `rdate`.

## Requirements

* `rdate` installed on the system
* The domain hostname (e.g., domain.local) must be resolvable

## Usage

Clone the repository:
```
$ git clone https://github.com/YounesTasra-R4z3rSw0rd/fixClockSkew.git
$ cd fixClockSkew
$ chmod u+x fixClockSkew.sh
$ ./fixClockSkew.sh domain.local
```

## Note

This script is useful in pentesting environments where Kerberos authentication fails due to time drift. It is intended for quick fixes and lab environments — not a replacement for proper NTP configuration.
