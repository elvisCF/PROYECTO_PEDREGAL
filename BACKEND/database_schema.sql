-- SQL schema basado en el diagrama de clases proporcionado
-- Usar con Laravel 12 para el esquema de base de datos

DROP TABLE IF EXISTS `prediccion_ia`;
DROP TABLE IF EXISTS `diagnostico_sanitario`;
DROP TABLE IF EXISTS `reproduccion`;
DROP TABLE IF EXISTS `tratamiento`;
DROP TABLE IF EXISTS `compra`;
DROP TABLE IF EXISTS `parto`;
DROP TABLE IF EXISTS `sincronizacion`;
DROP TABLE IF EXISTS `session`;
DROP TABLE IF EXISTS `medicamento`;
DROP TABLE IF EXISTS `reproductor`;
DROP TABLE IF EXISTS `animal`;
DROP TABLE IF EXISTS `usuario`;

CREATE TABLE `usuario` (
  `id_usuario` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(120) NOT NULL,
  `apellido` VARCHAR(120) NOT NULL,
  `email` VARCHAR(180) NOT NULL UNIQUE,
  `username` VARCHAR(120) NOT NULL UNIQUE,
  `password` VARCHAR(255) NOT NULL,
  `rol` VARCHAR(80) NOT NULL,
  `fecha_creacion` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `animal` (
  `id_animal` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_usuario_registro` BIGINT UNSIGNED NOT NULL,
  `numero_rp` VARCHAR(80) NOT NULL,
  `nombre` VARCHAR(120) NOT NULL,
  `tipo` VARCHAR(100) NOT NULL,
  `raza` VARCHAR(120) NOT NULL,
  `sexo` VARCHAR(60) NOT NULL,
  `fecha_nacimiento` DATE NULL,
  `condicion_corporal` VARCHAR(120) NULL,
  `estado_actual` VARCHAR(120) NOT NULL,
  `fecha_registro` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_animal`),
  INDEX `idx_animal_usuario_registro` (`id_usuario_registro`),
  CONSTRAINT `fk_animal_usuario_registro` FOREIGN KEY (`id_usuario_registro`) REFERENCES `usuario`(`id_usuario`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `reproductor` (
  `id_reproductor` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(120) NOT NULL,
  `raza` VARCHAR(120) NOT NULL,
  `numero_rp` VARCHAR(80) NOT NULL,
  `estado` VARCHAR(120) NOT NULL,
  `fecha_registro` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_reproductor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `medicamento` (
  `id_medicamento` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(180) NOT NULL,
  `tipo` VARCHAR(120) NOT NULL,
  `unidad` VARCHAR(80) NOT NULL,
  `stock_actual` INT NOT NULL DEFAULT 0,
  `stock_minimo` INT NOT NULL DEFAULT 0,
  `precio_unitario` DECIMAL(12,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`id_medicamento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `session` (
  `id_sesion` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_usuario` BIGINT UNSIGNED NOT NULL,
  `token` VARCHAR(255) NOT NULL UNIQUE,
  `fecha_inicio` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fecha_fin` DATETIME NULL,
  `ip_acceso` VARCHAR(80) NULL,
  PRIMARY KEY (`id_sesion`),
  INDEX `idx_session_usuario` (`id_usuario`),
  CONSTRAINT `fk_session_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario`(`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `sincronizacion` (
  `id_sincronizacion` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_animal` BIGINT UNSIGNED NOT NULL,
  `id_usuario` BIGINT UNSIGNED NOT NULL,
  `fecha_inicio` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `protocolo` VARCHAR(180) NOT NULL,
  `fase_actual` VARCHAR(120) NOT NULL,
  `resultado` VARCHAR(180) NULL,
  `observacion` TEXT NULL,
  PRIMARY KEY (`id_sincronizacion`),
  INDEX `idx_sincronizacion_animal` (`id_animal`),
  INDEX `idx_sincronizacion_usuario` (`id_usuario`),
  CONSTRAINT `fk_sincronizacion_animal` FOREIGN KEY (`id_animal`) REFERENCES `animal`(`id_animal`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_sincronizacion_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario`(`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `parto` (
  `id_parto` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_animal` BIGINT UNSIGNED NOT NULL,
  `id_usuario` BIGINT UNSIGNED NOT NULL,
  `fecha_parto` DATETIME NOT NULL,
  `tipo_cria` VARCHAR(120) NOT NULL,
  `estado_cria` VARCHAR(120) NOT NULL,
  `peso_cria` DECIMAL(10,2) NULL,
  `observacion` TEXT NULL,
  PRIMARY KEY (`id_parto`),
  INDEX `idx_parto_animal` (`id_animal`),
  INDEX `idx_parto_usuario` (`id_usuario`),
  CONSTRAINT `fk_parto_animal` FOREIGN KEY (`id_animal`) REFERENCES `animal`(`id_animal`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_parto_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario`(`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `diagnostico_sanitario` (
  `id_diagnostico` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_animal` BIGINT UNSIGNED NOT NULL,
  `id_usuario` BIGINT UNSIGNED NOT NULL,
  `fecha` DATETIME NOT NULL,
  `tipo_diagnostico` VARCHAR(180) NOT NULL,
  `resultado` VARCHAR(180) NOT NULL,
  `observacion` TEXT NULL,
  `pronostico` TEXT NULL,
  PRIMARY KEY (`id_diagnostico`),
  INDEX `idx_diagnostico_animal` (`id_animal`),
  INDEX `idx_diagnostico_usuario` (`id_usuario`),
  CONSTRAINT `fk_diagnostico_animal` FOREIGN KEY (`id_animal`) REFERENCES `animal`(`id_animal`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_diagnostico_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario`(`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `reproduccion` (
  `id_reproduccion` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_animal` BIGINT UNSIGNED NOT NULL,
  `id_reproductor` BIGINT UNSIGNED NOT NULL,
  `id_usuario` BIGINT UNSIGNED NOT NULL,
  `fecha_servicio` DATETIME NOT NULL,
  `tipo_servicio` VARCHAR(120) NOT NULL,
  `resultado` VARCHAR(180) NULL,
  `meses_gestacion` INT NULL,
  `fecha_probable_parto` DATE NULL,
  `observacion` TEXT NULL,
  PRIMARY KEY (`id_reproduccion`),
  INDEX `idx_reproduccion_animal` (`id_animal`),
  INDEX `idx_reproduccion_reproductor` (`id_reproductor`),
  INDEX `idx_reproduccion_usuario` (`id_usuario`),
  CONSTRAINT `fk_reproduccion_animal` FOREIGN KEY (`id_animal`) REFERENCES `animal`(`id_animal`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_reproduccion_reproductor` FOREIGN KEY (`id_reproductor`) REFERENCES `reproductor`(`id_reproductor`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_reproduccion_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario`(`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `tratamiento` (
  `id_tratamiento` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_animal` BIGINT UNSIGNED NOT NULL,
  `id_medicamento` BIGINT UNSIGNED NOT NULL,
  `id_usuario` BIGINT UNSIGNED NOT NULL,
  `fecha` DATETIME NOT NULL,
  `dosis` VARCHAR(120) NOT NULL,
  `via_administracion` VARCHAR(120) NOT NULL,
  `observacion` TEXT NULL,
  PRIMARY KEY (`id_tratamiento`),
  INDEX `idx_tratamiento_animal` (`id_animal`),
  INDEX `idx_tratamiento_medicamento` (`id_medicamento`),
  INDEX `idx_tratamiento_usuario` (`id_usuario`),
  CONSTRAINT `fk_tratamiento_animal` FOREIGN KEY (`id_animal`) REFERENCES `animal`(`id_animal`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_tratamiento_medicamento` FOREIGN KEY (`id_medicamento`) REFERENCES `medicamento`(`id_medicamento`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_tratamiento_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario`(`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `compra` (
  `id_compra` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_medicamento` BIGINT UNSIGNED NOT NULL,
  `id_usuario` BIGINT UNSIGNED NOT NULL,
  `fecha` DATETIME NOT NULL,
  `cantidad` INT NOT NULL,
  `precio_total` DECIMAL(12,2) NOT NULL,
  `proveedor` VARCHAR(180) NOT NULL,
  PRIMARY KEY (`id_compra`),
  INDEX `idx_compra_medicamento` (`id_medicamento`),
  INDEX `idx_compra_usuario` (`id_usuario`),
  CONSTRAINT `fk_compra_medicamento` FOREIGN KEY (`id_medicamento`) REFERENCES `medicamento`(`id_medicamento`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_compra_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario`(`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `prediccion_ia` (
  `id_prediccion` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_animal` BIGINT UNSIGNED NOT NULL,
  `tipo_prediccion` VARCHAR(180) NOT NULL,
  `fecha_generacion` DATETIME NOT NULL,
  `resultado_predicho` TEXT NULL,
  `probabilidad` DECIMAL(5,4) NULL,
  `modelo_usado` VARCHAR(180) NULL,
  `datos_extra` JSON NULL,
  PRIMARY KEY (`id_prediccion`),
  INDEX `idx_prediccion_animal` (`id_animal`),
  CONSTRAINT `fk_prediccion_animal` FOREIGN KEY (`id_animal`) REFERENCES `animal`(`id_animal`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
