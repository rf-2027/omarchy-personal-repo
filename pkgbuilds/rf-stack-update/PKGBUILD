pkgname=rf-stack-update
pkgver=0.1.3
pkgrel=1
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
  'dfbf57e324be07f33102c695c27252006ba9da9300cef92476de947439737058'
)

package() {
  local source_dir="${srcdir}/aur-stack-update-${pkgver}"
  make -C "${source_dir}" DESTDIR="${pkgdir}" PREFIX=/usr install
  install -Dm644 "${source_dir}/LICENSE" "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
}
