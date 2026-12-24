DESCRIPTION = "HAL Firmware Upgrade for BPI"
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SRC_URI:remove:kernel6-6 = "git://git01.mediatek.com/filogic/rdk-b/rdkb_hal;branch=master;protocol=https;name=fwupgradehal \
            file://LICENSE;subdir=git \
           "
SRC_URI:remove:kernel6-12 = "git://github.com/mediatek/rdkb_hal;branch=main;protocol=https;destsuffix=${BP};name=fwupgradehal  \
            file://LICENSE;subdir=git \
           "

SRC_URI:append = "git://github.com/rdkcentral/rdkb-hal-bpi;branch=develop;protocol=https;destsuffix=${BP};name=fwupgradehal \
           file://start_cron.sh \
                "
LIC_FILES_CHKSUM = "file://../../LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57"

SRCREV_fwupgradehal = "b65af992cd74ddb7335419b7e8bf3ea84b3dd7bd"


EXTRA_OECONF_append = " ${@bb.utils.contains('DISTRO_FEATURES', 'EasyMesh', bb.utils.contains('DISTRO_FEATURES', 'em_extender', 'EM_EXTENDER=true', 'EM_EXTENDER=false', d), 'EM_EXTENDER=false', d)}"

do_install:append () {
        install -d ${D}${bindir}
        install -v -m 0755 ${UNPACKDIR}/start_cron.sh ${D}${bindir}/start_cron
}
FILES:${PN} += "${bindir}/start_cron"
DEPENDS:append += " cjson "
RDEPENDS:${PN}:append = " cjson "
CFLAGS:append = "-I${STAGING_INCDIR}/cjson "
LDFLAGS += "-lcjson"
S = "${UNPACKDIR}/${BPN}-${PV}/source/fwupgrade"
DEPENDS += " rdkb-halif-fwupgrade"
