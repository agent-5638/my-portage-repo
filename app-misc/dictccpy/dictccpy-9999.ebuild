# Copyright 1999-2017 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2

EAPI=8
PYTHON_COMPAT=( python3_{5,6,7,8,9,10,11,12,13,14} )
DISTUTILS_USE_PEP517="setuptools"
inherit distutils-r1 git-r3
DESCRIPTION="Unofficial dict.cc interface"
HOMEPAGE=""
EGIT_REPO_URI="${CODEDIR}/${PN} https://github.com/alexander-n8hgeg5e/${PN}.git"
SLOT="0"
KEYWORDS="~amd64 ~x86"
IUSE=""

RDEPEND="dev-python/beautifulsoup4[${PYTHON_USEDEP}]"
