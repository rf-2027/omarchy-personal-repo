pkgname=vscode-config
pkgver=0.1.0
pkgrel=2
_commit='ca11793addaffd838083f879b82d4ec434ee8353'
pkgdesc='Sanitized VS Code config and seed-vscode-config CLI (Archetype A duo)'
arch=('any')
url='https://github.com/robert-flo/aur-vscode-config'
license=('MIT')
options=('!debug')
depends=('bash' 'coreutils')
optdepends=(
  'visual-studio-code-bin: instalación automática de extensiones con code'
  'python: utilidades auxiliares (merge_config.py)'
  'procps-ng: detección de VS Code en ejecución con pgrep'
)
source=(
  "${pkgname}-${_commit}.tar.gz::${url}/archive/${_commit}.tar.gz"
)
sha256sums=('1ca90b9d68c3366e9be2b246d35175d893e141f5c5523f7d704849b530ac0766')

package() {
  local source_dir="${srcdir}/aur-${pkgname}-${_commit}"
  make -C "${source_dir}" DESTDIR="${pkgdir}" PREFIX=/usr install
  install -Dm644 "${source_dir}/LICENSE" "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
}
