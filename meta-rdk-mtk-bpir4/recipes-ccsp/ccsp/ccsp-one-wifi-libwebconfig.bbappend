# Controller-side EasyMesh WPS: wifi_util.c (in libwifi_webconfig/libwifi_bus) defines is_vap_onboarding only under this macro.
CFLAGS:append = " ${@bb.utils.contains('DISTRO_FEATURES', 'em_extender', bb.utils.contains('DISTRO_FEATURES', 'em_wps_support', ' -DUWM_EXT_WPS_SUPPORT ', '', d), '', d)}"
CFLAGS:append = " ${@bb.utils.contains('DISTRO_FEATURES', 'em_extender', '', bb.utils.contains('DISTRO_FEATURES', 'em_wps_support', ' -DUWM_CTRL_WPS_SUPPORT ', '', d), d)}"
