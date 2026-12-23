# Used by e2e.sh: calls of acme.sh and its plugins that carry credentials, with
# acme.sh loaded into this shell. U is the address of tests/echo_server.py.
mkdir -p "$LE_CONFIG_HOME"
set -- --version
. "$LE_WORKING_DIR/acme.sh" >/dev/null 2>&1

_H1='X-Key: head"er\secret'
_post 'body"secret\
line 2 ü %s' "$U/p?k=urlsecret" "" PUT
echo
_get "$U/g?k=urlsecret"
echo
_H1=""
curl -s -u user:usersecret -d "direct secret" "$U/d"
echo
printf msg | _hmac sha256 736563726574 hex
_exists oathtool && oathtool --base32 --totp "GEZDGNBVGY3TQOJQ GEZDGNBVGY3TQOJQ" | grep -c '^[0-9]\{6\}$'
oathtool --base32 --totp "not base32!" 2>/dev/null || echo refused
