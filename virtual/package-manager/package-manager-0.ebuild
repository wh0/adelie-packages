# Copyright 2015-2016 Adélie Linux Team
# Distributed under the terms of the NCSA license

EAPI=5

DESCRIPTION="Ensures a package manager is installed on the computer"

SLOT="0"
KEYWORDS="~alpha arm ~arm64 ~hppa mips ppc ~ppc64 ~sparc64 x86 x86_64"

RDEPEND="|| (
	sys-apps/apk-tools
	sys-apps/portage
	sys-apps/portage++
)"
