pkgname=rf-stack-update
pkgver=0.1.2
pkgrel=2
pkgdesc='Selective hourly updater for AI agents and priority developer tools with systemd user timer'
arch=('any')
url='https://github.com/robert-flo/aur-stack-update'
license=('MIT')
options=('!debug')
depends=('bash' 'util-linux' 'curl' 'jq')
optdepends=(
  'libnotify: desktop notifications on updates or failures'
  'mise: update agy and opencode'
  'yay: update AUR packages'
  'npm: update @deepseek-ai/dsh'
)
source=(
  "${pkgname}-${pkgver}.tar.gz::${url}/archive/refs/tags/v${pkgver}.tar.gz"
)
sha256sums=(
  'b0c10c0ec59ba69f2f8fc5a88f2ac65acace8dceba01de82a1a7dcfc1db285e2'
)

package() {
  local source_dir="${srcdir}/aur-stack-update-${pkgver}"
  make -C "${source_dir}" DESTDIR="${pkgdir}" PREFIX=/usr install
  install -Dm644 "${source_dir}/LICENSE" "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
}
