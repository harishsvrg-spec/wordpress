
FROM wordpress:latest

# Install SQLite and PHP PDO SQLite support
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    libsqlite3-dev \
    sqlite3 \
    curl \
    unzip \
    ca-certificates && \
    docker-php-ext-install pdo_sqlite && \
    rm -rf /var/lib/apt/lists/*

# Download the official WordPress SQLite integration plugin
RUN mkdir -p /usr/src/wordpress/wp-content/plugins && \
    curl -fsSL \
    https://downloads.wordpress.org/plugin/sqlite-database-integration.latest-stable.zip \
    -o /tmp/sqlite.zip && \
    unzip -q /tmp/sqlite.zip \
    -d /usr/src/wordpress/wp-content/plugins && \
    rm /tmp/sqlite.zip

# Install the SQLite database drop-in
RUN curl -fsSL \
    https://raw.githubusercontent.com/WordPress/sqlite-database-integration/trunk/packages/plugin-sqlite-database-integration/db.copy \
    -o /usr/src/wordpress/wp-content/db.php && \
    sed -i \
    "s#'{SQLITE_IMPLEMENTATION_FOLDER_PATH}'#__DIR__.'/plugins/sqlite-database-integration'#g; s#{SQLITE_PLUGIN}#sqlite-database-integration/load.php#g" \
    /usr/src/wordpress/wp-content/db.php

# Set permissions
RUN usermod -s /bin/bash www-data && \
    chown -R www-data:www-data /var/www /usr/src/wordpress/wp-content

USER www-data
