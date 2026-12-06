# Ed25519 and Ed448 certificates (RFC 8410). Requires OpenSSL 1.1.1 or later;
# on older OpenSSL the certificate still parses but the public key cannot be
# decoded, so pubkey_type returns undef and each block is skipped.

use strict;
use warnings;
use Test::More;

my @certs = (
  {
    file     => 'certs/ed25519.pem',
    type     => 'ed25519',
    alg      => 'ED25519',
    bits     => 256,
    serial   => '16FB4A862C0F1A3AF852B31AE823DC087F19946A',
    hash     => '23956c60',
    sha1     => '08:DC:73:C7:0E:0A:C1:29:8B:C5:D7:E5:11:B0:B2:B9:17:69:4F:87',
    sha256   => '34:4C:AD:56:08:45:1A:BA:2D:41:BF:D3:B5:0F:65:ED:E9:C8:D4:0B:9F:59:D8:00:78:6A:1C:D7:B7:51:69:8D',
    pubkey   => 'MCowBQYDK2VwAyEA+wJPtHQqn+VbnywlFFCDfNPVGLLtIDx9VCJU1dQ+RDE=',
  },
  {
    file     => 'certs/ed448.pem',
    type     => 'ed448',
    alg      => 'ED448',
    bits     => 456,
    serial   => '2C71D7214FE39556025129D3DADD40DDAB959A8E',
    hash     => 'aa64bf71',
    sha1     => '47:EA:96:AE:25:26:CC:45:72:EB:A7:A8:FD:72:8B:53:02:8B:A6:76',
    sha256   => '74:70:E2:54:82:DD:61:56:B6:9E:69:E4:7E:95:AC:E5:22:FB:EF:FC:08:FB:10:BC:59:D6:D3:60:04:09:8D:EE',
    pubkey   => 'MEMwBQYDK2VxAzoASvz42y5pWgHZaIhncJmBiRM3qzyCznlDUtYnX34zprtQ6gqc',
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
    skip "EdDSA keys are not supported by this OpenSSL", $PER_CERT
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
