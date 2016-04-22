# Copyright 2016 Adélie Linux Team
# Distributed under the terms of the NCSA License

EAPI=6

DESCRIPTION="Meta-package for user development utilities"
HOMEPAGE="http://adelielinux.org/"
SRC_URI=""

LICENSE="UoI-NCSA"
SLOT="0"
KEYWORDS="arm mips ppc x86 x86_64 ~alpha ~arm64 ~hppa ~ppc64 ~sparc64"
IUSE="+native"

DEPEND=""
RDEPEND="${DEPEND}
	app-shells/bash
	dev-vcs/cvs[doc]
	sys-apps/man-pages
	sys-apps/man-pages-posix
    sys-devel/autoconf
	sys-devel/automake
    sys-devel/binutils
	sys-devel/flex
	sys-devel/gcc:4.9.3[cxx,doc,libssp]
	sys-devel/libtool
	sys-devel/make
	sys-devel/patch
	=sys-kernel/linux-headers-4.4
	virtual/awk
	virtual/yacc
	native? (
        dev-util/cmake[doc]
		dev-vcs/git[curl,doc,gpg]
		dev-vcs/subversion[doc]
	)
"
