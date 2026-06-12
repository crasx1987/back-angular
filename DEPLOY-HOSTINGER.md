# 🚀 Desplegar Backend en Hostinger

Guía paso a paso para desplegar el backend Node.js en Hostinger.

## 📋 Prerrequisitos

Antes de empezar, necesitas:
- ✅ Cuenta de Hostinger con soporte Node.js
- ✅ Base de datos MySQL creada
- ✅ Repositorio GitHub con el código del backend

---

## 🗄️ Paso 1: Configurar MySQL

### 1.1 Crear base de datos en Hostinger

1. Ve a tu panel de Hostinger
2. Busca **"Bases de datos MySQL"**
3. Si ya tienes una, anota estos datos:
   ```
   Host: srv1169.hstgr.io (o 193.203.166.24)
   Usuario: u573706850_XXXX
   Password: (tu contraseña MySQL)
   Base de datos: u573706850_app_db
   Puerto: 3306
   ```

### 1.2 Crear la base de datos específica para la app

Si tu base de datos existente es solo para WordPress, crea una nueva:
- Nombre sugerido: `u573706850_app_db`
- O usa la existente: `u573706850_parrillawin`

---

## 🔧 Paso 2: Preparar el código

### 2.1 Subir el backend a GitHub

**Opción A: En el mismo repositorio (recomendado para proyectos pequeños)**
```bash
cd tu-proyecto
git add app-back/
git commit -m "Add backend code"
git push origin main
```

**Opción B: Repositorio separado (recomendado para proyectos grandes)**
```bash
cd app-back
git init
git add .
git commit -m "Initial backend commit"
git branch -M main
git remote add origin https://github.com/tu-usuario/backend-repo.git
git push -u origin main
```

---

## 🚀 Paso 3: Crear aplicación Node.js en Hostinger

### 3.1 Acceder al panel

1. Ve a tu panel de Hostinger
2. Busca **"Node.js"** o **"Aplicaciones"**
3. Clic en **"Crear nueva aplicación"**

### 3.2 Configurar aplicación

Completa el formulario:

| Campo | Valor |
|-------|-------|
| **Preajuste del marco** | Ninguno (o Custom) |
| **Versión de Node.js** | 20.x o 22.x |
| **Directorio raíz de la aplicación** | `/domains/tu-dominio.com/public_html/api` |
| **Comando de instalación** | `npm install` |
| **Comando de inicio** | `npm start` |
| **Puerto de la aplicación** | (Se asigna automáticamente) |

### 3.3 Conectar con GitHub

1. Selecciona **"GitHub"** como fuente
2. Autoriza Hostinger a acceder a tu GitHub
3. Selecciona el repositorio
4. Rama: `main`
5. **Directorio del código** (si está en subcarpeta):
   - Si el backend está en `/app-back`: escribe `app-back`
   - Si está en la raíz: deja vacío

---

## 🔐 Paso 4: Configurar Variables de Entorno

### 4.1 En el panel de Hostinger

Busca **"Variables de entorno"** en la configuración de tu aplicación Node.js y agrega:

```env
DB_HOST=srv1169.hstgr.io
DB_USER=u573706850_XXXX
DB_PASSWORD=tu_password_mysql
DB_NAME=u573706850_app_db
DB_PORT=3306

PORT=3000
NODE_ENV=production

JWT_SECRET=clave_super_segura_random_aqui_2024_xyz
JWT_EXPIRES_IN=24h
```

⚠️ **IMPORTANTE:** 
- Cambia `u573706850_XXXX` por tu usuario MySQL real
- Usa una contraseña fuerte para `JWT_SECRET` (generada aleatoriamente)
- **NUNCA** compartas estas credenciales públicamente

### 4.2 Generar JWT_SECRET seguro

Puedes usar este comando en tu terminal local para generar una clave segura:

```bash
node -e "console.log(require('crypto').randomBytes(64).toString('hex'))"
```

---

## 🗄️ Paso 5: Inicializar la Base de Datos

### Opción A: Desde tu máquina local (recomendado)

1. **Actualiza `.env` local con credenciales de producción:**
   ```env
   DB_HOST=srv1169.hstgr.io
   DB_USER=u573706850_XXXX
   DB_PASSWORD=tu_password
   DB_NAME=u573706850_app_db
   ```

2. **Ejecuta el script de inicialización:**
   ```bash
   cd app-back
   node src/utils/initDB.js
   ```

3. **Restaura las credenciales locales después:**
   ```env
   DB_HOST=localhost
   DB_USER=root
   # ...
   ```

### Opción B: Desde SSH de Hostinger

