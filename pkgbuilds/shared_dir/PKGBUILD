pkgname=shared_dir
pkgver=0.3.7
pkgrel=2
pkgdesc='Create a group-shared directory with ACL and systemd permission monitoring'
arch=('any')
url='https://github.com/robert-flo/aur-shared_dir'
license=('MIT')
options=('!debug')
depends=('acl' 'inotify-tools' 'sudo')
source=(
  "${pkgname}-${pkgver}.tar.gz::${url}/archive/refs/tags/v${pkgver}.tar.gz"
  "${pkgname}"
)
sha256sums=(
  'b90b97f5e92439b1ef84fd4c6daaf5fbc0a4d3fd54077446c3c0fea07f6d34f0'
  '2c949232dd9bf8a4a0b43e56af15039565d47f1a07184ad9d8b5896a24e4940d'
)

package() {
  local source_dir="${srcdir}/aur-${pkgname}-${pkgver}"
  local payload_dir="${pkgdir}/opt/${pkgname}"

  install -d "${payload_dir}"
  install -Dm755 "${source_dir}/shared_dir" "${payload_dir}/shared_dir"
  # shared_dir hace source de helper/, scripts/ y systemd/ relativos a sí mismo:
  # sin ellos el binario instalado muere con "No such file or directory".
  # --slice además copia assets/nvim-wrappers y assets/android desde SCRIPT_DIR.
  [[ -d "${source_dir}/helper" ]] || return 1
  [[ -d "${source_dir}/scripts" ]] || return 1
  [[ -d "${source_dir}/systemd" ]] || return 1
  [[ -d "${source_dir}/assets" ]] || return 1
  while IFS= read -r -d '' rel; do
    local mode=644
    case ${rel} in
      assets/nvim-wrappers/*) mode=755 ;;
      assets/*) mode=644 ;;
      *.sh) mode=755 ;;
    esac
    install -Dm"${mode}" "${source_dir}/${rel}" "${payload_dir}/${rel}"
  done < <(cd "${source_dir}" && find helper scripts systemd assets -type f -print0 | sort -z)

  # Reparación continua: script de reparación, watchers, services y timers.
  install -Dm755 "${source_dir}/scripts/fix_shared_dir_perms.sh" \
    "${pkgdir}/usr/bin/fix_shared_dir_perms.sh"

  local watcher unit unit_name
  while IFS= read -r -d '' watcher; do
    local watcher_name="${watcher##*/}"
    install -Dm755 "${watcher}" "${pkgdir}/usr/bin/${watcher_name}"
    sed -i 's|/usr/local/bin/fix_shared_dir_perms\.sh|/usr/bin/fix_shared_dir_perms.sh|g' \
      "${pkgdir}/usr/bin/${watcher_name}"
  done < <(find "${source_dir}/scripts" -maxdepth 1 -type f -name '*-perms_watcher.sh' -print0 | sort -z)

  while IFS= read -r -d '' unit; do
    unit_name="${unit##*/}"
    install -Dm644 "${unit}" "${pkgdir}/usr/lib/systemd/system/${unit_name}"
    if [[ ${unit_name} == *.service ]]; then
      sed -i 's|ExecStart=/usr/local/bin/|ExecStart=/usr/bin/|g' \
        "${pkgdir}/usr/lib/systemd/system/${unit_name}"
    fi
  done < <(find "${source_dir}/systemd" -maxdepth 1 -type f \( -name '*-perms.service' -o -name '*-perms.timer' \) -print0 | sort -z)

  install -Dm755 "${srcdir}/${pkgname}" "${pkgdir}/usr/bin/${pkgname}"
  install -Dm644 "${source_dir}/LICENSE" "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
  install -Dm644 /dev/stdin "${pkgdir}/usr/share/applications/${pkgname}.desktop" << 'DESKTOP_ENTRY'
[Desktop Entry]
Name=shared_dir
Comment=Create a group-shared directory with ACL and systemd permission monitoring
Exec=shared_dir
TryExec=shared_dir
Terminal=true
Type=Application
Icon=utilities-terminal
Categories=System;Utility;
Keywords=shared;directory;ACL;permissions;systemd;
DESKTOP_ENTRY
}
