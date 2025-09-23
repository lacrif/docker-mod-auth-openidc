FROM alpine:3.22

# Install dependencies
RUN apk update
RUN apk add gzip gcc g++ make
RUN apk add apache2-dev pcre-dev libzip-dev curl-dev jansson-dev cjose-dev

# Download and Extract mod_auth_openidc
RUN wget -qO- https://github.com/OpenIDC/mod_auth_openidc/releases/download/v2.4.18/mod_auth_openidc-$MOD_VERSION.tar.gz | gunzip | tar xvf - -C /tmp

# Build and install mod_auth_openidc
WORKDIR /tmp/mod_auth_openidc-2.4.18
RUN ./configure
RUN make
RUN make install
