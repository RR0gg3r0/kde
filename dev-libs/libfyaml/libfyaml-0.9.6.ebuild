EAPI=8

inherit cmake

if [[ ${PV} == *9999* ]]; then
     EGIT_REPO_URI="https://github.com/pantoniou/libfyaml.git"
     inherit git-r3
else
     MY_PN="libfyaml"
     SRC_URI="https://github.com/pantoniou/libfyaml/releases/download/v${PV}/${MY_PN}-${PV}.tar.gz"
fi

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~x86 ~arm64 ~ppc64 ~riscv"
IUSE="clang"
HOMEPAGE="https://github.com/pantoniou/libfyaml"
DESCRIPTION="Fully feature complete YAML parser and emitter, supporting the latest YAML spec and passing the full YAML testsuite."

DEPEND="
     >=dev-libs/libyaml-0.1
"

src_configure() {
     local mycmakeargs=(
          -DENABLE_LIBCLANG=$(usex clang)
          -DENABLE_NETWORK=OFF
          -DBUILD_TESTING=OFF
     )
     cmake_src_configure
}
