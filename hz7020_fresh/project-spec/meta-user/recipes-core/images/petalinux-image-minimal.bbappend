SUMMARY = "Install Qt runtime defaults into the root filesystem"
DESCRIPTION = "Adds QT_QPA_PLATFORM=linuxfb to every login shell and installs the \
hzapp launcher, so the Qt binary can be started on the framebuffer without \
exporting any environment variable."
LICENSE = "MIT"

# NOTE: shell functions are not allowed in .conf files (local.conf /
# petalinuxbsp.conf), only in recipes like this one.

ROOTFS_POSTPROCESS_COMMAND += "plnx_qt_runtime_setup;"

plnx_qt_runtime_setup() {
	install -d ${IMAGE_ROOTFS}/etc/profile.d
	printf 'export QT_QPA_PLATFORM=linuxfb\n' > ${IMAGE_ROOTFS}/etc/profile.d/90-qt.sh

	install -d ${IMAGE_ROOTFS}/usr/local/bin
	printf '#!/bin/sh\nexport QT_QPA_PLATFORM=linuxfb\nexec /home/root/TESTARM "$@"\n' > ${IMAGE_ROOTFS}/usr/local/bin/hzapp
	chmod 0755 ${IMAGE_ROOTFS}/usr/local/bin/hzapp

	# belt and braces: never let a graphical init manager start at boot
	rm -f ${IMAGE_ROOTFS}/etc/rc*.d/S*xserver-nodm
}
