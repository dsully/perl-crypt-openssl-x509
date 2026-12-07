# NAME

Crypt::OpenSSL::X509 - Perl extension to OpenSSL's X509 API.

# SYNOPSIS

    use Crypt::OpenSSL::X509;

    my $x509 = Crypt::OpenSSL::X509->new_from_file('cert.pem');

    print $x509->pubkey() . "\n";
    print $x509->subject() . "\n";
    print $x509->hash() . "\n";
    print $x509->email() . "\n";
    print $x509->issuer() . "\n";
    print $x509->issuer_hash() . "\n";
    print $x509->notBefore() . "\n";
    print $x509->notAfter() . "\n";
    print $x509->modulus() . "\n";
    print $x509->exponent() . "\n";
    print $x509->fingerprint_md5() . "\n";
    print $x509->fingerprint_sha256() . "\n";
    print $x509->as_string() . "\n";

    my $x509 = Crypt::OpenSSL::X509->new_from_string(
      $der_encoded_data, Crypt::OpenSSL::X509::FORMAT_ASN1
    );

    # given a time offset of $seconds, will the certificate be valid?
    if ($x509->checkend($seconds)) {
      # cert is expired at $seconds offset
    } else {
      # cert is ok at $seconds offset
    }

    my $exts = $x509->extensions_by_oid();

    foreach my $oid (keys %$exts) {
      my $ext = $$exts{$oid};
      print $oid, " ", $ext->object()->name(), ": ", $ext->value(), "\n";
    }

# ABSTRACT

    Crypt::OpenSSL::X509 - Perl extension to OpenSSL's X509 API.

# DESCRIPTION

    This implement a large majority of OpenSSL's useful X509 API.

    The email() method supports both certificates where the
    subject is of the form:
    "... CN=Firstname lastname/emailAddress=user@domain", and also
    certificates where there is a X509v3 Extension of the form
    "X509v3 Subject Alternative Name: email=user@domain".

## SUPPORTED OPENSSL VERSIONS

This module supports multiple versions of OpenSSL and maintains backward compatibility:

- OpenSSL 1.0.x - Legacy support (1.0.2 and later)
- OpenSSL 1.1.x - Full support
- OpenSSL 3.x - Full support (current stable)
- OpenSSL 4.x - Full support (with ASN1 opaque structure compatibility)
- LibreSSL 2.x/3.x - Compatible

OpenSSL 4.0.0 introduced opaque ASN1 string types, requiring the use of accessor functions instead of direct structure member access. This module uses conditional compilation to maintain compatibility across all versions while supporting the new OpenSSL 4.x API requirements.

## EXPORT

None by default.

On request:

        FORMAT_UNDEF FORMAT_ASN1 FORMAT_TEXT FORMAT_PEM
        FORMAT_PKCS12 FORMAT_SMIME FORMAT_ENGINE FORMAT_IISSGC

# FUNCTIONS

## X509 CONSTRUCTORS

- new ( )

    Create a new X509 object.

- new\_from\_string ( STRING \[ FORMAT \] )
- new\_from\_file ( FILENAME \[ FORMAT \] )

    Create a new X509 object from a string or file. `FORMAT` should be `FORMAT_ASN1` or `FORMAT_PEM`.

## X509 ACCESSORS

- subject

    Subject name as a string.

- issuer

    Issuer name as a string.

- issuer\_hash

    Issuer name hash as a string.

- serial

    Serial number as a string.

- hash

    Alias for subject\_hash

- subject\_hash

    Subject name hash as a string.

- notBefore

    `notBefore` time as a string.

- notAfter

    `notAfter` time as a string.

- email

    Email addresses as string, if multiple addresses found, they are separated by a space (' ').

- version

    Certificate version as a string.

- sig\_alg\_name

    Signature algorithm name as a string, for example `sha256WithRSAEncryption`,
    `ecdsa-with-SHA384` or `ML-DSA-65`.

