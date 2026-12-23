# shellcheck shell=sh
# Keeps credentials off the command line, loaded by acme.sh (see lib/acmepatch.sh).
#
# acme.sh and its plugins pass passwords, tokens and keys to curl, openssl and
# oathtool as arguments, and every local user can read the command line of a
# running process. These functions take the place of the programs inside
# acme.sh and hand the same values over through a pipe.

# aacme_curl_opt NAME VALUE: one option in the format of curl's config files.
aacme_curl_opt() {
  printf '%s = "' "$1"
  printf '%s' "$2" | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g' -e "s/$(printf '\t')/\\\\t/g" \
    -e "s/$(printf '\r')/\\\\r/g" -e '$!s/$/\\n/' | tr -d '\n'
  # sed does not tell whether the last line ended with a line break.
  case "$2" in *"
") printf '\\n' ;; esac
  printf '"\n'
}

curl() {
  # Calls that need standard input themselves, or bring their own config, and
  # the query for the options stay as they are.
  for _ap_a in "$@"; do
    case "$_ap_a" in
      - | @- | *=@- | -K | --config | --help)
        command curl "$@"
        return
        ;;
    esac
  done
  _ap_conf=""
  _ap_n=$#
  while [ "$_ap_n" -gt 0 ]; do
    _ap_a="$1"
    shift
    _ap_n=$((_ap_n - 1))
    _ap_o=""
    case "$_ap_a" in
      -H | --header) _ap_o=header ;;
      -d | --data) _ap_o=data ;;
      --data-raw | --data-binary | --data-urlencode | --oauth2-bearer | --url) _ap_o="${_ap_a#--}" ;;
      -u | --user) _ap_o=user ;;
      -b | --cookie) _ap_o=cookie ;;
      -F | --form) _ap_o=form ;;
      http://* | https://*)
        _ap_conf="$_ap_conf$(aacme_curl_opt url "$_ap_a")
"
        continue
        ;;
      # Options whose value may look like the address of the request.
      -x | --proxy | --preproxy | -e | --referer | --doh-url)
        if [ "$_ap_n" -gt 0 ]; then
          _ap_v="$1"
          shift
          _ap_n=$((_ap_n - 1))
          set -- "$@" "$_ap_a" "$_ap_v"
          continue
        fi
        ;;
    esac
    if [ -z "$_ap_o" ] || [ "$_ap_n" = 0 ]; then
      set -- "$@" "$_ap_a"
      continue
    fi
    # An empty header means "none" for acme.sh.
    [ "$_ap_o" = header ] && [ -z "$1" ] || _ap_conf="$_ap_conf$(aacme_curl_opt "$_ap_o" "$1")
"
    shift
    _ap_n=$((_ap_n - 1))
  done
  printf '%s' "$_ap_conf" | command curl "$@" -K -
}

# aacme_unhex: hex digits on standard input to bytes.
aacme_unhex() {
  # shellcheck disable=SC2059
  while IFS= read -r _ap_l || [ -n "$_ap_l" ]; do
    printf "$(printf '%s' "$_ap_l" | sed 's/../& /g' | tr ' ' '\n' |
      while IFS= read -r _ap_b || [ -n "$_ap_b" ]; do
        [ -n "$_ap_b" ] && printf '\\%03o' "0x$_ap_b"
      done)"
  done
}

aacme_digest() { command openssl dgst "$1" -binary | od -An -v -tx1 | tr -d ' \n'; }

# openssl takes an HMAC key only as an argument: compute the HMAC (RFC 2104)
# with two plain digests instead.
openssl() {
  case "$1:$2:$3:$4:$5:$6" in
    dgst:-sha1:-mac:HMAC:-macopt:hexkey:* | dgst:-sha256:-mac:HMAC:-macopt:hexkey:*) ;;
    *)
      command openssl "$@"
      return
      ;;
  esac
  _ap_k="${6#hexkey:}"
  [ "${#_ap_k}" -le 128 ] || _ap_k="$(printf '%s' "$_ap_k" | aacme_unhex | aacme_digest "$2")"
  _ap_i=""
  _ap_o=""
  _ap_n=0
  while [ "$_ap_n" -lt 64 ]; do
    _ap_b="${_ap_k%"${_ap_k#??}"}"
    _ap_k="${_ap_k#??}"
    _ap_i="$_ap_i$(printf '%02x' "$((0x${_ap_b:-00} ^ 0x36))")"
    _ap_o="$_ap_o$(printf '%02x' "$((0x${_ap_b:-00} ^ 0x5c))")"
    _ap_n=$((_ap_n + 1))
  done
  _ap_r="$({
    printf '%s' "$_ap_i" | aacme_unhex
    cat
  } | aacme_digest "$2")"
  _ap_r="$(printf '%s' "$_ap_o$_ap_r" | aacme_unhex | aacme_digest "$2")"
  if [ "$7" = "-binary" ]; then
    printf '%s' "$_ap_r" | aacme_unhex
  else
    printf '(stdin)= %s\n' "$_ap_r"
  fi
}

# DSM has no oathtool. Some DNS plugins need it for accounts with 2-factor
# authentication: "oathtool --base32 --totp SECRET".
oathtool() {
  for _ap_a in "$@"; do :; done
  _ap_p=python3
  command -v python3 >/dev/null 2>&1 || _ap_p=python
  printf '%s' "$_ap_a" | command "$_ap_p" -E -s "${AACME_TARGET}/lib/totp.py"
}

# The External Account Binding credentials of --register-account can come from
# the environment, which only the package user can read.
registeraccount() {
  _initpath
  _regAccount "$1" "${2:-$ACME_EAB_KID}" "${3:-$ACME_EAB_HMAC_KEY}"
}
