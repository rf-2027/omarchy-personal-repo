#!/usr/bin/env bash
# Deriva REPO_SLUG y PAGES_URL desde entorno (GitHub Actions) o git remote origin,
# sin fijar dueño ni nombre de repo a mano.

resolve_repo_slug() {
  local root="${1:-.}" slug="" url=""

  if [[ -n "${REPO_SLUG:-}" ]]; then
    slug="$REPO_SLUG"
  elif [[ -n "${GITHUB_REPOSITORY:-}" ]]; then
    slug="$GITHUB_REPOSITORY"
  else
    url="$(git -C "$root" remote get-url origin 2>/dev/null || true)"
    if [[ "$url" =~ github\.com[:/]([^/[:space:]]+/[^/[:space:]]+)$ ]]; then
      slug="${BASH_REMATCH[1]}"
      slug="${slug%.git}"
    fi
  fi

  if [[ ! "$slug" =~ ^[^/[:space:]]+/[^/[:space:]]+$ ]]; then
    echo "FAIL: no se pudo derivar REPO_SLUG (defina REPO_SLUG, GITHUB_REPOSITORY o remote origin de GitHub)" >&2
    return 1
  fi

  printf '%s\n' "$slug"
}

resolve_pages_url() {
  local root="${1:-.}" slug owner repo

  if [[ -n "${PAGES_URL:-}" ]]; then
    printf '%s\n' "${PAGES_URL%/}"
    return 0
  fi

  slug="$(resolve_repo_slug "$root")" || return 1
  owner="${slug%%/*}"
  repo="${slug#*/}"

  printf 'https://%s.github.io/%s/stable/x86_64\n' "${owner,,}" "$repo"
}
