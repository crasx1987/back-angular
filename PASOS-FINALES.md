# 🚀 PASOS FINALES - Desplegar Backend en Hostinger

## 📋 Credenciales de tu Base de Datos MySQL

```
Host: srv1169.hstgr.io
Usuario: u573706850_admin
Password: Adm|i2**3
Base de datos: u573706850_angular
Puerto: 3306
```

---

## ✅ PASO 1: Inicializar la Base de Datos

### Desde tu máquina local (recomendado):

1. **Actualiza el archivo `.env` local temporalmente:**

```bash
# Edita app-back/.env
DB_HOST=srv1169.hstgr.io
DB_USER=u573706850_admin
DB_PASSWORD=Adm|i2**3
DB_NAME=u573706850_angular
DB_PORT=3306
```

2. **Ejecuta el script de inicialización:**

```bash
cd app-back
node src/utils/initDB.js
```

Deberías ver:
```
📦 Inicializando base de datos...
✅ Base de datos creada/verificada
✅ Tabla users creada/verificada
✅ Usuario admin creado (username: admin, password: admin)
🎉 Base de datos inicializada correctamente
```

3. **Restaura `.env` a valores locales:**

```bash
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=
DB_NAME=app_db
```

---

## 🚀 PASO 2: Subir el Código a GitHub

Si aún no has subido el backend:

```bash
cd app-back
git add .
git commit -m "Backend ready for production"
git push origin main
```

⚠️ **IMPORTANTE:** El archivo `.env` NO debe estar en GitHub (ya está en .gitignore)

---

## 🔧 PASO 3: Crear Aplicación Node.js en Hostinger

1. **Ve al panel de Hostinger**
2. Busca **"Node.js"** o **"Aplicaciones"**
3. Clic en **"Crear aplicación Node.js"**

### Configuración:

| Campo | Valor |
|-------|-------|
| **Preajuste del marco** | Ninguno / Custom |
| **Versión de Node.js** | 20.x (recomendado) |
| **Directorio raíz** | `/domains/dimgrey-toad-762616.hostingersite.com/public_html/api` |
| **Fuente** | GitHub |
| **Repositorio** | Tu repositorio (ej: `login-angular`) |
| **Rama** | `main` |
| **Directorio del código** | `app-back` (si está en subcarpeta) |
| **Comando instalación** | `npm install` |
| **Comando inicio** | `npm start` |
| **Archivo entrada** | `src/server.js` |

---

## 🔐 PASO 4: Configurar Variables de Entorno en Hostinger

En el panel de tu aplicación Node.js, busca **"Variables de entorno"** y agrega:

```env
DB_HOST=srv1169.hstgr.io
DB_USER=u573706850_admin
DB_PASSWORD=Adm|i2**3
DB_NAME=u573706850_angular
DB_PORT=3306

PORT=3000
NODE_ENV=production

JWT_SECRET=a8f5f167f44f4964e6c998dee827110c284a9a5c3e5e6b2f5e7d8c9a1b2c3d4e5f6a7b8c9d0e1f2a3b4c5d6e7f8a9b0c1d2e3f4a5b6c7d8e9f0a1b2c3d4
JWT_EXPIRES_IN=24h

FRONTEND_URL=https://dimgrey-toad-762616.hostingersite.com
```

⚠️ **IMPORTANTE:** Copia y pega EXACTAMENTE como está arriba.

---

## 🌐 PASO 5: Obtener URL del Backend

Después de crear la aplicación, Hostinger te dará una URL como:
- `https://dimgrey-toad-762616.hostingersite.com/api`
- O puedes configurar un subdominio personalizado

**Anota esta URL**, la necesitarás para el frontend.

---

## 🔗 PASO 6: Actualizar Frontend con URL del Backend

### 6.1 Editar environment.prod.ts

Edita: `app-front/src/environments/environment.prod.ts`

```typescript
export const environment = {
  production: true,
  apiUrl: 'TU_URL_DEL_BACKEND_AQUI/api'
  // Ejemplo: 'https://dimgrey-toad-762616.hostingersite.com/api/api'
  // O: 'https://api.tu-dominio.com/api'
};
```

⚠️ **Importante:** La URL exacta depende de cómo configuraste la aplicación Node.js en Hostinger.

### 6.2 Hacer commit y push

```bash
cd app-front
git add src/environments/environment.prod.ts
git commit -m "Update backend URL for production"
git push origin main
```

Hostinger reimplementará automáticamente el frontend con la nueva configuración.

---

## ✅ PASO 7: Verificar que Todo Funcione

### 7.1 Probar el Backend

Abre en el navegador:
```
https://TU_BACKEND_URL
```

Deberías ver:
```json
{
  "success": true,
  "message": "API funcionando correctamente",
  "version": "1.0.0"
}
```

### 7.2 Probar el Login Endpoint

Desde tu terminal:
```bash
curl -X POST https://TU_BACKEND_URL/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"admin"}'
```

Deberías recibir un token JWT.

### 7.3 Probar desde el Frontend

1. Ve a: `https://dimgrey-toad-762616.hostingersite.com`
2. Ingresa:
   - Usuario: `admin`
   - Contraseña: `admin`
3. Deberías ver el Dashboard

---

## 🐛 Troubleshooting

### Error: Cannot connect to database

**Causa:** Credenciales incorrectas o base de datos no accesible.

**Solución:**
- Verifica que las variables de entorno estén correctas
- Asegúrate de que el usuario MySQL tenga permisos remotos
- Revisa los logs de la aplicación Node.js en Hostinger

### Error: CORS

**Causa:** El frontend no está en la lista de orígenes permitidos.

**Solución:**
- Verifica que `FRONTEND_URL` en las variables de entorno sea correcta
- Asegúrate de que `src/server.js` tenga la URL del frontend en CORS

### Error: 502 Bad Gateway

**Causa:** La aplicación Node.js no está corriendo correctamente.

**Solución:**
- Revisa los logs en el panel de Hostinger
- Verifica que `npm start` funcione localmente
- Asegúrate de que el `PORT` sea 3000

### El login no funciona desde el frontend

**Causa:** URL del backend incorrecta en el frontend.

**Solución:**
- Abre las DevTools del navegador (F12)
- Ve a la pestaña Network
- Intenta hacer login
- Verifica la URL a la que está llamando
- Actualiza `environment.prod.ts` con la URL correcta

---

## 📊 URLs Finales

Después de completar todos los pasos:

| Servicio | URL |
|----------|-----|
| **Frontend** | https://dimgrey-toad-762616.hostingersite.com |
| **Backend** | (La que te dé Hostinger después de crear la app) |
| **MySQL** | srv1169.hstgr.io:3306 |

---

## 🔒 Seguridad Post-Despliegue

Después de que todo funcione:

1. **Cambiar contraseña del usuario admin:**
   - Crea un endpoint para cambiar password
   - O actualiza directamente en la base de datos con un hash nuevo

2. **Crear nuevos usuarios:**
   - Usa el endpoint de registro (si lo creas)
   - O inserta directamente en la base de datos

3. **Monitorear logs:**
   - Revisa regularmente los logs en Hostinger
   - Detecta intentos de acceso no autorizados

---

## 📞 ¿Necesitas Ayuda?

- Revisa los logs de la aplicación en Hostinger
- Verifica la consola del navegador (F12) para errores del frontend
- Contacta al soporte de Hostinger si hay problemas con Node.js o MySQL

---

**¡Éxito con el despliegue! 🚀**