- key\_alg\_name

    Public key algorithm name as a string, for example `rsaEncryption`,
    `id-ecPublicKey`, `ED25519` or `ML-DSA-65`.

- pubkey\_type

    Lower-cased OpenSSL name of the public key type: `rsa`, `dsa`, `ec`,
    `ed25519`, `ed448`, `ml-dsa-44`, `ml-dsa-65`, `ml-dsa-87`,
    `slh-dsa-sha2-128s` and so on. Returns undef when the key cannot be
    decoded by the linked OpenSSL.

- curve

    Name of the EC curve used in the public key.

## X509 METHODS

- subject\_name ( )
- issuer\_name ( )

    Return a Name object for the subject or issuer name. Methods for handling Name objects are given below.

- is\_selfsigned ( )

    Return Boolean value if subject and issuer name are the same.

- as\_string ( \[ FORMAT \] )

    Return the certificate as a string in the specified format. `FORMAT` can be one of `FORMAT_PEM` (the default) or `FORMAT_ASN1`.

- modulus ( )

    Return the modulus for an RSA public key as a string of hex digits. For DSA and EC return the public key. Other algorithms are not supported.

- bit\_length ( )

    Size of the public key in bits as reported by OpenSSL: the modulus for
    RSA, `p` for DSA, the group order for EC, 256 for Ed25519, 456 for
    Ed448, and the public key length for ML-DSA and SLH-DSA (for example
    15616 for ML-DSA-65). For post-quantum keys this is not a security
    strength.

- fingerprint\_md5 ( )
- fingerprint\_sha1 ( )
- fingerprint\_sha224 ( )
- fingerprint\_sha256 ( )
- fingerprint\_sha384 ( )
- fingerprint\_sha512 ( )

    Return the specified message digest for the certificate.

- checkend( OFFSET )

    Given an offset in seconds, will the certificate be expired? Returns True if the certificate will be expired. False otherwise.

- pubkey ( )

    Return the public key as PEM. RSA keys are returned in PKCS#1 form
    (`BEGIN RSA PUBLIC KEY`); every other key type is returned as a
    SubjectPublicKeyInfo (`BEGIN PUBLIC KEY`), the same output as
    `openssl x509 -pubkey -noout`. ML-DSA and SLH-DSA keys require
    OpenSSL 3.5 or later; Ed25519 and Ed448 require 1.1.1 or later.

- num\_extensions ( )

    Return the number of extensions in the certificate.

- extension ( INDEX )

    Return the Extension specified by the integer `INDEX`.
    Methods for handling Extension objects are given below.

- extensions\_by\_oid ( )
- extensions\_by\_name ( )
- extensions\_by\_long\_name ( )

    Return a hash of Extensions indexed by OID or name.

- has\_extension\_oid ( OID )

    Return true if the certificate has the extension specified by `OID`.

- subjectaltname ( )

    Uses Convert::ASN1 to extract the Subject Alternative Names from the X509 object.
    subjectaltname ( ) returns an array of objects, each object representing a SAN.

    These could be of the following types (as defined in the embedded ASN.1 schema):

    - rfc822Name — email address (IA5String)
    - dNSName — DNS hostname (IA5String)
    - x400Address — X.400 address (ANY)
    - directoryName — Distinguished Name (RDNSequence)
    - ediPartyName — EDI party name (EDIPartyName)
    - uniformResourceIdentifier — URI (IA5String)
    - iPAddress — IP address (OCTET STRING; 4 bytes IPv4, 16 bytes IPv6)
    - registeredID — OID (OBJECT IDENTIFIER)

    Note: `otherName` (tag \[0\] in RFC 5280) is not implemented and will never appear in the output.

        [
            {
                'rfc822Name' => 'altuser@mpi-sws.org'
            },
            {
                'rfc822Name' => 'user@mpi-sws.org'
            },
        ]

## X509::Extension METHODS

- critical ( )

    Return a value indicating if the extension is critical or not.
    FIXME: the value is an ASN.1 BOOLEAN value.

