-- CitaFácil - borrador inicial de base de datos
-- MySQL 8+. Esquema preliminar para el anteproyecto; sin datos personales reales.
CREATE DATABASE IF NOT EXISTS citafacil CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE citafacil;

CREATE TABLE usuarios (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(120) NOT NULL,
  email VARCHAR(190) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  fecha_registro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE negocios (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(160) NOT NULL,
  descripcion TEXT,
  email_contacto VARCHAR(190),
  fecha_alta DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE usuarios_negocios (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  usuario_id BIGINT NOT NULL,
  negocio_id BIGINT NOT NULL,
  rol ENUM('ADMIN_NEGOCIO','EMPLEADO') NOT NULL DEFAULT 'EMPLEADO',
  UNIQUE KEY uq_usuario_negocio (usuario_id, negocio_id),
  CONSTRAINT fk_un_usuario FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
  CONSTRAINT fk_un_negocio FOREIGN KEY (negocio_id) REFERENCES negocios(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE servicios (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  negocio_id BIGINT NOT NULL,
  nombre VARCHAR(160) NOT NULL,
  descripcion TEXT,
  duracion_minutos INT NOT NULL,
  precio DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  activo BOOLEAN NOT NULL DEFAULT TRUE,
  CONSTRAINT chk_servicio_duracion CHECK (duracion_minutos > 0),
  CONSTRAINT chk_servicio_precio CHECK (precio >= 0),
  CONSTRAINT fk_servicio_negocio FOREIGN KEY (negocio_id) REFERENCES negocios(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE horarios (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  negocio_id BIGINT NOT NULL,
  fecha DATE NOT NULL,
  hora_inicio TIME NOT NULL,
  hora_fin TIME NOT NULL,
  CONSTRAINT chk_horario_rango CHECK (hora_fin > hora_inicio),
  CONSTRAINT fk_horario_negocio FOREIGN KEY (negocio_id) REFERENCES negocios(id) ON DELETE CASCADE,
  INDEX idx_horario_fecha (negocio_id, fecha)
) ENGINE=InnoDB;

CREATE TABLE citas (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  usuario_id BIGINT NOT NULL,
  servicio_id BIGINT NOT NULL,
  horario_id BIGINT NOT NULL,
  estado ENUM('PENDIENTE','CONFIRMADA','CANCELADA','COMPLETADA') NOT NULL DEFAULT 'PENDIENTE',
  fecha_creacion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_cita_usuario FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
  CONSTRAINT fk_cita_servicio FOREIGN KEY (servicio_id) REFERENCES servicios(id),
  CONSTRAINT fk_cita_horario FOREIGN KEY (horario_id) REFERENCES horarios(id),
  INDEX idx_cita_horario_estado (horario_id, estado)
) ENGINE=InnoDB;

-- Pendiente antes de una versión funcional: modelar intervalos concretos de reserva,
-- validar solapamientos, concurrencia y horarios recurrentes/excepciones.
