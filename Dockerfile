FROM mediawiki:latest

RUN apt-get update
RUN apt-get install -y --no-install-recommends libpq-dev vim \
    && docker-php-ext-install pgsql pdo_pgsql \
    && rm-rf /var/lib/apt/lists/*
