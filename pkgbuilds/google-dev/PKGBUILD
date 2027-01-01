pkgname=google-dev
pkgver=0.1.2
pkgrel=1
_commit='7dd7400d35d1abd2263351e2fa80dcc263788489'
pkgdesc='Idempotent system setup and verified ADB media backup for the Google Dev suite'
arch=('any')
url='https://github.com/robert-flo/aur-google-dev'
license=('MIT')
options=('!debug')
depends=('bash' 'android-tools')
optdepends=(
  'jdk21-openjdk: JVM LTS por defecto para Android y Gradle'
  'jdk17-openjdk: JVM secundaria para proyectos legados'
  'kotlin: compilador Kotlin CLI'
  'gradle: build system para proyectos Android'
  'android-udev: reglas udev para dispositivos USB'
  'android-sdk-cmdline-tools-latest: sdkmanager para /opt/android-sdk'
  'android-studio-canary: IDE Android con soporte BYOA'
  'antigravity: orquestador Google Antigravity'
  'antigravity-ide: IDE Google Antigravity'
  'google-cloud-cli: gcloud CLI'
  'firebase-tools-bin: Firebase CLI'
  'google-chrome: navegador para verificación y debugging'
  'acl: ACLs por defecto en rf-android-backup open-perms'
  'python-pip: instalación del SDK Python google-antigravity'
)
source=(
  "${pkgname}-${_commit}.tar.gz::${url}/archive/${_commit}.tar.gz"
)
sha256sums=(
  '7ca04ac6f0d6cd09ec6c8ba5fdfb3ff24056238876736fab461806a2880538cc'
)

package() {
  local source_dir="${srcdir}/aur-${pkgname}-${_commit}"
  make -C "${source_dir}" DESTDIR="${pkgdir}" PREFIX=/usr install
  install -Dm644 "${source_dir}/LICENSE" "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
}
