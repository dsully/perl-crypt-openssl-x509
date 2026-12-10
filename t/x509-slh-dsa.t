# SLH-DSA (FIPS 205) certificates. Requires OpenSSL 3.5 or later; on older
# OpenSSL the certificate still parses but the public key cannot be decoded,
# so pubkey_type returns undef and each block is skipped.

use strict;
use warnings;
use Test::More;

my @certs = (
  {
    file     => 'certs/slh-dsa-sha2-128s.pem',
    type     => 'slh-dsa-sha2-128s',
    alg      => 'SLH-DSA-SHA2-128s',
    bits     => 256,
    serial   => '54F7DCCDAC84E34D40E39F0ED51AEE24429E3503',
    hash     => '3c86a8ff',
    sha1     => '87:A6:13:26:EE:96:D2:47:7A:33:45:34:18:A6:FB:E8:FD:F0:E0:BC',
    sha256   => 'EB:6D:A6:B4:D5:53:C4:29:B1:E7:69:D8:61:54:62:E9:8D:05:B3:D6:0A:49:4E:A2:EF:84:92:7F:50:46:3D:43',
    pubkey   => 'MDAwCwYJYIZIAWUDBAMUAyEAIozHQFO3qRobLCqaBEI9KAMTPQ23OAot2K3bpwh3',
  },
  {
    file     => 'certs/slh-dsa-sha2-128f.pem',
    type     => 'slh-dsa-sha2-128f',
    alg      => 'SLH-DSA-SHA2-128f',
    bits     => 256,
    serial   => '386AB253830CEDA6557DEC6DD24D7F28F06C84F8',
    hash     => 'c392877e',
    sha1     => '26:66:70:30:E7:83:D7:84:07:C7:08:48:FB:7C:D7:CA:10:65:FE:A5',
    sha256   => 'CF:68:7A:A1:F7:B3:12:BB:B3:C3:86:D5:9B:53:E9:C1:04:B1:FD:51:1E:D7:0D:67:1B:5E:82:EE:61:83:7E:8B',
    pubkey   => 'MDAwCwYJYIZIAWUDBAMVAyEAmzCF1n1kkzlqk4+MWW0SxVbR3cSQkH62Sk+g4a2d',
  },
  {
    file     => 'certs/slh-dsa-shake-256s.pem',
    type     => 'slh-dsa-shake-256s',
    alg      => 'SLH-DSA-SHAKE-256s',
    bits     => 512,
    serial   => '4077108FAFBC0359D0850DDF0C7513A3443DEBE7',
    hash     => '5a45be6d',
    sha1     => '1C:50:DF:88:12:44:FC:B8:7B:5D:83:F6:EA:7C:83:F1:68:91:4E:CA',
    sha256   => 'FB:8D:72:E3:82:6D:C5:3A:59:F8:09:6F:FD:E1:36:E3:59:D3:43:DC:AE:62:D7:34:FC:F2:85:39:4A:0D:6F:A5',
    pubkey   => 'MFAwCwYJYIZIAWUDBAMeA0EAoQQc6QYKgNhREcijr8B/ff4IAI3t1hqsxvbFGH6r',
  },
);

# Number of assertions inside each SKIP block below.
my $PER_CERT = 18;

plan tests => 1 + @certs * (1 + $PER_CERT);

use_ok('Crypt::OpenSSL::X509');

for my $c (@certs) {
  my $x509 = Crypt::OpenSSL::X509->new_from_file($c->{file});
  isa_ok($x509, 'Crypt::OpenSSL::X509', $c->{file});

  my $type = $x509->pubkey_type;
  my $name = "$c->{alg} self-signed";
  my $dn   = "C=CA, ST=New Brunswick, L=Moncton, O=Crypt-OpenSSL-X509, CN=$name";

  SKIP: {
    skip "SLH-DSA keys are not supported by this OpenSSL", $PER_CERT
      unless defined $type;

    is($type,                 $c->{type}, "$c->{alg}: pubkey_type");
    is($x509->key_alg_name,   $c->{alg},  "$c->{alg}: key_alg_name");
    is($x509->sig_alg_name,   $c->{alg},  "$c->{alg}: sig_alg_name");
    is($x509->bit_length,     $c->{bits}, "$c->{alg}: bit_length");

    is($x509->serial,             $c->{serial}, "$c->{alg}: serial");
    is($x509->fingerprint_sha1,   $c->{sha1},   "$c->{alg}: fingerprint_sha1");
    is($x509->fingerprint_sha256, $c->{sha256}, "$c->{alg}: fingerprint_sha256");

    is($x509->subject, $dn, "$c->{alg}: subject");
    is($x509->issuer,  $dn, "$c->{alg}: issuer");
    ok($x509->is_selfsigned,   "$c->{alg}: is_selfsigned");
    is($x509->hash,         $c->{hash}, "$c->{alg}: hash");
    is($x509->subject_hash, $c->{hash}, "$c->{alg}: subject_hash");
    is($x509->issuer_hash,  $c->{hash}, "$c->{alg}: issuer_hash");

    is($x509->notBefore, 'Jan  1 00:00:00 2026 GMT', "$c->{alg}: notBefore");
    is($x509->notAfter,  'Jan  1 00:00:00 2056 GMT', "$c->{alg}: notAfter");

    my $pem = $x509->pubkey;
    like($pem, qr/^-----BEGIN PUBLIC KEY-----\n/, "$c->{alg}: pubkey is SubjectPublicKeyInfo PEM");
    like($pem, qr/\n\Q$c->{pubkey}\E\n/,         "$c->{alg}: pubkey content matches openssl x509 -pubkey");

    is_deeply($x509->subjectaltname, [ { dNSName => "$c->{type}.example.com" } ],
      "$c->{alg}: subjectAltName");
  }
}
