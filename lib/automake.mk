noinst_LTLIBRARIES = lib/libevpn.la
lib_libevpn_la_SOURCES = \
    lib/host-if-monitor.h \
    lib/neighbor.h \
    lib/neighbor-exchange-netlink.c \
    lib/neighbor-exchange-netlink.h \
    lib/netlink-utils.c \
    lib/netlink-utils.h
