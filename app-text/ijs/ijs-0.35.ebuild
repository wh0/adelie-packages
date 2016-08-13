# Copyright 2016 Adélie Linux Team
# Distributed under the terms of the NCSA License

EAPI=6

DESCRIPTION="IJS is a protocol for transmission of raster page images"
HOMEPAGE="https://wiki.linuxfoundation.org/openprinting/start"
SRC_URI="https://www.openprinting.org/download/${PN}/download/${P}.tar.bz2"

LICENSE=""
SLOT="0"
KEYWORDS="x86 x86_64"
IUSE="static-libs"

DEPEND=""
RDEPEND="${DEPEND}"

src_configure () {
	econf --enable-shared \
		$(use_enable static-libs static)
}
