FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SRC_URI:append = " file://disable-flowlabels.conf"

do_install:append() {
       if ${@bb.utils.contains('DISTRO_FEATURES','feature_mape','true','false',d)}; then
           install -d ${D}${sysconfdir}/sysctl.d
           install -m 644 ${UNPACKDIR}/disable-flowlabels.conf ${D}${sysconfdir}/sysctl.d
       fi
}

FILES_${PN} += "${@bb.utils.contains('DISTRO_FEATURES','feature_mape',' ${sysconfdir}/sysctl.d/disable-flowlabels.conf','',d)}"
