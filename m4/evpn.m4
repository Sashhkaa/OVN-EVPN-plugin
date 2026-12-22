# Use the same configuration and generated headers as the host controller.
AC_DEFUN([EVPN_CHECK_OVN], [
    AC_ARG_WITH([ovn-source],
        [AS_HELP_STRING([--with-ovn-source=DIR], [OVN source directory])],
        [OVN_SRCDIR=$withval], [
            OVN_SRCDIR=$srcdir/../ovn
            AS_IF([test -f "$srcdir/../lib/ovn-util.h"],
                  [OVN_SRCDIR=$srcdir/..])
        ])
    AC_ARG_WITH([ovn-build],
        [AS_HELP_STRING([--with-ovn-build=DIR], [OVN build directory])],
        [OVN_BUILDDIR=$withval], [OVN_BUILDDIR=$OVN_SRCDIR])
    AS_IF([test ! -f "$OVN_SRCDIR/lib/ovn-util.h"],
          [AC_MSG_ERROR([cannot find OVN sources, use --with-ovn-source])])
    AS_IF([test ! -f "$OVN_BUILDDIR/config.h" ||
           test ! -f "$OVN_BUILDDIR/include/ovn/version.h"],
          [AC_MSG_ERROR([build OVN first or specify --with-ovn-build])])
    OVN_SRCDIR=`cd "$OVN_SRCDIR" && pwd`
    OVN_BUILDDIR=`cd "$OVN_BUILDDIR" && pwd`
    AC_SUBST([OVN_SRCDIR])
    AC_SUBST([OVN_BUILDDIR])
])

AC_DEFUN([EVPN_CHECK_OVS], [
    AC_ARG_WITH([ovs-source],
        [AS_HELP_STRING([--with-ovs-source=DIR], [OVS source directory])],
        [OVS_SRCDIR=$withval], [
            OVS_SRCDIR=$OVN_SRCDIR/ovs
            AS_IF([test ! -f "$OVS_SRCDIR/lib/netlink.h"],
                  [OVS_SRCDIR=$OVN_SRCDIR/../ovs])
        ])
    AC_ARG_WITH([ovs-build],
        [AS_HELP_STRING([--with-ovs-build=DIR], [OVS build directory])],
        [OVS_BUILDDIR=$withval], [OVS_BUILDDIR=$OVS_SRCDIR])
    AS_IF([test ! -f "$OVS_SRCDIR/lib/netlink.h"],
          [AC_MSG_ERROR([cannot find OVS sources, use --with-ovs-source])])
    AS_IF([test ! -f "$OVS_BUILDDIR/include/openvswitch/version.h"],
          [AC_MSG_ERROR([build OVS first or specify --with-ovs-build])])
    OVS_SRCDIR=`cd "$OVS_SRCDIR" && pwd`
    OVS_BUILDDIR=`cd "$OVS_BUILDDIR" && pwd`
    AC_SUBST([OVS_SRCDIR])
    AC_SUBST([OVS_BUILDDIR])

    AC_MSG_CHECKING([for Linux Netlink support in OVN])
    evpn_save_CPPFLAGS=$CPPFLAGS
    CPPFLAGS="-I$OVN_BUILDDIR $CPPFLAGS"
    AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[
#include <config.h>
#ifndef HAVE_NETLINK
#error OVN was built without Netlink
#endif
#include <linux/if_bridge.h>
#include <linux/rtnetlink.h>
    ]], [[int attr = IFLA_BRIDGE_VLAN_TUNNEL_INFO; return attr;]])],
        [AC_MSG_RESULT([yes])],
        [AC_MSG_ERROR([Linux Netlink and bridge VLAN tunnel support are required])])
    AC_MSG_CHECKING([for nl_flags in OVS struct nl_dump])
    CPPFLAGS="-I$OVN_BUILDDIR -I$OVS_BUILDDIR/include -I$OVS_SRCDIR/include \
        -I$OVS_BUILDDIR/lib -I$OVS_SRCDIR/lib -I$OVS_BUILDDIR \
        -I$OVS_SRCDIR $evpn_save_CPPFLAGS"
    AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[
#include <config.h>
#include "lib/netlink.h"
#include "lib/netlink-socket.h"
    ]], [[struct nl_dump dump; return sizeof dump.nl_flags;]])],
        [AC_MSG_RESULT([yes])],
        [AC_MSG_ERROR([OVS headers with struct nl_dump.nl_flags are required])])
    CPPFLAGS=$evpn_save_CPPFLAGS
])
