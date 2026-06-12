# Backend API - Node.js + Express + MySQL

API REST para autenticación de usuarios con JWT y MySQL.

## 🚀 Inicio Rápido

### 1. Instalar dependencias
```bash
npm install
```

### 2. Configurar variables de entorno
Copia `.env.example` a `.env` y configura tus credenciales:
```bash
cp .env.example .env
```

Edita `.env`:
```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=tu_password
DB_NAME=app_db
PORT=3000
JWT_SECRET=tu_clave_secreta_muy_segura
```

### 3. Inicializar base de datos
```bash
node src/utils/initDB.js
```

Esto creará:
- Base de datos `app_db`
- Tabla `users`
- Usuario admin (username: `admin`, password: `admin`)

### 4. Iniciar servidor

**Desarrollo (con nodemon):**
```bash
npm run dev
```

**Producción:**
```bash
npm start
```

El servidor estará disponible en: `http://localhost:3000`

## 📡 Endpoints

### Autenticación

#### Login
```http
POST /api/auth/login
Content-Type: application/json

{
  "username": "admin",
  "password": "admin"
}
```

**Respuesta exitosa:**
```json
{
  "success": true,
  "message": "Login exitoso",
  "data": {
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "user": {
      "id": 1,
      "username": "admin",
      "email": "admin@macrilplas.com",
      "fullName": "Administrador",
      "role": "admin"
    }
  }
}
```

#### Verificar Token
```http
GET /api/auth/verify
Authorization: Bearer {token}
```

#### Logout
```http
POST /api/auth/logout
Authorization: Bearer {token}
```

## 🗄️ Estructura de la Base de Datos

### Tabla: users
```sql
- id (INT, AUTO_INCREMENT, PRIMARY KEY)
- username (VARCHAR(50), UNIQUE, NOT NULL)
- password (VARCHAR(255), NOT NULL)
- email (VARCHAR(100), UNIQUE)
- full_name (VARCHAR(100))
- role (ENUM: 'admin', 'user')
- created_at (TIMESTAMP)
- updated_at (TIMESTAMP)
- last_login (TIMESTAMP)
- is_active (BOOLEAN)
```

## 🔒 Seguridad

- Contraseñas hasheadas con bcrypt (10 rounds)
- Autenticación con JWT
- CORS configurado
- Validación de entrada
- Tokens con expiración (24h por defecto)

## 📦 Dependencias Principales

- **express**: Framework web
- **mysql2**: Cliente MySQL
- **bcryptjs**: Hash de contraseñas
- **jsonwebtoken**: Generación de JWT
- **cors**: Manejo de CORS
- **dotenv**: Variables de entorno

## 🛠️ Desarrollo

### Usuario por defecto
- Username: `admin`
- Password: `admin`
- Role: `admin`

⚠️ **Importante:** Cambia estas credenciales en producción.

## 📝 Notas

- El token JWT expira en 24 horas (configurable en `.env`)
- Los passwords se hashean automáticamente con bcrypt
- El servidor usa un pool de conexiones MySQL para mejor rendimiento
