# Copyright 2017 Adélie Linux Team
# Distributed under the terms of the NCSA License

EAPI=6

DESCRIPTION="Provides hfs-bless utility to boot Intel Macintosh computers"
HOMEPAGE="http://www.codon.org.uk/~mjg59/mactel-boot/"
SRC_URI="http://www.codon.org.uk/~mjg59/${PN}/${P}.tar.bz2"

LICENSE="GPL-2+"
SLOT="0"
KEYWORDS="ppc ppc64 x86 x86_64"
IUSE=""

DEPEND=""
RDEPEND="${DEPEND}"

src_compile() {
	emake hfs-bless
}

src_install() {
	dosbin hfs-bless
	doman bless.1
}
