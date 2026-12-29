#!/usr/bin/env bash
# Lee y valida el manifiesto JSON de repos *-arch a sincronizar.
# Emite una línea por entrada en formato: <owner>:<repo>:<branch>:<package>

read_sync_repos() {
  local manifest="${1:?ruta al manifiesto JSON requerida}"

  [[ -f "$manifest" && -r "$manifest" ]] || {
    echo "FAIL: manifiesto ilegible: $manifest" >&2
    return 1
  }

  jq -er '
    (.default_owner // "") as $def_owner |
    if (.repos | type) != "array" or (.repos | length) == 0 then
      error("repos debe ser un arreglo no vacio")
    else
      .repos[] |
      ((.owner // $def_owner) | tostring) as $owner |
      ((.repo // "") | tostring) as $repo |
      ((.branch // "") | tostring) as $branch |
      ((.package // "") | tostring) as $pkg |
      if ($owner == "" or $repo == "" or $branch == "" or $pkg == "") then
        error("entrada incompleta (owner/repo/branch/package requeridos)")
      elif ([$owner, $repo, $branch, $pkg] | any(test("[:\\s]"))) then
        error("caracter invalido (: o espacio) en entrada")
      elif ($pkg | test("/|^\\.\\.?$")) then
        error("nombre de paquete invalido (path no plano): " + $pkg)
      else
        "\($owner):\($repo):\($branch):\($pkg)"
      end
    end
  ' "$manifest"
}