- object ( )

    Return the ObjectID of the extension.
    Methods for handling ObjectID objects are given below.

- value ( )

    Return the value of the extension as an asn1parse(1) style hex dump.

- as\_string ( )

    Return a human-readable version of the extension as formatted by X509V3\_EXT\_print. Note that this will return an empty string for OIDs with unknown ASN.1 encodings.

- basicC ( TYPE )

    Return the value of a basicConstraints field. `TYPE` must be `"ca"` (returns 1 if the certificate is a CA, 0 otherwise) or `"pathlen"` (returns the path length constraint, or 0 if absent).

    **Throws** if the basicConstraints extension DER cannot be parsed. Callers that process certificates from untrusted sources should wrap this call in `eval {}`:

        my $is_ca = eval { $ext->basicC('ca') } // 0;

- ia5string ( )

    Return the value of an IA5String extension (e.g. `nsComment`) as a string. Returns an empty string if the extension DER cannot be parsed.

- bit\_string ( )

    Return the bit-string value of a key usage or Netscape certificate type extension as a string of `0`/`1` characters. Returns an empty string if the extension DER cannot be parsed.

- auth\_att ( )

    Return 1 if the Authority Key Identifier extension contains a keyIdentifier field, 0 otherwise. Returns 0 if the extension DER cannot be parsed.

- keyid\_data ( )

    Return the key identifier octets from a subjectKeyIdentifier or authorityKeyIdentifier extension as a binary string. Returns an empty string if the extension DER cannot be parsed or if the optional keyIdentifier field is absent.

- extendedKeyUsage ( )

    Return the extended key usage OIDs as a space-separated string of short names (e.g. `"serverAuth clientAuth"`). OIDs with no registered short name are silently omitted. Returns an empty string if the extension DER cannot be parsed.

## X509::ObjectID METHODS

- name ( )

    Return the long name of the object as a string.

- oid ( )

    Return the numeric dot-separated form of the object identifier as a string.

## X509::Name METHODS

- as\_string ( )

    Return a string representation of the Name

- entries ( )

    Return an array of Name\_Entry objects. Methods for handling Name\_Entry objects are given below.

- has\_entry ( TYPE \[ LASTPOS \] )
- has\_long\_entry ( TYPE \[ LASTPOS \] )
- has\_oid\_entry ( TYPE \[ LASTPOS \] )

    Return true if a name has an entry of the specified `TYPE`. Depending on the function the `TYPE` may be in the short form (e.g. `CN`), long form (`commonName`) or OID (`2.5.4.3`). If `LASTPOS` is specified then the search is made from that index rather than from the start.

- get\_index\_by\_type ( TYPE \[ LASTPOS \] )
- get\_index\_by\_long\_type ( TYPE \[ LASTPOS \] )
- get\_index\_by\_oid\_type ( TYPE \[ LASTPOS \] )

    Return the index of an entry of the specified `TYPE` in a name. Depending on the function the `TYPE` may be in the short form (e.g. `CN`), long form (`commonName`) or OID (`2.5.4.3`). If `LASTPOS` is specified then the search is made from that index rather than from the start.

- get\_entry\_by\_type ( TYPE \[ LASTPOS \] )
- get\_entry\_by\_long\_type ( TYPE \[ LASTPOS \] )

    These methods work similarly to get\_index\_by\_\* but return the Name\_Entry rather than the index.

## X509::Name\_Entry METHODS

- as\_string ( \[ LONG \] )

    Return a string representation of the Name\_Entry of the form `typeName=Value`. If `LONG` is 1, the long form of the type is used.

- type ( \[ LONG \] )

    Return a string representation of the type of the Name\_Entry. If `LONG` is 1, the long form of the type is used.

- value ( )

    Return a string representation of the value of the Name\_Entry.

- is\_printableString ( )
- is\_ia5string ( )
- is\_utf8string ( )
- is\_asn1\_type ( \[ASN1\_TYPE\] )

    Return true if the Name\_Entry value is of the specified type. The value of `ASN1_TYPE` should be as listed in OpenSSL's `asn1.h`.

