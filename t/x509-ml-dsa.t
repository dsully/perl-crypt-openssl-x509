use strict;
use warnings;

use Test::More;

my @certs = (
  {
    file     => 'certs/ml-dsa-44.pem',
    has_subjectaltname => 1,
    issuer   => 'C=CA, ST=New Brunswick, L=Moncton, O=Crypt-OpenSSL-X509, CN=ML-DSA-44 self-signed',
    subject  => 'C=CA, ST=New Brunswick, L=Moncton, O=Crypt-OpenSSL-X509, CN=ML-DSA-44 self-signed',
    type     => 'ml-dsa-44',
    sig_alg  => 'ML-DSA-44',
    key_alg  => 'ML-DSA-44',
    bits     => 10496,
    serial   => '0749859F4885BC0B012ADCFCF714844A06847188',
    hash     => '0300cceb',
    issuer_hash   => '0300cceb',
    is_selfsigned => 1,
    md5      => '0A:5D:D5:E7:B2:10:F5:A8:5F:D9:34:7A:E7:4B:89:C5',
    sha1     => 'C3:EC:CF:02:39:CB:04:9B:DC:3A:8E:28:6D:D2:36:EA:9B:EC:8D:45',
    sha224   => '12:63:9D:6D:F2:D5:5A:8D:D5:39:99:34:F1:F9:5D:5C:C7:F3:E4:60:77:FC:D1:52:81:8E:B1:BD',
    sha256   => '03:B2:8B:28:18:0F:13:04:20:7C:0C:54:9B:17:D3:DE:D0:CC:03:DF:63:B2:89:C4:D9:2A:E6:D1:B7:85:43:ED',
    sha384   => '37:0C:38:50:32:C0:58:A3:61:DD:3C:39:82:F8:66:82:61:0D:2C:6B:AD:7F:5D:57:25:82:8E:85:0E:BD:33:DC:2F:36:41:90:68:06:02:79:24:5B:85:6A:B4:A7:92:04',
    sha512   => '80:78:F1:D8:E9:22:C8:BD:CB:83:52:88:09:9B:2E:86:7D:4D:7C:43:9A:95:69:10:0E:79:2D:45:B3:B0:D3:93:90:84:89:75:42:DC:70:13:6B:09:79:8A:47:15:F3:28:D6:6D:AF:DE:48:B9:3A:41:43:3E:A0:8C:57:40:40:11',
    pubkey_header => '-----BEGIN PUBLIC KEY-----',
    pubkey   => 'ND+iERC9WeJ/ce1u31iboVUSxhKrdVvufA1p9cMytOfqB2AEwuaEvvx7xMIM/Ln6',
  },
  {
    file     => 'certs/ml-dsa-65.pem',
    has_subjectaltname => 1,
    issuer   => 'C=CA, ST=New Brunswick, L=Moncton, O=Crypt-OpenSSL-X509, CN=ML-DSA-65 self-signed',
    subject  => 'C=CA, ST=New Brunswick, L=Moncton, O=Crypt-OpenSSL-X509, CN=ML-DSA-65 self-signed',
    type     => 'ml-dsa-65',
    sig_alg  => 'ML-DSA-65',
    key_alg  => 'ML-DSA-65',
    bits     => 15616,
    serial   => '73CD58E1C1A0147442C141324FAEB85712B2521F',
    hash     => '79838622',
    issuer_hash   => '79838622',
    is_selfsigned => 1,
    md5      => 'BB:3E:D9:CD:DC:1D:91:D6:BF:2E:21:DE:DD:0C:6F:01',
    sha1     => 'A2:E0:E9:CD:EE:E8:D6:1E:FD:08:99:95:AC:4F:6F:75:6E:F5:A9:56',
    sha224   => 'EA:C9:C3:B3:D5:13:6D:11:FC:2D:E6:11:E1:DA:33:A7:78:71:0A:36:BF:F6:92:EB:64:41:CD:53',
    sha256   => 'F1:14:76:53:F4:3F:8E:A9:BA:42:65:A3:38:F3:11:DD:DD:1B:41:3B:C2:4E:28:52:DC:A7:49:F0:6E:68:4E:71',
    sha384   => '1B:A1:0C:D6:45:14:54:8A:4C:0E:82:63:6C:3C:98:43:2F:79:D3:BF:3D:25:B2:08:85:8B:5A:00:7A:8E:52:4B:02:6B:4F:EA:DC:74:AF:B3:62:15:90:99:05:B1:75:62',
    sha512   => '74:6F:0C:0E:BA:67:8A:A4:EA:A1:0B:76:45:39:1A:14:C1:34:02:29:95:F2:B7:58:E4:92:BA:56:5F:5E:0A:74:21:2B:D3:89:89:45:E8:56:F8:B1:E1:53:CD:3C:0D:EC:6C:C1:03:72:6D:F3:25:16:68:AB:CF:10:82:F7:66:98',
    pubkey_header => '-----BEGIN PUBLIC KEY-----',
    pubkey   => '0gTAhBfnY58lNxQmULEpUwlWBa+yYUJ+V3E8nRr2YDa+57gnfbc94XiM1BSnc2Ie',
  },
  {
    file     => 'certs/ml-dsa-87.pem',
    has_subjectaltname => 1,
    issuer   => 'C=CA, ST=New Brunswick, L=Moncton, O=Crypt-OpenSSL-X509, CN=ML-DSA-87 self-signed',
    subject  => 'C=CA, ST=New Brunswick, L=Moncton, O=Crypt-OpenSSL-X509, CN=ML-DSA-87 self-signed',
    type     => 'ml-dsa-87',
    sig_alg  => 'ML-DSA-87',
    key_alg  => 'ML-DSA-87',
    bits     => 20736,
    serial   => '5EA57B30BF2174CE4E8114B4AB922250FE53C4BB',
    hash     => '9e54d44c',
    issuer_hash   => '9e54d44c',
    is_selfsigned => 1,
    md5      => 'AC:2F:DB:EA:53:19:40:9A:3A:49:A2:A9:FF:A5:AF:57',
    sha1     => 'B8:63:0E:CA:2D:EE:4B:48:FC:43:FF:B8:79:B0:CF:8C:29:77:14:12',
    sha224   => 'E3:79:2A:E3:69:B0:88:4B:9D:65:CE:F8:02:0E:56:EF:21:CB:0B:5E:6C:57:BD:E4:64:31:1A:03',
    sha256   => '6A:94:0F:42:24:4C:8E:B7:90:B0:37:48:66:61:DD:88:20:CF:49:39:1D:7B:A8:B2:F5:5B:4E:70:17:19:9D:B5',
    sha384   => 'F0:30:79:4B:0D:79:4B:BC:AE:B2:2F:8B:D3:A0:EE:46:A5:D7:FD:F6:9A:83:F0:FA:2A:5D:DB:90:92:4E:94:2E:4C:DA:28:F2:A8:0E:04:67:57:DA:25:26:BA:32:94:67',
    sha512   => 'D3:76:99:B2:12:E9:11:89:24:5C:E5:B4:E8:6E:10:DF:56:3D:EF:44:3C:A7:87:DB:32:9D:E7:FB:13:2A:11:C5:A7:28:E7:15:18:B8:59:4B:CE:88:06:7A:41:31:27:F2:A4:08:44:01:C8:F2:A8:A8:19:3C:81:A0:07:70:FE:42',
    pubkey_header => '-----BEGIN PUBLIC KEY-----',
    pubkey   => '4bRK8wFkEPDr7vF0gEqktndUm924ApbXUQTWoeszxhqiGLuGBBfRT490Oge/GLS3',
  },
  {
    file     => 'certs/ml-dsa-44-key-rsa-sig.pem',
    issuer   => 'C=CA, ST=New Brunswick, L=Moncton, O=Crypt-OpenSSL-X509, CN=RSA test CA',
    subject  => 'C=CA, ST=New Brunswick, L=Moncton, O=Crypt-OpenSSL-X509, CN=ML-DSA-44 leaf signed by RSA',
    type     => 'ml-dsa-44',
    key_alg  => 'ML-DSA-44',
    sig_alg  => 'sha256WithRSAEncryption',
    bits     => 10496,
    serial   => '03EA',
    hash     => '0c074eb0',
    issuer_hash   => '5918f2de',
    is_selfsigned => '',
    md5      => 'A5:F9:52:82:D9:20:0B:A8:71:9C:B2:95:3A:4E:0C:F9',
    sha1     => 'A1:DA:3D:5F:2E:F9:C7:4D:AA:37:21:6E:C2:B7:BB:6E:DC:B0:75:4B',
    sha224   => 'D7:25:62:64:DA:3C:00:15:83:BA:3D:BC:79:CB:79:51:6D:32:3D:2D:EB:A4:7D:53:56:9D:01:2F',
    sha256   => '0C:FD:73:00:F9:C7:3D:05:DA:49:C4:50:DB:CA:F9:AA:13:EE:17:D0:B7:69:5D:8D:5F:74:21:C7:97:BC:2F:4B',
    sha384   => '31:1C:0E:99:B0:13:69:4B:C5:DB:51:2A:D7:F0:02:BE:C8:25:52:55:47:3E:3B:68:4A:61:76:8D:FE:1B:D3:01:82:64:1C:FC:7D:EE:68:1A:AC:C0:3E:79:4B:2B:21:B4',
    sha512   => 'B0:A6:36:34:48:34:D8:9D:22:F2:CD:34:1F:14:62:48:9A:EC:1C:D3:EB:45:80:C4:D9:13:6B:EC:27:C4:A5:67:CA:62:6F:A3:34:39:47:3F:9A:4F:F4:0B:39:5D:7B:56:F6:4B:CE:41:CD:C2:0E:63:72:97:E5:B5:82:55:74:CD',
    has_subjectaltname => 0,
    pubkey_header => '-----BEGIN PUBLIC KEY-----',
    pubkey   => 'AB96mEtpN1nauKza9Ykk0PDdvaoTWtkgQzVQu8Yx2rqp+b+eZrfQvUKK/f5x7fyt',
  },
  {
    file     => 'certs/rsa-key-ml-dsa-65-sig.pem',
    exponent => '10001',
    issuer   => 'C=CA, ST=New Brunswick, L=Moncton, O=Crypt-OpenSSL-X509, CN=ML-DSA-65 self-signed',
    subject  => 'C=CA, ST=New Brunswick, L=Moncton, O=Crypt-OpenSSL-X509, CN=RSA leaf signed by ML-DSA-65',
    type     => 'rsa',
    key_alg  => 'rsaEncryption',
    sig_alg  => 'ML-DSA-65',
    bits     => 2048,
    serial   => '03E9',
    hash     => '882390a0',
    issuer_hash   => '79838622',
    is_selfsigned => '',
    md5      => '5C:76:2E:C4:86:9E:B8:4D:8F:AA:57:94:8F:69:C0:6B',
    sha1     => 'F9:D9:A0:49:3C:FA:5C:85:9B:A4:F7:80:01:80:61:67:68:41:86:22',
    sha224   => '9E:40:B1:E9:86:94:E3:79:FA:7A:2E:5B:91:82:3B:46:D6:3C:CD:10:C2:79:22:D2:9D:D2:FC:C4',
    sha256   => '3D:46:2A:83:1C:39:C0:42:2C:4C:57:F8:81:88:38:03:BF:DD:31:FB:8E:DE:73:31:03:CA:76:75:BB:54:13:BF',
    sha384   => '0A:30:4B:6A:00:FA:12:F8:C2:DB:44:C1:AE:6B:5A:8A:AC:D4:33:1C:48:9F:0D:90:21:B3:E1:CF:88:54:64:F9:CD:F7:EB:D0:5F:85:65:6F:F5:34:A8:5D:6A:28:85:62',
    sha512   => 'EB:68:A3:9C:67:FC:D2:EE:95:9E:45:E0:24:19:F9:12:43:C0:11:44:83:5A:85:B2:F7:9A:46:30:92:D9:60:5C:71:B7:B3:F6:99:EA:65:59:7D:C6:F8:D6:16:81:5E:3C:D5:CC:6E:2C:52:28:F0:BC:BD:96:1F:D9:18:76:8C:5C',
    has_subjectaltname => 0,
    pubkey_header => '-----BEGIN RSA PUBLIC KEY-----',
    pubkey   => 'C9MmmDyC4RQH2WDUjAxUXfqola46N2/vMG92Pq0aNdEM/7bD7fBAT3C3SBfztexg',
  },
);

