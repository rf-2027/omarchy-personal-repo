pkgname=aur-secrets
pkgver=0.1.0
pkgrel=2
_commit='cce898648415ef1d679d31a15a279da7bbeba8f9'
pkgdesc='CLI of the age secrets suite (unlock, lock, test, rotate); python3 for inventory checks'
arch=('any')
url='https://github.com/robert-flo/aur-secrets'
license=('MIT')
options=('!debug')
depends=('bash' 'age' 'tar' 'gzip' 'python')
source=(
  "${pkgname}-${_commit}.tar.gz::${url}/archive/${_commit}.tar.gz"
)
sha256sums=(
  'f5658cd49451e284419b962be911272f1da47b91328d1664d528ccbadecc835d'
)

package() {
  local source_dir="${srcdir}/${pkgname}-${_commit}"
  # installs /usr/bin/aur-secrets
  make -C "${source_dir}" DESTDIR="${pkgdir}" PREFIX=/usr install
  install -Dm644 "${source_dir}/LICENSE" "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
}
