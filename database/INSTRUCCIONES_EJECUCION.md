# 📋 Instrucciones Paso a Paso para Ejecutar los Scripts SQL

## Paso 1: Abrir SQL Server Management Studio
1. Busca **"SQL Server Management Studio"** en el menú de inicio de Windows
2. Ábrelo (puede tardar unos segundos en cargar)

## Paso 2: Conectarte a SQL Server
1. En la ventana **"Connect to Server"** que aparece:
   - **Server name**: Escribe uno de estos:
     - `localhost`
     - `.` (solo un punto)
     - `(local)`
     - `(localdb)\MSSQLLocalDB` (si usas SQL Server LocalDB)
   - **Authentication**: Selecciona **"Windows Authentication"**
2. Haz clic en **"Connect"**

## Paso 3: Abrir el Primer Script
1. En SSMS, ve al menú: **File → Open → File...** (o presiona `Ctrl+O`)
2. Navega a la carpeta: `C:\Users\josef\Posts_CRUD\database\`
3. Selecciona el archivo: **`01_CreateDatabaseAndTable.sql`**
4. Haz clic en **"Open"**

## Paso 4: Ejecutar el Primer Script
1. Verifica que el script esté abierto en el editor
2. Presiona **`F5`** o haz clic en el botón **"Execute"** (o usa `Alt+X`)
3. Espera a que aparezca el mensaje: **"Command(s) completed successfully"** en la parte inferior
4. Deberías ver mensajes como:
   - "Base de datos QaFullstackDemo creada exitosamente."
   - "Tabla Posts creada exitosamente."

## Paso 5: Abrir y Ejecutar el Segundo Script
1. Abre el segundo script: **`02_CreateStoredProcedures.sql`**
   - File → Open → File... (o `Ctrl+O`)
   - Selecciona `02_CreateStoredProcedures.sql`
2. Ejecuta el script con **`F5`**
3. Deberías ver mensajes confirmando la creación de cada stored procedure:
   - "Stored Procedure sp_GetAllPosts creado exitosamente."
   - "Stored Procedure sp_GetPostById creado exitosamente."
   - etc.

## Paso 6: (Opcional) Ejecutar el Script de Datos de Prueba
1. Abre el tercer script: **`03_SeedData.sql`**
2. Ejecuta con **`F5`**
3. Esto insertará 5 posts de ejemplo en la tabla

## Paso 7: Verificar que Todo se Creó Correctamente
1. En el panel izquierdo (**Object Explorer**):
   - Expande **"Databases"**
   - Deberías ver **`QaFullstackDemo`**
2. Expande **`QaFullstackDemo`**:
   - Expande **"Tables"** → deberías ver **`dbo.Posts`**
   - Expande **"Programmability"** → **"Stored Procedures"** → deberías ver los 5 stored procedures:
     - `sp_GetAllPosts`
     - `sp_GetPostById`
     - `sp_CreatePost`
     - `sp_UpdatePost`
     - `sp_DeletePost`

## Paso 8: Probar que Todo Funciona
1. Abre una nueva consulta: **New Query** (o `Ctrl+N`)
2. Escribe y ejecuta:
```sql
USE QaFullstackDemo;
GO
EXEC sp_GetAllPosts;
```
3. Deberías ver los posts (si ejecutaste el script de seed data) o una tabla vacía

## ✅ Verificación Final
Si todo está correcto, deberías tener:
- ✅ Base de datos `QaFullstackDemo` creada
- ✅ Tabla `Posts` creada con sus columnas
- ✅ 5 stored procedures creados
- ✅ (Opcional) 5 posts de ejemplo insertados

## 🆘 Solución de Problemas

### Error: "Cannot connect to server"
- Verifica que SQL Server esté ejecutándose
- Prueba diferentes nombres de servidor (`localhost`, `.`, `(localdb)\MSSQLLocalDB`)

### Error: "Database already exists"
- No es un error crítico, significa que la base de datos ya existe
- Puedes continuar con el siguiente script

### Error: "Invalid object name 'dbo.Posts'"
- Asegúrate de ejecutar `USE QaFullstackDemo;` antes de las consultas
- Verifica que el script 01 se ejecutó correctamente

### No veo los stored procedures
- Asegúrate de ejecutar el script 02 completamente
- Refresca el Object Explorer (clic derecho → Refresh)