# Number of assertions inside each SKIP block below (the nested
# sig_alg_name SKIP counts as one either way).
my $PER_CERT = 24;

plan tests => 1 + @certs * (1 + $PER_CERT);

use_ok('Crypt::OpenSSL::X509');

for my $c (@certs) {
  my $x509 = Crypt::OpenSSL::X509->new_from_file($c->{file});
  isa_ok($x509, 'Crypt::OpenSSL::X509', $c->{file});

  my $type = $x509->pubkey_type;

  SKIP: {
    skip "ML-DSA keys are not supported by this OpenSSL", $PER_CERT
      unless defined $type;

    is($type,                 $c->{type},    "$c->{type}: pubkey_type");
    is($x509->key_alg_name,   $c->{key_alg}, "$c->{key_alg}: key_alg_name");
    SKIP: {
      # The RSA-keyed leaf decodes on every OpenSSL, but its ML-DSA-65
      # signature OID is only named from 3.5; older versions print the
      # dotted form.
      skip "ML-DSA OIDs are not known to OpenSSL before 3.5", 1
        if $c->{sig_alg} =~ /^ML-DSA/
        && Crypt::OpenSSL::X509::OPENSSL_VERSION_NUMBER() < 0x30500000;
      is($x509->sig_alg_name, $c->{sig_alg}, "$c->{sig_alg}: sig_alg_name");
    }
    is($x509->bit_length,     $c->{bits},    "$c->{type}: bit_length");
    is(eval { $x509->exponent },     $c->{exponent}, "$c->{type}: exponent" . ($c->{exponent} ? "" : " croaks"));
    is(eval { $x509->pub_exponent }, $c->{exponent}, "$c->{type}: pub_exponent" . ($c->{exponent} ? "" : " croaks"));

    is($x509->serial,             $c->{serial}, "$c->{type}: serial");
    is($x509->fingerprint_md5,    $c->{md5},    "$c->{type}: fingerprint_md5");
    is($x509->fingerprint_sha1,   $c->{sha1},   "$c->{type}: fingerprint_sha1");
    is($x509->fingerprint_sha224, $c->{sha224}, "$c->{type}: fingerprint_sha224");
    is($x509->fingerprint_sha256, $c->{sha256}, "$c->{type}: fingerprint_sha256");
    is($x509->fingerprint_sha384, $c->{sha384}, "$c->{type}: fingerprint_sha384");
    is($x509->fingerprint_sha512, $c->{sha512}, "$c->{type}: fingerprint_sha512");

    is($x509->subject, $c->{subject}, "$c->{type}: subject");
    is($x509->issuer,  $c->{issuer}, "$c->{type}: issuer");
    is($x509->is_selfsigned, $c->{is_selfsigned}, "$c->{type}: is_selfsigned");
    is($x509->hash,         $c->{hash}, "$c->{type}: hash");
    is($x509->subject_hash, $c->{hash}, "$c->{type}: subject_hash");
    is($x509->issuer_hash,  $c->{issuer_hash}, "$c->{type}: issuer_hash");

    is($x509->notBefore, 'Jan  1 00:00:00 2026 GMT', "$c->{type}: notBefore");
    is($x509->notAfter,  'Jan  1 00:00:00 2056 GMT', "$c->{type}: notAfter");

    my $pem = $x509->pubkey;
    like($pem, qr/^$c->{pubkey_header}\n/, "$c->{type}: pubkey header is $c->{pubkey_header}");
    like($pem, qr/\n\Q$c->{pubkey}\E\n/,         "$c->{type}: pubkey content matches expected Crypt::OpenSSL::X509 pubkey");

    is_deeply($x509->subjectaltname,
      $c->{has_subjectaltname} ? [ { dNSName => "$c->{type}.example.com" } ] : [],
      "$c->{type}: subjectAltName");
  }
}
