pkgname=workstation-converge
pkgver=0.2.0
pkgrel=20
_commit=46490b6a1cae2db7016ba45a7577c00479c87182
pkgdesc='Modular, parameterized, layered workstation convergence engine (layers 01-07)'
arch=('any')
url='https://github.com/robert-flo/aur-workstation-converge'
license=('MIT')
options=('!debug')
backup=(
  'etc/workstation-converge/sudoers.json'
)
depends=('bash' 'git' 'acl' 'jq' 'rsync' 'systemd' 'openssl' 'sudo')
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
sha256sums=('02a6dadc68592406f52f14f77272201bd2b27fae33dc3191e64c2d03c0e45c95')

package() {
  local source_dir="${srcdir}/aur-${pkgname}-${_commit}"
  make -C "${source_dir}" DESTDIR="${pkgdir}" PREFIX=/usr install
  install -Dm644 "${source_dir}/LICENSE" "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
}
