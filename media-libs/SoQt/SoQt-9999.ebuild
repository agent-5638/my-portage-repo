# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake git-r3

DESCRIPTION="The glue between Coin3D and Qt"
HOMEPAGE="https://github.com/coin3d/soqt"
EGIT_REPO_URI="https://github.com/coin3d/soqt.git"
EGIT_SUBMODULES=( data src/Inventor/Qt/common )

LICENSE="GPL-2"
SLOT="0"
IUSE="+coin-iv-extensions spacenav"

RDEPEND="
	dev-qt/qtbase:6[gui,opengl,widgets]
	media-libs/coin
	virtual/opengl[X]
	x11-libs/libX11
	x11-libs/libXi
	spacenav? ( >=dev-libs/libspnav-0.2.2 )
"
DEPEND="${RDEPEND}"
BDEPEND="
	virtual/pkgconfig
	x11-base/xorg-proto
"

src_configure() {
	local mycmakeargs=(
		-DCOIN_IV_EXTENSIONS=$(usex coin-iv-extensions)
		-DHAVE_SPACENAV_SUPPORT=$(usex spacenav)
		-DSOQT_BUILD_SHARED_LIBS=ON
		-DSOQT_BUILD_TESTS=OFF
		-DSOQT_USE_QT5=OFF
		-DSOQT_USE_QT6=ON
	)

	cmake_src_configure
}
