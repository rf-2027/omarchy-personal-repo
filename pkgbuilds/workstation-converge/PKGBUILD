pkgname=workstation-converge
pkgver=0.2.0
pkgrel=23
_commit=26fe71f22d016e180db83deac776d375346d47d6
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
sha256sums=('58aa43a8e6de5d0364c68f71a3ea3b4abba9903b015c85956efb713d7cd2f4e5')

package() {
  local source_dir="${srcdir}/aur-${pkgname}-${_commit}"
  make -C "${source_dir}" DESTDIR="${pkgdir}" PREFIX=/usr install
  install -Dm644 "${source_dir}/LICENSE" "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
}
