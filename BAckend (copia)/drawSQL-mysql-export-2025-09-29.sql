CREATE TABLE `clientes`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `nombre` VARCHAR(255) NOT NULL,
    `email` VARCHAR(255) NOT NULL,
    `direccion` VARCHAR(255) NOT NULL,
    `telefono` VARCHAR(15) NOT NULL
);
CREATE TABLE `libros`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `titulo` VARCHAR(35) NOT NULL,
    `id_editorial_fk` BIGINT NOT NULL,
    `categoria` ENUM(
        'Romantico',
        'Accion',
        'Ciencia ficcion',
        'Cientifico'
    ) NOT NULL,
    `fechaPublicacion` DATE NOT NULL,
    `ISBN` BIGINT NOT NULL,
    `precio` DECIMAL(8, 2) NOT NULL,
    `stock` INT NOT NULL,
    `id_libroAutores_fk` BIGINT NOT NULL
);
ALTER TABLE
    `libros` ADD UNIQUE `libros_isbn_unique`(`ISBN`);
CREATE TABLE `autores`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `nombre` VARCHAR(35) NOT NULL,
    `fechaNacimiento` DATE NOT NULL,
    `nacionalidad` VARCHAR(35) NOT NULL
);
CREATE TABLE `libroAutores`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `id_libros_fk` BIGINT NOT NULL,
    `id_autores_fk` BIGINT NOT NULL
);
CREATE TABLE `pedidos`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `estado` ENUM(
        'pendiente',
        'procesado',
        'completado'
    ) NOT NULL DEFAULT 'pendiente',
    `fecha` DATETIME NOT NULL,
    `id_detalle_pedido` BIGINT NOT NULL
);
CREATE TABLE `detallePedido`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `cantidad` INT NOT NULL,
    `fecha` DATETIME NOT NULL,
    `id_libros_fk` BIGINT NOT NULL,
    `id_clientes_fk` BIGINT NOT NULL
);
CREATE TABLE `transacciones`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `metodoPago` ENUM(
        'tarjeta de creditro',
        'tarjeta de debito',
        'PayPal',
        'Nequi'
    ) NOT NULL,
    `valorTotal` DECIMAL(8, 2) NOT NULL,
    `fecha` DATETIME NOT NULL,
    `id_pedidos_fk` BIGINT NOT NULL
);
CREATE TABLE `editorial`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `nombre` BIGINT NOT NULL
);
ALTER TABLE
    `detallePedido` ADD CONSTRAINT `detallepedido_id_clientes_fk_foreign` FOREIGN KEY(`id_clientes_fk`) REFERENCES `clientes`(`id`);
ALTER TABLE
    `transacciones` ADD CONSTRAINT `transacciones_id_pedidos_fk_foreign` FOREIGN KEY(`id_pedidos_fk`) REFERENCES `pedidos`(`id`);
ALTER TABLE
    `libroAutores` ADD CONSTRAINT `libroautores_id_libros_fk_foreign` FOREIGN KEY(`id_libros_fk`) REFERENCES `libros`(`id`);
ALTER TABLE
    `libroAutores` ADD CONSTRAINT `libroautores_id_autores_fk_foreign` FOREIGN KEY(`id_autores_fk`) REFERENCES `autores`(`id`);
ALTER TABLE
    `detallePedido` ADD CONSTRAINT `detallepedido_id_libros_fk_foreign` FOREIGN KEY(`id_libros_fk`) REFERENCES `libros`(`id`);
ALTER TABLE
    `pedidos` ADD CONSTRAINT `pedidos_id_detalle_pedido_foreign` FOREIGN KEY(`id_detalle_pedido`) REFERENCES `detallePedido`(`id`);
ALTER TABLE
    `libros` ADD CONSTRAINT `libros_id_editorial_fk_foreign` FOREIGN KEY(`id_editorial_fk`) REFERENCES `editorial`(`id`);