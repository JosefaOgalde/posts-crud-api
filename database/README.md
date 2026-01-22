# Scripts de Base de Datos

Este directorio contiene los scripts SQL para configurar la base de datos del proyecto Posts_CRUD.

## Estructura

- **01_CreateDatabaseAndTable.sql**: Crea la base de datos `QaFullstackDemo` y la tabla `Posts`
- **02_CreateStoredProcedures.sql**: Crea los stored procedures para operaciones CRUD
- **03_SeedData.sql**: Inserta datos de ejemplo para pruebas

## Instrucciones de Ejecución

### Opción 1: Ejecutar todos los scripts en orden

1. Abre **SQL Server Management Studio (SSMS)**
2. Conéctate a tu instancia local de SQL Server (usualmente `localhost` o `(localdb)\MSSQLLocalDB`)
3. Abre y ejecuta cada script en orden:
   - Primero: `01_CreateDatabaseAndTable.sql`
   - Segundo: `02_CreateStoredProcedures.sql`
   - Tercero: `03_SeedData.sql` (opcional, solo si quieres datos de prueba)

### Opción 2: Ejecutar desde la línea de comandos

```powershell
# Ejecutar todos los scripts en orden
sqlcmd -S localhost -i "01_CreateDatabaseAndTable.sql"
sqlcmd -S localhost -i "02_CreateStoredProcedures.sql"
sqlcmd -S localhost -i "03_SeedData.sql"
```

## Estructura de la Tabla Posts

| Campo      | Tipo           | Descripción                    |
|------------|----------------|--------------------------------|
| Id         | INT            | Clave primaria, auto-incremental|
| Title      | NVARCHAR(200)  | Título del post (requerido)    |
| Content    | NVARCHAR(MAX)  | Contenido del post (requerido) |
| Author     | NVARCHAR(100)  | Autor del post (opcional)      |
| CreatedAt  | DATETIME2      | Fecha de creación              |
| UpdatedAt  | DATETIME2      | Fecha de última actualización  |

## Stored Procedures Disponibles

### sp_GetAllPosts
Obtiene todos los posts ordenados por fecha de creación (más recientes primero).

**Parámetros**: Ninguno

**Ejemplo de uso**:
```sql
EXEC sp_GetAllPosts;
```

### sp_GetPostById
Obtiene un post específico por su ID.

**Parámetros**:
- `@Id INT` - ID del post a obtener

**Ejemplo de uso**:
```sql
EXEC sp_GetPostById @Id = 1;
```

### sp_CreatePost
Crea un nuevo post.

**Parámetros**:
- `@Title NVARCHAR(200)` - Título del post (requerido)
- `@Content NVARCHAR(MAX)` - Contenido del post (requerido)
- `@Author NVARCHAR(100)` - Autor del post (opcional)
- `@NewId INT OUTPUT` - ID del post creado (parámetro de salida)

**Ejemplo de uso**:
```sql
DECLARE @NewId INT;
EXEC sp_CreatePost 
    @Title = 'Mi Nuevo Post',
    @Content = 'Contenido del post...',
    @Author = 'Juan Pérez',
    @NewId = @NewId OUTPUT;
SELECT @NewId AS NewPostId;
```

### sp_UpdatePost
Actualiza un post existente.

**Parámetros**:
- `@Id INT` - ID del post a actualizar
- `@Title NVARCHAR(200)` - Nuevo título
- `@Content NVARCHAR(MAX)` - Nuevo contenido
- `@Author NVARCHAR(100)` - Nuevo autor (opcional)

**Ejemplo de uso**:
```sql
EXEC sp_UpdatePost 
    @Id = 1,
    @Title = 'Título Actualizado',
    @Content = 'Contenido actualizado...',
    @Author = 'Autor Actualizado';
```

### sp_DeletePost
Elimina un post por su ID.

**Parámetros**:
- `@Id INT` - ID del post a eliminar

**Ejemplo de uso**:
```sql
EXEC sp_DeletePost @Id = 1;
```

## Notas

- Todos los stored procedures incluyen validaciones y manejo de errores
- Los índices creados mejoran el rendimiento de las consultas
- El campo `CreatedAt` se establece automáticamente al crear un post
- El campo `UpdatedAt` se actualiza automáticamente al modificar un post
