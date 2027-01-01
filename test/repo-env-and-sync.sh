#!/usr/bin/env bash
# Regresion: derivacion dinamica de REPO_SLUG / PAGES_URL y lectura/validacion
# del manifiesto config/sync-arch-pkgbuilds.json.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
# shellcheck source=../bin/lib/repo-env.sh
source "$ROOT/bin/lib/repo-env.sh"
# shellcheck source=../bin/lib/sync-repos.sh
source "$ROOT/bin/lib/sync-repos.sh"

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

assert_eq() {
  local got="$1" want="$2" msg="$3"
  [[ "$got" == "$want" ]] || { echo "RED: $msg (got='$got', want='$want')" >&2; exit 1; }
}

# 1. Derivacion desde GITHUB_REPOSITORY (incluye normalizacion a minusculas en Pages).
got_slug="$(REPO_SLUG='' PAGES_URL='' GITHUB_REPOSITORY="RF-2027/omarchy-personal-repo" resolve_repo_slug "$tmp")"
got_url="$(REPO_SLUG='' PAGES_URL='' GITHUB_REPOSITORY="RF-2027/omarchy-personal-repo" resolve_pages_url "$tmp")"
assert_eq "$got_slug" "RF-2027/omarchy-personal-repo" "slug desde GITHUB_REPOSITORY"
assert_eq "$got_url" "https://rf-2027.github.io/omarchy-personal-repo/stable/x86_64" "pages url desde GITHUB_REPOSITORY"

# 2. Derivacion desde git remote origin (SSH y HTTPS).
mkdir -p "$tmp/gitrepo"
git -C "$tmp/gitrepo" init -q
git -C "$tmp/gitrepo" remote add origin "git@github.com:rf-2027/omarchy-personal-repo.git"
assert_eq "$(REPO_SLUG='' PAGES_URL='' GITHUB_REPOSITORY='' resolve_repo_slug "$tmp/gitrepo")" "rf-2027/omarchy-personal-repo" "slug desde remote SSH"
assert_eq "$(REPO_SLUG='' PAGES_URL='' GITHUB_REPOSITORY='' resolve_pages_url "$tmp/gitrepo")" "https://rf-2027.github.io/omarchy-personal-repo/stable/x86_64" "pages url desde remote SSH"

git -C "$tmp/gitrepo" remote set-url origin "https://github.com/haku-os/omarchy-personal-repo"
assert_eq "$(REPO_SLUG='' PAGES_URL='' GITHUB_REPOSITORY='' resolve_pages_url "$tmp/gitrepo")" "https://haku-os.github.io/omarchy-personal-repo/stable/x86_64" "pages url desde remote HTTPS"

# 3. Overrides explicitos ganan y quitan slash final en PAGES_URL.
assert_eq "$(REPO_SLUG="custom/repo" GITHUB_REPOSITORY="rf-2027/x" resolve_repo_slug "$tmp/gitrepo")" "custom/repo" "override REPO_SLUG"
assert_eq "$(PAGES_URL="https://example.test/stable/x86_64/" resolve_pages_url "$tmp/gitrepo")" "https://example.test/stable/x86_64" "override PAGES_URL"

# 4. Fail-fast sin entorno ni remote de GitHub.
mkdir -p "$tmp/nogit"
if REPO_SLUG='' PAGES_URL='' GITHUB_REPOSITORY='' resolve_repo_slug "$tmp/nogit" >/dev/null 2>&1; then
  echo "RED: resolve_repo_slug debio fallar sin entorno ni remote" >&2
  exit 1
fi

# 5. Manifiesto real conserva las 20 entradas exactas (9 originales + 11 dúos Arch).
expected=$'robert-flo:ravn-git-bare-clone-arch:main:ravn-git-bare-clone\nrobert-flo:aur-trio-arch:main:ravn-trio\nrobert-flo:ravn-webapps-arch:master:ravn-webapps\nrobert-flo:ravn-home-niri-arch:main:ravn-home-niri\nrobert-flo:kaku-herdr-arch:main:kaku-herdr\nrobert-flo:kaku-board-arch:main:kaku-board\nrobert-flo:openboard-arch:main:openboard\nrobert-flo:pj-domina-rf-git-setup-arch:master:git-setup\nrobert-flo:bukanero-arch:main:bukanero-bin\nrobert-flo:aur-workstation-converge-arch:main:workstation-converge\nrobert-flo:aur-stack-update-arch:main:rf-stack-update\nrobert-flo:aur-forkhub-arch:main:forkhub\nrobert-flo:aur-shared_dir-arch:master:shared_dir\nrobert-flo:aur-google-dev-arch:main:google-dev\nrobert-flo:aur-synchub-arch:main:synchub\nrobert-flo:aur-secrets-arch:main:aur-secrets\nrobert-flo:aur-yt-tools-arch:main:aur-yt-tools\nrobert-flo:aur-vscode-config-arch:main:vscode-config\nrobert-flo:aur-night-shutdown-arch:main:rf-night-shutdown\nrobert-flo:aur-brief-table-arch:main:brief-table'
got_entries="$(read_sync_repos "$ROOT/config/sync-arch-pkgbuilds.json")"
assert_eq "$got_entries" "$expected" "entradas de config/sync-arch-pkgbuilds.json"

# 6. Override de owner por entrada.
cat >"$tmp/override.json" <<'EOF'
{
  "default_owner": "robert-flo",
  "repos": [
    { "repo": "a-arch", "branch": "main", "package": "a" },
    { "owner": "rf-2027", "repo": "b-arch", "branch": "master", "package": "b" }
  ]
}
EOF
assert_eq "$(read_sync_repos "$tmp/override.json")" $'robert-flo:a-arch:main:a\nrf-2027:b-arch:master:b' "override owner por entrada"

# 7. Rechazo fail-fast de entradas invalidas y path traversal.
for bad in \
  '{"default_owner":"robert-flo","repos":[]}' \
  '{"default_owner":"robert-flo","repos":[{"repo":"a","branch":"main","package":"../evil"}]}' \
  '{"default_owner":"robert-flo","repos":[{"repo":"a:b","branch":"main","package":"ok"}]}' \
  '{"default_owner":"robert-flo","repos":[{"repo":"a","branch":"","package":"ok"}]}'
do
  printf '%s\n' "$bad" >"$tmp/bad.json"
  if read_sync_repos "$tmp/bad.json" >/dev/null 2>&1; then
    echo "RED: read_sync_repos debio rechazar: $bad" >&2
    exit 1
  fi
done

echo "GREEN: repo-env y sync-repos validados"