# DIAGNOSTICS

- **\*\*\* OpenSSL could not be found or linked \*\*\*** (during `perl Makefile.PL`)

    `Makefile.PL` performs a trial compile and link against OpenSSL's headers and
    libraries (`libssl`/`libcrypto`) using the include and library paths guessed
    by [Crypt::OpenSSL::Guess](https://metacpan.org/pod/Crypt%3A%3AOpenSSL%3A%3AGuess). If that trial fails, `Makefile.PL` aborts
    immediately with this message rather than generating a `Makefile` that would
    later fail during `make` with a wall of "undefined reference" linker errors
    and no indication that OpenSSL was the cause.

    The diagnostic includes the include/library flags that were guessed and any
    compiler/linker error message captured, to help identify why OpenSSL wasn't
    found. Raw compiler/linker output (if any) is printed to the terminal
    immediately before this diagnostic, not repeated within it.

    **Remedy**: install your OS's OpenSSL development package (e.g. `libssl-dev`
    on Debian/Ubuntu, `openssl-devel` on RHEL/Fedora, `openssl` via Homebrew on
    macOS), or point at a specific OpenSSL installation with:

        OPENSSL_PREFIX=/path/to/openssl perl Makefile.PL

    If you are certain OpenSSL is installed correctly and this check is a false
    positive for your platform, it can be bypassed with:

        PERL_CRYPT_OPENSSL_X509_SKIP_OPENSSL_CHECK=1 perl Makefile.PL

    See [GitHub issue #67](https://github.com/dsully/perl-crypt-openssl-x509/issues/67)
    for background on the failure mode this check catches.

# ISSUE REPORTING

Please report any bugs or feature requests using **GitHub**.

- [GitHub Issues](https://github.com/dsully/perl-crypt-openssl-x509/issues)

# SEE ALSO

- [OpenSSL website](https://www.openssl.org/)
- [Crypt::OpenSSL::RSA](https://metacpan.org/pod/Crypt::OpenSSL::RSA)
- [Crypt::OpenSSL::Bignum](https://metacpan.org/pod/Crypt::OpenSSL::Bignum)
- [Crypt::OpenSSL::Guess](https://metacpan.org/pod/Crypt::OpenSSL::Guess)

# AUTHOR

- Dan Sully, original author
- Jonas Brømsø, current maintainer
- Please see the ["ACKNOWLEDGEMENTS"](#acknowledgements) section for a list of contributors.

# ACKNOWLEDGEMENTS

In alphabetical order.

- @eserte
- @kmx
- @stphnlyd
- Ashley Hindmarsh @bestscarper
- Bernhard M. Wiedemann @bmwiedemann
- Brad Davidson @brandond
- Daniel Kahn Gillmor
- Daniel Risacher
- David O'Callaghan
- David Steinbrunner @dsteinbrunner
- dsteinwand
- Florian Schlichting @fschlich
- IKEDA Soji @ikedas
- James Hunt @jhunt
- James Rouzier @jrouzierinverse
- Johanna @0xxon
- Jonas Brømsø @jonasbn
- Louise Doran
- Maxime Besson @maxbes
- Michael McClimon @mmcclimon
- Michal Josef Špaček @michal-josef-spacek
- Neil Bowers @neilb
- Nicholas Harteau
- Otmar Lendl
- Patrick C. @errror
- Patrick Cernko
- Petr Pisar @ppisar
- pi-rho
- Salvador Fandiño @salva
- Sebastian Andrzej Siewior
- Sho Nakatani @laysakura
- Shoichi Kaji @skaji
- Timothy Legge @timlegge
- Todd Rinaldo @toddr
- Uli Scholler

# COPYRIGHT AND LICENSE

Copyright 2004 by Dan Sully

This library is free software; you can redistribute it and/or modify
it under the same terms as Perl itself.
