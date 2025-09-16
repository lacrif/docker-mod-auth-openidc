# docker-php-fpm-alpine

# Easy installation of library in official PHP Docker images

This repository contains a library that can be used to easily install a PHP extension inside the [official PHP Docker images](https://hub.docker.com/_/php/).

Supported docker images are:

- Alpine-based docker images: since Alpine 3.9 (minimum PHP version: 7.1)

## Usage

Copy the script from a Docker image

```Dockerfile
FROM alpine:latest

RUN apk update
RUN apk add --no-cache zip libzip curl gnupg libxml2 pcre openssl jansson cjose 

# Install Apache
RUN apk add --no-cache apache2 apache2-ssl apache2-utils apache2-proxy
COPY --from=build /usr/lib/apache2/mod_auth_openidc.so /usr/lib/apache2/mod_auth_openidc.so
```

## Configuration

A minimal working configuration would look like:

```conf
LoadModule auth_openidc_module modules/mod_auth_openidc.so

# OIDCRedirectURI is a vanity URL that must point to a path protected by this module but must NOT point to any content
OIDCRedirectURI https://<hostname>/secure/redirect_uri
OIDCCryptoPassphrase <password>

OIDCProviderMetadataURL <issuer>/.well-known/openid-configuration
OIDCClientID <client_id>
OIDCClientSecret <client_secret>

<Location /secure>
   AuthType openid-connect
   Require valid-user
</Location>
```

See [Github mod_auth_openidc](https://github.com/OpenIDC/mod_auth_openidc) for more explain.

## Author

[Lacrif](https://github.com/lacrif)