1. Conecta por SSH a tu servidor
2. Navega a la carpeta de tu aplicación:
   ```bash
   cd domains/tu-dominio.com/public_html/api
   ```
3. Ejecuta:
   ```bash
   node src/utils/initDB.js
   ```

### Opción C: Crear manualmente con phpMyAdmin

1. Accede a phpMyAdmin en Hostinger
2. Selecciona tu base de datos
3. Ejecuta este SQL:

```sql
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

-- Insertar usuario admin (password: admin)
INSERT INTO users (username, password, email, full_name, role, is_active) 
VALUES (
  'admin', 
  '$2a$10$YourHashedPasswordHere', 
  'admin@macrilplas.com',
  'Administrador',
  'admin',
  TRUE
);
```

**Nota:** Para el hash de password, genera uno local con:
```bash
node -e "console.log(require('bcryptjs').hashSync('admin', 10))"
```

---

## 🌐 Paso 6: Configurar CORS y URL del Frontend

Actualiza `src/server.js` para incluir tu dominio de producción en CORS:

```javascript
app.use(cors({
  origin: [
    'http://localhost:4200',
    'https://dimgrey-toad-762616.hostingersite.com',
    'https://tu-dominio-real.com'
  ],
  credentials: true
}));
```

---

## 🔗 Paso 7: Conectar Frontend con Backend

### 7.1 Anotar URL del backend

Después de desplegar, Hostinger te dará una URL del backend, algo como:
- `https://dimgrey-toad-762616.hostingersite.com/api`
- O un subdominio personalizado

### 7.2 Actualizar Frontend

Edita `app-front/src/environments/environment.prod.ts`:

```typescript
export const environment = {
  production: true,
  apiUrl: 'https://tu-dominio.hostingersite.com/api/api'
  // Nota: puede ser /api/api dependiendo de cómo configuraste la ruta
};
```

### 7.3 Recompilar y redesplegar frontend

```bash
cd app-front
ng build --configuration production
# Sube los archivos actualizados a Hostinger
```

---

## ✅ Paso 8: Verificar el Despliegue

### 8.1 Verificar backend

Abre en el navegador:
```
https://tu-backend-url.hostingersite.com
```

Deberías ver:
```json
{
  "success": true,
  "message": "API funcionando correctamente",
  "version": "1.0.0"
}
```

### 8.2 Probar login endpoint

```bash
curl -X POST https://tu-backend-url.hostingersite.com/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"admin"}'
```

### 8.3 Probar desde el frontend

1. Ve a tu aplicación frontend
2. Intenta hacer login con `admin / admin`
3. Si funciona, ¡ya está todo conectado! 🎉

---

## 🐛 Troubleshooting

### Error: Cannot connect to database

**Solución:**
- Verifica que el host MySQL sea `srv1169.hstgr.io`
- Asegúrate de que el usuario tenga permisos para acceso remoto
- En Hostinger, verifica que la base de datos esté en la misma cuenta

### Error: CORS

**Solución:**
- Agrega la URL exacta de tu frontend a la lista de CORS
- Incluye tanto `http://` como `https://`
- No uses `*` en producción

### Error: 502 Bad Gateway

**Solución:**
- Verifica los logs de la aplicación en Hostinger
- Asegúrate de que el comando `npm start` funcione
- Verifica que `package.json` tenga el script correcto

### Error: Variables de entorno no se cargan

**Solución:**
- En producción, Hostinger maneja las variables de entorno internamente
- **NO** uses el archivo `.env` en producción
- Configura todas las variables en el panel de Hostinger

---

## 📊 Monitoreo

### Ver logs en tiempo real

En el panel de Hostinger:
1. Ve a tu aplicación Node.js
2. Busca **"Logs"** o **"Terminal"**
3. Puedes ver errores y mensajes del servidor

---

## 🔒 Seguridad en Producción

✅ **Checklist de seguridad:**
- [ ] JWT_SECRET es diferente al del ejemplo
- [ ] Las credenciales de MySQL son únicas y seguras
- [ ] El archivo `.env` NO está en el repositorio
- [ ] CORS está configurado solo para tu dominio
- [ ] Cambiar contraseña del usuario admin después del primer login

---

## 📝 Resumen de URLs

Después del despliegue, tendrás:

| Servicio | URL |
|----------|-----|
| **Frontend** | https://dimgrey-toad-762616.hostingersite.com |
| **Backend API** | https://tu-backend.hostingersite.com/api |
| **MySQL** | srv1169.hstgr.io:3306 |

---

¿Necesitas ayuda? Revisa los logs en el panel de Hostinger o contacta al soporte técnico.

**¡Happy Deploying! 🚀**
