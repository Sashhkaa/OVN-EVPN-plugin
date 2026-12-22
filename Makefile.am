ACLOCAL_AMFLAGS = -I m4
EXTRA_DIST = boot.sh README.md

# Use OVN's config.h without redefining its package macros.
DEFS = -DHAVE_CONFIG_H
AM_CPPFLAGS = -I$(OVN_BUILDDIR) -I$(OVN_SRCDIR) \
    -I$(OVN_BUILDDIR)/include -I$(OVN_SRCDIR)/include \
    -I$(OVN_BUILDDIR)/lib -I$(OVN_SRCDIR)/lib \
    -I$(OVS_BUILDDIR)/include -I$(OVS_SRCDIR)/include \
    -I$(OVS_BUILDDIR)/lib -I$(OVS_SRCDIR)/lib \
    -I$(OVS_BUILDDIR) -I$(OVS_SRCDIR)

include lib/automake.mk
include plugin/automake.mk
