# Copyright 2015-2016 Adélie Linux Team
# Distributed under the terms of the NCSA License

EAPI=6

DESCRIPTION="The Linux kernel - easy edition"
SLOT="0"
KEYWORDS="arm mips ppc x86 x86_64 ~alpha ~arm64 ~hppa ~ppc64 ~sparc64"

SRC_URI="https://cdn.kernel.org/pub/linux/kernel/v4.x/linux-4.4.tar.xz
	http://mc.680x0.com/linux-4.4.9-mc2.patch.xz"

DEPEND="sys-apps/tuxonice-userui
	app-arch/lzop"
RDEPEND="!sys-kernel/kernel-kit
	${DEPEND}"
RESTRICT="test"  # no way you can test a kernel.

S="${WORKDIR}/linux-4.4"

src_prepare() {
	eapply "${WORKDIR}"/linux-4.4.9-mc2.patch
	eapply "${FILESDIR}"/sop-to-elizafox-for-wifi.patch
	default
}

src_configure() {
	cp "${FILESDIR}"/config_${PV}_${ARCH} "${S}"/.config || \
		die "No configuration available for your architecture."
	emake silentoldconfig
}

src_compile() {
	emake bzImage
	emake modules
	emake firmware
}

src_install() {
	dodir /boot
	emake install INSTALL_PATH="${D}/boot"
	emake modules_install INSTALL_MOD_PATH="${D}"
	emake firmware_install INSTALL_FW_PATH="${D}/lib/firmware"
}

