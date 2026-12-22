AC_PREREQ([2.69])
AC_INIT([ovn-evpn-plugin], [0.1.0])
AC_CONFIG_SRCDIR([plugin/plugin.c])
AC_CONFIG_AUX_DIR([build-aux])
AC_CONFIG_MACRO_DIR([m4])
AM_INIT_AUTOMAKE([foreign subdir-objects tar-pax])
AC_PROG_CC
AM_PROG_AR
LT_INIT([disable-static])
AS_IF([test "x$enable_shared" != xyes],
      [AC_MSG_ERROR([shared library support is required for the EVPN module])])

EVPN_CHECK_OVN
EVPN_CHECK_OVS

AC_CONFIG_FILES([Makefile])
AC_OUTPUT
