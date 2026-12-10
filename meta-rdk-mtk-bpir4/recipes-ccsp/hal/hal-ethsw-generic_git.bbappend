
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:remove= "git://git01.mediatek.com/filogic/rdk-b/rdkb_hal;protocol=https;branch=master;destsuffix=git/source/ethsw/rdkb_hal"
SRC_URI += "git://github.com/mediatek/rdkb_hal;protocol=https;branch=main;destsuffix=git/source/ethsw/rdkb_hal"

CFLAGS:append += " -D_PLATFORM_BANANAPI_R4_ "
SRC_URI:append += "file://Add_interface_Changes.patch"
SRC_URI:append += "file://gw_lan_refresh.patch"
SRC_URI:append += "file://Ethernet-Lan-changes.patch"
SRC_URI:append += "file://configurable-wan-interface-ethsw.patch"
SRC_URI:append += "file://lan-client-empty-wifi-list.patch"
SRC_URI:append += "file://vlanmanager-integration-ethsw.patch"

CFLAGS:append = "${@bb.utils.contains('DISTRO_FEATURES', 'vlan_manager' , ' -DFEATURE_RDKB_VLAN_MANAGER ','', d)}"
