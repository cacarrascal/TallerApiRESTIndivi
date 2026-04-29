# Taller AA1 - Gestión de Usuarios

API REST + Frontend React para gestión de usuarios.

## Tecnologias

- **Backend**: Node.js + Express
- **Frontend**: React + Vite

## Estructura

```
taller/
└── backend/          # API REST (puerto 3001)
└── frontend/        # App React (puerto 5173)
```

## Como ejecutar

### Backend

```bash
cd backend
npm start
```

### Frontend

```bash
cd frontend
npm run dev
```

## Endpoints API

| Metodo | Ruta | Descripcion |
|--------|------|--------------|
| GET | /api/usuarios | Listar todos los usuarios |
| GET | /api/usuarios/:id | Obtener un usuario por ID |
| POST | /api/usuarios | Crear nuevo usuario |
| PUT | /api/usuarios/:id | Actualizar usuario |
| DELETE | /api/usuarios/:id | Eliminar usuario |

## Puertos

- Backend: http://localhost:3001
- Frontend: http://localhost:5173

## Probar API con Postman

### 1. Listar todos los usuarios

- **Metodo**: GET
- **URL**: http://localhost:3001/api/usuarios
- **Response esperada**:
```json
{
  "success": true,
  "total": 2,
  "data": [
    { "id": 1, "nombre": "Ana García", "email": "ana@correo.com", "edad": 25 },
    { "id": 2, "nombre": "Carlos López", "email": "carlos@correo.com", "edad": 30 }
  ]
}
```

### 2. Obtener un usuario por ID

- **Metodo**: GET
- **URL**: http://localhost:3001/api/usuarios/1

### 3. Crear nuevo usuario

- **Metodo**: POST
- **URL**: http://localhost:3001/api/usuarios
- **Body (JSON)**:
```json
{
  "nombre": "Juan Pérez",
  "email": "juan@correo.com",
  "edad": 28
}
```

### 4. Actualizar un usuario

- **Metodo**: PUT
- **URL**: http://localhost:3001/api/usuarios/1
- **Body (JSON)**:
```json
{
  "nombre": "Ana María García",
  "email": "anamaria@correo.com",
  "edad": 26
}
```

### 5. Eliminar un usuario

- **Metodo**: DELETE
- **URL**: http://localhost:3001/api/usuarios/1

### 6. Probar validaciones (errores esperados)

**Email vacio:**
- Body: `{"nombre": "Juan", "email": "", "edad": 25}`
- Response: 400 - "Los campos nombre, email y edad son obligatorios"

**Email invalido:**
- Body: `{"nombre": "Juan", "email": "invalid", "edad": 25}`
- Response: 400 - "El email no tiene un formato válido"

**Edad fuera de rango:**
- Body: `{"nombre": "Juan", "email": "juan@test.com", "edad": 150}`
- Response: 400 - "La edad debe ser un número entre 1 y 120"

**Email duplicado:**
- Body: `{"nombre": "Ana", "email": "ana@correo.com", "edad": 25}`
- Response: 409 - "Ya existe un usuario con ese email"