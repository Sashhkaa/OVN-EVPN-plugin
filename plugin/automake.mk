plugindir = $(libdir)/ovn/plugins
plugin_LTLIBRARIES = plugin/ovn-evpn-plugin.la
plugin_ovn_evpn_plugin_la_SOURCES = plugin/plugin.c plugin/plugin.h
plugin_ovn_evpn_plugin_la_LIBADD = lib/libevpn.la
plugin_ovn_evpn_plugin_la_LDFLAGS = -module -avoid-version \
    -export-symbols-regex '^run$$'
