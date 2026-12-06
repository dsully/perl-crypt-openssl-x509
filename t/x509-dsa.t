use strict;
use warnings;
use Test::More tests => 21;

use_ok('Crypt::OpenSSL::X509');

my $file = 'certs/dsa-2048.pem';
my $dn   = 'C=CA, ST=New Brunswick, L=Moncton, O=Crypt-OpenSSL-X509, CN=DSA-2048 self-signed';

my $x509 = Crypt::OpenSSL::X509->new_from_file($file);
isa_ok($x509, 'Crypt::OpenSSL::X509', $file);

is($x509->pubkey_type,  'dsa',             'pubkey_type');
is($x509->key_alg_name, 'dsaEncryption',   'key_alg_name');
is($x509->sig_alg_name, 'dsa_with_SHA256', 'sig_alg_name');
is($x509->bit_length,   2048,              'bit_length is the size of p');

is($x509->serial,             '5174B0999B7DF149E9A97DF3B6B436BB889E1CAD', 'serial');
is($x509->fingerprint_sha1,   'B2:C3:89:B2:EF:B7:3D:23:38:09:56:3E:A0:5C:F8:8C:60:D9:B2:D5', 'fingerprint_sha1');
is($x509->fingerprint_sha256, 'D8:08:C0:BB:26:71:57:B8:B6:75:61:5F:F5:56:C4:18:67:8C:67:D3:63:4A:C1:B8:4D:E1:EF:EF:47:0F:06:E1', 'fingerprint_sha256');

is($x509->subject, $dn, 'subject');
is($x509->issuer,  $dn, 'issuer');
ok($x509->is_selfsigned, 'is_selfsigned');
is($x509->subject_hash, '33d058b1', 'subject_hash');

is($x509->notBefore, 'Jan  1 00:00:00 2026 GMT', 'notBefore');
is($x509->notAfter,  'Jan  1 00:00:00 2056 GMT', 'notAfter');

# pubkey() returns SubjectPublicKeyInfo PEM for DSA, as it always has;
# the first content line is what `openssl x509 -pubkey` prints.
my $pem = $x509->pubkey;
like($pem, qr/^-----BEGIN PUBLIC KEY-----\n/, 'pubkey is SubjectPublicKeyInfo PEM');
like($pem, qr/\nMIIDQzCCAjUGByqGSM44BAEwggIoAoIBAQDHy8z7TysJHZLmhzlTTcgz80jUvUux\n/,
  'pubkey content matches openssl x509 -pubkey');

# For DSA, modulus() is documented to return the public key y as hex.
my $y = $x509->modulus;
like($y, qr/^[0-9A-F]{512}$/, 'modulus is the 2048-bit DSA public key as hex');
like($y, qr/^B97ED874811F3F3E568EA1D31133BF7D/, 'modulus matches the openssl pub value');

ok(!eval { $x509->exponent; 1 }, 'exponent croaks for DSA');
ok(!eval { $x509->curve;    1 }, 'curve croaks for DSA');
