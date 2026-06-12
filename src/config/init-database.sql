-- Crear base de datos
CREATE DATABASE IF NOT EXISTS app_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE app_db;

-- Tabla de usuarios
CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  email VARCHAR(100) UNIQUE,
  full_name VARCHAR(100),
  role ENUM('admin', 'user') DEFAULT 'user',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  last_login TIMESTAMP NULL,
  is_active BOOLEAN DEFAULT TRUE,
  INDEX idx_username (username),
  INDEX idx_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insertar usuario admin por defecto
-- Password: admin (hasheado con bcrypt)
INSERT INTO users (username, password, email, full_name, role, is_active) 
VALUES (
  'admin', 
  '$2a$10$8ZqN5wYJE.xKJ8KqX5wKkOQ5f5YX5wK5wKJ8KqX5wKkOQ5f5YX5wO', 
  'admin@macrilplas.com',
  'Administrador',
  'admin',
  TRUE
) ON DUPLICATE KEY UPDATE username=username;

-- Nota: El hash de arriba es solo un ejemplo, se creará correctamente al ejecutar el script de inicialización
