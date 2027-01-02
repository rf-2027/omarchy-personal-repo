pkgname=workstation-converge
pkgver=0.2.0
pkgrel=25
_commit=b1911b9427fb605b6ddb7012a757ed0ede6118e5
pkgdesc='Modular, parameterized, layered workstation convergence engine (layers 01-07)'
arch=('any')
url='https://github.com/robert-flo/aur-workstation-converge'
license=('MIT')
options=('!debug')
backup=(
  'etc/workstation-converge/sudoers.json'
)
depends=('bash' 'git' 'acl' 'jq' 'python' 'python-yaml' 'rsync' 'systemd' 'openssl' 'sudo')
optdepends=(
  'chezmoi: orquestación de dotfiles desde repositorios propios'
  'forkhub: gestión y sincronización de flota de forks (dúo aur-forkhub)'
  'google-dev: configuración de Java 21, adbusers y Android SDK (dúo aur-google-dev)'
  'shared_dir: estructura compartida /z* y watchers ACL (dúo aur-shared_dir)'
  'synchub: sincronización declarativa rclone/Btrfs (dúo aur-synchub)'
  'yay: instalación de paquetes AUR'
  'curl: descarga de fondos globales configurables'
  'pciutils: detección de GPU Intel para fix i915'
  'btrfs-progs: rollback de sesiones amnésicas sandbox'
)
source=(
  "${pkgname}-${_commit}.tar.gz::${url}/archive/${_commit}.tar.gz"
)
sha256sums=('8e441f4463c1c83e9d5c00366940bfcfbb32fe0224ed3f3660725992338a4cd1')

package() {
  local source_dir="${srcdir}/aur-${pkgname}-${_commit}"
  make -C "${source_dir}" DESTDIR="${pkgdir}" PREFIX=/usr install
  install -Dm644 "${source_dir}/LICENSE" "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
}
