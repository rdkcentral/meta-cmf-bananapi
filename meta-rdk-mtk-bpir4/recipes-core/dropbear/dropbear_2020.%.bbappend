FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"
SRC_URI:append = " ${@bb.utils.contains('DISTRO_FEATURES', 'dynamic_keying', ' file://authkeys.patch', '', d)}"
