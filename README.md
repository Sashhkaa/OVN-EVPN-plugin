# OVN EVPN plugin

Build on Linux with a C compiler, Make, Autoconf, Automake and Libtool.
Use the OVN and OVS source and build trees that match the host controller.
Build both dependencies first. OVN must have Netlink enabled, and the OVS
headers must include the nl_flags field in struct nl_dump.

## Build

With adjacent ovn and ovs checkouts, or with OVS in ovn/ovs, run

```sh
./boot.sh
./configure
make
```

For separate build directories, use

```sh
./configure --with-ovn-source=/path/to/ovn --with-ovn-build=/path/to/ovn-build \\
            --with-ovs-source=/path/to/ovs --with-ovs-build=/path/to/ovs-build
make
```

The module is built as `plugin/.libs/ovn-evpn-plugin.so`. Run `make install`
to install it under `$libdir/ovn/plugins`. Set `--prefix` or `--libdir`
at configure time to change the installation location.

## Host interface

The module exports `run()` as declared in `plugin/plugin.h`. The host must
provide the OVN and OVS symbols used by the module, including the host
interface monitor, neighbor lookup, vector and Netlink functions. Building
or installing the module does not add a loader to ovn-controller.
