#!/bin/sh
# Generate (or re-issue) the algorithm test certificates for
# Crypt::OpenSSL::X509: ML-DSA, SLH-DSA, Ed25519, Ed448, DSA and the two
# mixed key/signature certificates.  See keys/README for the key map.
#
# Requires OpenSSL >= 3.5 (ML-DSA and SLH-DSA in the default provider;
# -not_before/-not_after arrived in 3.4).  Lives in maint/ and changes to
# the repository root itself, so it can be run from any directory.
#
# Existing private keys in keys/ are REUSED, never regenerated, so a
# re-run keeps every public key, and with it the pubkey, pubkey_type,
# bit_length and subject hash values the tests assert on.  Re-issuing
# still changes each certificate's serial number and fingerprints, so
# after running this update the tables in t/x509-ml-dsa.t,
# t/x509-slh-dsa.t, t/x509-eddsa.t and t/x509-dsa.t from the summary
# printed at the end.  Delete a key first only if you really want a new
# public key.
set -eu

# Resolve certs/ and keys/ against the repository root (the parent of
# this script's directory) rather than the caller's cwd.
cd "$(dirname "$0")/.."

openssl version
NOT_BEFORE=20260101000000Z
NOT_AFTER=20560101000000Z          # fixed dates so checkend() tests are stable
SUBJ_BASE="/C=CA/ST=New Brunswick/L=Moncton/O=Crypt-OpenSSL-X509"
mkdir -p certs keys

# genkey ALG NAME [genpkey options...]: create keys/NAME.key unless present.
genkey() {
  alg=$1; name=$2; shift 2
  if [ -f "keys/$name.key" ]; then
    echo "keys/$name.key exists, reusing"
  else
    openssl genpkey -algorithm "$alg" "$@" -out "keys/$name.key"
  fi
}

# 1. Self-signed certificates: key algorithm == signature algorithm.
#    No digest option: ML-DSA, SLH-DSA and EdDSA reject one.
for ALG in ML-DSA-44 ML-DSA-65 ML-DSA-87 \
           SLH-DSA-SHA2-128s SLH-DSA-SHA2-128f SLH-DSA-SHAKE-256s \
           ED25519 ED448; do
  name=$(echo "$ALG" | tr 'A-Z' 'a-z')
  genkey "$ALG" "$name"
  openssl req -new -x509 -key "keys/$name.key" \
      -subj "$SUBJ_BASE/CN=$ALG self-signed" \
      -not_before "$NOT_BEFORE" -not_after "$NOT_AFTER" \
      -addext "subjectAltName=DNS:$name.example.com" \
      -addext "keyUsage=critical,digitalSignature" \
      -out "certs/$name.pem"
done

# 2. DSA-2048, self-signed with SHA-256.  Exercises the legacy DSA code
#    paths, which the real-world fixtures in certs/ never did.
if [ ! -f keys/dsa-2048.key ]; then
  openssl genpkey -genparam -algorithm DSA -pkeyopt dsa_paramgen_bits:2048 \
      -out dsa-params.pem
  openssl genpkey -paramfile dsa-params.pem -out keys/dsa-2048.key
  rm -f dsa-params.pem
else
  echo "keys/dsa-2048.key exists, reusing"
fi
openssl req -new -x509 -key keys/dsa-2048.key -sha256 \
    -subj "$SUBJ_BASE/CN=DSA-2048 self-signed" \
    -not_before "$NOT_BEFORE" -not_after "$NOT_AFTER" \
    -addext "subjectAltName=DNS:dsa-2048.example.com" \
    -addext "keyUsage=critical,digitalSignature" \
    -out certs/dsa-2048.pem

# 3. Mixed certificates, so key_alg_name and sig_alg_name differ.
#    (a) ML-DSA-65 CA issues an RSA-2048 leaf: classical key, PQ signature.
genkey RSA rsa-leaf -pkeyopt rsa_keygen_bits:2048
openssl req -new -key keys/rsa-leaf.key \
    -subj "$SUBJ_BASE/CN=RSA leaf signed by ML-DSA-65" -out rsa-leaf.csr
openssl x509 -req -in rsa-leaf.csr -CA certs/ml-dsa-65.pem -CAkey keys/ml-dsa-65.key \
    -set_serial 1001 -not_before "$NOT_BEFORE" -not_after "$NOT_AFTER" \
    -out certs/rsa-key-ml-dsa-65-sig.pem
#    (b) RSA CA issues an ML-DSA-44 leaf: PQ key, classical signature.
#        rsa-leaf.key doubles as the throwaway CA key; the CA certificate
#        is not kept.  -sha256 pins the signature algorithm name.
openssl req -new -x509 -key keys/rsa-leaf.key -subj "$SUBJ_BASE/CN=RSA test CA" \
    -not_before "$NOT_BEFORE" -not_after "$NOT_AFTER" -out rsa-ca.pem
openssl req -new -key keys/ml-dsa-44.key \
    -subj "$SUBJ_BASE/CN=ML-DSA-44 leaf signed by RSA" -out ml-dsa-44-leaf.csr
openssl x509 -req -in ml-dsa-44-leaf.csr -CA rsa-ca.pem -CAkey keys/rsa-leaf.key \
    -set_serial 1002 -not_before "$NOT_BEFORE" -not_after "$NOT_AFTER" -sha256 \
    -out certs/ml-dsa-44-key-rsa-sig.pem
rm -f rsa-leaf.csr ml-dsa-44-leaf.csr rsa-ca.pem

# 4. Summary of the values the test tables hard-code.  Only the
#    certificates this script writes are listed, not everything in certs/.
echo
echo "=== values for the t/x509-*.t tables ==="
for name in ml-dsa-44 ml-dsa-65 ml-dsa-87 \
            slh-dsa-sha2-128s slh-dsa-sha2-128f slh-dsa-shake-256s \
            ed25519 ed448 dsa-2048 rsa-key-ml-dsa-65-sig ml-dsa-44-key-rsa-sig; do
  pem="certs/$name.pem"
  echo "--- $pem"
  openssl x509 -in "$pem" -noout -serial -subject_hash -issuer_hash
  for d in md5 sha1 sha224 sha256 sha384 sha512; do
    openssl x509 -in "$pem" -noout -fingerprint -"$d"
  done
  openssl x509 -in "$pem" -noout -text \
    | grep -E "Public Key Algorithm|^    Signature Algorithm" | sed "s/^ *//" | sort -u
  printf 'pubkey line 1: '; openssl x509 -in "$pem" -noout -pubkey | sed -n 2p
done
