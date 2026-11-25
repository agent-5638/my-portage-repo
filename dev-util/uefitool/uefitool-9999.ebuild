# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake git-r3

DESCRIPTION="UEFI firmware image viewer and parser"
HOMEPAGE="https://github.com/LongSoft/UEFITool"

EGIT_REPO_URI="/var/src/UEFITool"
EGIT_BRANCH="new_engine"

LICENSE="BSD-2"
SLOT="0"
KEYWORDS=""

DEPEND="
	dev-qt/qtbase:6[gui,widgets]
"

RDEPEND="${DEPEND}"

BDEPEND="
	dev-build/cmake
"

src_configure() {
	local mycmakeargs=(
		-DCMAKE_BUILD_TYPE=Release
	)

	cmake_src_configure
}

