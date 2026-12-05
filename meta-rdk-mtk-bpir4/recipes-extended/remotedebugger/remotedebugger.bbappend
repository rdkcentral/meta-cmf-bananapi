FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SRC_URI += " file://uploadRRDLogs.sh"

DEPENDS_remove = "webconfig-framework"
EXTRA_OECONF_append = " --disable-webconfig"

do_install:append () {
 sed -i "s/ utopia.service//" ${D}${systemd_unitdir}/system/remote-debugger.service
 install -m 0755 ${UNPACKDIR}/uploadRRDLogs.sh ${D}${base_libdir}/rdk/uploadRRDLogs.sh
}
SYSTEMD_AUTO_ENABLE:${PN} = "enable"
