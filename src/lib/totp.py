"""Codes for DNS providers that ask for 2-factor authentication (TOTP, RFC 6238).

Used by share/acme-private.sh in place of oathtool, which DSM does not have. The
base32 secret comes from standard input. Runs on Python 3, and 2.7 on DSM 6."""
import base64
import hashlib
import hmac
import struct
import sys
import time


def totp(secret, now):
    secret = "".join(secret.split()).replace("-", "").upper().rstrip("=")
    key = base64.b32decode(secret + "=" * (-len(secret) % 8))
    if not key:
        raise ValueError("empty secret")
    mac = bytearray(hmac.new(key, struct.pack(">Q", int(now) // 30), hashlib.sha1).digest())
    at = mac[-1] & 15
    return "%06d" % ((struct.unpack(">I", bytes(mac[at:at + 4]))[0] & 0x7FFFFFFF) % 1000000)


if __name__ == "__main__":
    try:
        print(totp(sys.stdin.read(), time.time()))
    except (TypeError, ValueError):
        sys.exit("The secret for 2-factor authentication is not valid base32.")
