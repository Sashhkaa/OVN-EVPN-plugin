/* Copyright (c) 2025, Red Hat, Inc.
 * Copyright (c) 2026, K2 Cloud
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at:
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

#ifndef OVN_EVPN_PLUGIN_H
#define OVN_EVPN_PLUGIN_H 1

#include <netinet/in.h>

#include "openvswitch/hmap.h"

#define DEFAULT_VXLAN_PORT 4789

#include "../lib/neighbor.h"

struct neighbor_exchange_ctx_in {
    /* Contains struct neighbor_interface_monitor pointers. */
    const struct vector *monitored_interfaces;
    /* Contains struct neighbor_ovn_maintain_entry for VNIs whose kernel
     * interfaces OVN must create/maintain.  May be NULL. */
    const struct vector *maintain_evpn;
    const struct svd_config *svd_config;
};

struct neighbor_exchange_ctx_out {
    /* Contains int32_t representing if_index. */
    struct vector *neighbor_table_watches;
    /* Last usable observations for each monitored interface and family. */
    struct hmap *snapshots;
    /* Contains 'struct evpn_remote_vtep'. */
    struct hmap *remote_vteps;
    /* Contains 'struct evpn_static_entry', remote FDB entries learned through
     * EVPN. */
    struct hmap *static_fdbs;
    /* Contains 'struct evpn_static_entry', remote ARP entries learned through
     * EVPN. */
    struct hmap *static_arps;
};

struct evpn_remote_vtep {
    struct hmap_node hmap_node;
    /* IP address of the remote tunnel. */
    struct in6_addr ip;
    /* Destination port of the remote tunnel. */
    uint16_t port;
    /* VNI of the VTEP. */
    uint32_t vni;
};

struct evpn_static_entry {
    struct hmap_node hmap_node;
    /* MAC address of the remote workload. */
    struct eth_addr mac;
    /* Destination IP of the remote tunnel or remote IP.
     * Zero if nh_id is set. */
    struct in6_addr ip;
    /* VNI of the VTEP. */
    uint32_t vni;
    /* Nexthop group ID for ECMP/multi-homed entries, 0 if ip is set. */
    uint32_t nh_id;
};

void run(const struct neighbor_exchange_ctx_in *,
         struct neighbor_exchange_ctx_out *);

#endif /* OVN_EVPN_PLUGIN_H */
