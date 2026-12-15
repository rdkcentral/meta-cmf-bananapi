include recipes-ccsp/ccsp/ccsp_common_bananapi.inc

FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"
SRC_URI += "file://SpeedReference.sh"

ENABLE_RESOURCE_OPTIMIZATION = "--enable-resourceoptimization=${@bb.utils.contains('DISTRO_FEATURES', 'resource_optimization', 'yes', 'no', d)}"
EXTRA_OECONF:append = " ${ENABLE_RESOURCE_OPTIMIZATION}"

CFLAGS:append = "${@bb.utils.contains("DISTRO_FEATURES", "resource_optimization", " -DRESOURCE_OPTIMIZATION ", " ", d)} "

do_compile:prepend () {
    if ${@bb.utils.contains('DISTRO_FEATURES', 'resource_optimization', 'true', 'false', d)}; then
        sed -i '2i <?define FEATURE_RESOURCE_OPTIMIZATION=True?>' ${S}/config/TestAndDiagnostic_arm.XML
    fi
}

do_install:append () {
       install -m 755 ${UNPACKDIR}/SpeedReference.sh ${D}/usr/ccsp/tad/speedtest.sh
       install -m 0755 ${S}/scripts/boot_mode.sh ${D}/usr/ccsp/tad/boot_mode.sh
}
