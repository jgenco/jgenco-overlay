# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit unpacker

DESCRIPTION="Dart is a cohesive, scalable platform for building apps"
HOMEPAGE="https://dart.dev/"
#signing key: https://dl-ssl.google.com/linux/linux_signing_key.pub
#wget https://storage.googleapis.com/download.dartlang.org/linux/debian/dists/stable/Release{,.gpg}
#https://storage.googleapis.com/download.dartlang.org/linux/debian/dists/stable/main/binary-amd64/Packages
SRC_URI="https://storage.googleapis.com/download.dartlang.org/linux/debian/pool/main/d/dart/dart_${PV}-1_amd64.deb"

S="${WORKDIR}"

LICENSE="BSD Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

DOCS=(lib/dart/README lib/dart/LICENSE)

QA_PREBUILT="
/opt/dart/usr/lib/dart/bin/dart
/opt/dart/usr/lib/dart/bin/dartvm
/opt/dart/usr/lib/dart/bin/dartaotruntime
/opt/dart/usr/lib/dart/bin/dartaotruntime_asan
/opt/dart/usr/lib/dart/bin/dartaotruntime_msan
/opt/dart/usr/lib/dart/bin/dartaotruntime_tsan
/opt/dart/usr/lib/dart/bin/utils/gen_snapshot
/opt/dart/usr/lib/dart/bin/utils/wasm-opt
/opt/dart/usr/lib/dart/bin/snapshots/dart2wasm_product.snapshot
/opt/dart/usr/lib/dart/bin/dartcliruntime
/opt/dart/usr/lib/dart/bin/dartcliruntime_asan
/opt/dart/usr/lib/dart/bin/dartcliruntime_msan
/opt/dart/usr/lib/dart/bin/dartcliruntime_tsan
/opt/dart/usr/lib/dart/bin/snapshots/analysis_server_aot.dart.snapshot
/opt/dart/usr/lib/dart/bin/snapshots/dart2bytecode.dart.snapshot
/opt/dart/usr/lib/dart/bin/snapshots/dart2js_aot.dart.snapshot
/opt/dart/usr/lib/dart/bin/snapshots/dart_runtime_service_vm_aot.dart.snapshot
/opt/dart/usr/lib/dart/bin/snapshots/dart_tooling_daemon_aot.dart.snapshot
/opt/dart/usr/lib/dart/bin/snapshots/dartdev_aot.dart.snapshot
/opt/dart/usr/lib/dart/bin/snapshots/dartdevc_aot.dart.snapshot
/opt/dart/usr/lib/dart/bin/snapshots/dds_aot.dart.snapshot
/opt/dart/usr/lib/dart/bin/snapshots/frontend_server_aot.dart.snapshot
/opt/dart/usr/lib/dart/bin/snapshots/gen_kernel_aot.dart.snapshot
/opt/dart/usr/lib/dart/bin/snapshots/kernel_worker_aot.dart.snapshot
"

src_install() {
	insinto /opt/dart
	doins -r .
	mkdir "${ED}/opt/bin"
	dosym -r /opt/dart/usr/bin/dart /opt/bin/dart
	fperms +x /opt/dart/usr/lib/dart/bin/dart{,aotruntime,vm}
	fperms +x /opt/dart/usr/lib/dart/bin/utils/{gen_snapshot,wasm-opt}
}
