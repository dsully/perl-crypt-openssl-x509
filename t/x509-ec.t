
use Test::More tests => 31;

BEGIN { use_ok('Crypt::OpenSSL::X509') };

my $x509 = Crypt::OpenSSL::X509->new_from_file('certs/thawte-ec.pem');
isa_ok($x509, 'Crypt::OpenSSL::X509');

my $type = $x509->pubkey_type;

SKIP: {
	skip 'Test irrelevant without ec-support in openssl', 29 unless defined($type);
	is($type, 'ec', 'ec type');
	is($x509->sig_alg_name, 'ecdsa-with-SHA384', 'sig algo');
	is($x509->key_alg_name, 'id-ecPublicKey', 'key algo');
	ok($x509->bit_length == 384, 'bit length');
	is($x509->curve, 'secp384r1', 'curve');

	ok($x509->serial() eq '35FC265CD9844FC93D263D579BAED756', 'serial()');


	ok($x509->fingerprint_md5() eq '74:9D:EA:60:24:C4:FD:22:53:3E:CC:3A:72:D9:29:4F', 'fingerprint_md5()');

	ok($x509->fingerprint_sha1() eq 'AA:DB:BC:22:23:8F:C4:01:A1:27:BB:38:DD:F4:1D:DB:08:9E:F0:12', 'fingerprint_sha1()');

	ok($x509->fingerprint_sha224() eq '9E:64:F0:14:FF:E0:65:F6:DE:0F:4B:0D:76:21:B5:73:44:9D:D1:7B:3B:76:CC:8B:FE:7E:B2:59', 'fingerprint_sha224()');

	ok($x509->fingerprint_sha256() eq 'A4:31:0D:50:AF:18:A6:44:71:90:37:2A:86:AF:AF:8B:95:1F:FB:43:1D:83:7F:1E:56:88:B4:59:71:ED:15:57', 'fingerprint_sha256()');

	ok($x509->fingerprint_sha384() eq '4A:31:39:AE:A7:1D:BD:AC:1D:F2:E5:47:09:0E:D7:99:8C:B7:F6:22:20:F2:54:06:2A:28:0D:96:57:04:CD:69:00:37:42:96:A4:1B:03:F6:9F:51:91:5B:05:86:0E:16', 'fingerprint_sha384()');

	ok($x509->fingerprint_sha512() eq '14:1C:F1:68:2E:D8:2B:C3:33:F9:1B:CD:E9:A8:2C:C8:6D:19:B4:81:FC:23:CE:80:47:60:5D:98:2D:B9:F3:A5:6D:40:64:20:CD:3D:6B:16:D6:2C:FD:A3:CA:41:EF:BD:A4:C3:CA:8E:7A:D8:C9:F5:9D:2B:36:CA:34:28:01:9B', 'fingerprint_sha512()');

	ok($x509->issuer() eq 'C=US, O=thawte, Inc., OU=(c) 2007 thawte, Inc. - For authorized use only, CN=thawte Primary Root CA - G2', 'issuer()');

	ok($x509->subject() eq 'C=US, O=thawte, Inc., OU=(c) 2007 thawte, Inc. - For authorized use only, CN=thawte Primary Root CA - G2', 'subject()');


	ok($x509->is_selfsigned(), 'is_selfsigned()');

	if (Crypt::OpenSSL::X509::OPENSSL_VERSION_NUMBER >= 0x10000000) {
		ok($x509->hash() eq 'c089bbbd', 'hash()');
		ok($x509->subject_hash() eq 'c089bbbd', 'subject_hash()');
		ok($x509->issuer_hash() eq 'c089bbbd', 'issuer_hash()');
	} else {
		ok($x509->hash() eq 'c089bbbd', 'hash()');
		ok($x509->subject_hash() eq 'c089bbbd', 'subject_hash()');
		ok($x509->issuer_hash() eq 'c089bbbd', 'issuer_hash()');
	}

	is($x509->version, '02', 'version');

	ok($x509->num_extensions() eq '3', 'num_extensions()');

	ok($exts = $x509->extensions_by_oid(), 'extension_by_oid()');

	ok($x509->has_extension_oid('2.5.29.19'), 'has_extension_oid(2.5.29.19)');

	is($$exts{'2.5.29.19'}->object()->name(),'X509v3 Basic Constraints', 'Extension->object()->name()');
	ok($$exts{'2.5.29.19'}->is_critical(), 'basic constraints is critical');
	ok($$exts{'2.5.29.19'}->basicC('ca'), 'basicConstraints CA: TRUE 2.4.1');

	like(my $pubkey = $x509->pubkey(), qr/-----BEGIN PUBLIC KEY-----/, "Correct public key format") ;
	like($pubkey, qr/AFG6DAJSLSKkQjnE/, "EC Public Key matches");
	like($x509->notBefore(), qr/Nov  5 00:00:00 2007 GMT/, "Not Before date matches");
	like($x509->notAfter(), qr/Jan 18 23:59:59 2038 GMT/, "Not After date matches");
}
