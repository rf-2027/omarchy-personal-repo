pkgname=forkhub
pkgver=0.2.0
pkgrel=3
_commit='36bcea1ab471d9b6d5fa4449e218f104745097d7'
pkgdesc='Declarative CLI and systemd timer for auditing and syncing Git repository/fork fleets'
arch=('any')
url='https://github.com/robert-flo/aur-forkhub'
license=('MIT')
options=('!debug')
depends=('bash' 'git' 'systemd')
optdepends=(
  'github-cli: autenticación y operaciones con GitHub (gh)'
  'jq: parseo JSON de estado de forks'
)
backup=(
  'etc/forkhub/repos.d/alexsh-quickshell-dots.conf'
  'etc/forkhub/repos.d/clavis-fish-theme.conf'
  'etc/forkhub/repos.d/craftzdog.conf'
  'etc/forkhub/repos.d/herdr-sessionizer.conf'
  'etc/forkhub/repos.d/key-cli.conf'
  'etc/forkhub/repos.d/liquidbird.conf'
  'etc/forkhub/repos.d/mpv.conf'
  'etc/forkhub/repos.d/my_zsh_prompt.conf'
  'etc/forkhub/repos.d/niri-edge.conf'
  'etc/forkhub/repos.d/nvim2k.conf'
  'etc/forkhub/repos.d/nyxuri.conf'
  'etc/forkhub/repos.d/obsidian-violet.conf'
  'etc/forkhub/repos.d/omarchy.conf'
  'etc/forkhub/repos.d/quickshell-classic.conf'
  'etc/forkhub/repos.d/quickshell-upstream.conf'
  'etc/forkhub/repos.d/quickshell.conf'
  'etc/forkhub/repos.d/rvim.conf'
  'etc/forkhub/repos.d/skills.conf'
  'etc/forkhub/repos.d/wallpaper-collection.conf'
)
source=(
  "${pkgname}-${_commit}.tar.gz::${url}/archive/${_commit}.tar.gz"
)
sha256sums=('09d78115fc9b797524c5970029cc9f5e426198f7d912b2a9834a9e3cd3fe2ef4')

package() {
  local source_dir="${srcdir}/aur-${pkgname}-${_commit}"
  make -C "${source_dir}" DESTDIR="${pkgdir}" PREFIX=/usr install
  install -Dm644 "${source_dir}/LICENSE" "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
}
