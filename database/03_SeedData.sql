-- =============================================
-- Script: Datos de Prueba (Seed Data)
-- Descripción: Inserta datos de ejemplo en la tabla Posts
-- =============================================

USE QaFullstackDemo;
GO

-- Verificar si ya existen datos
IF NOT EXISTS (SELECT 1 FROM [dbo].[Posts])
BEGIN
    -- Insertar datos de ejemplo
    INSERT INTO [dbo].[Posts] ([Title], [Content], [Author], [CreatedAt])
    VALUES 
        ('Bienvenido al Blog', 
         'Este es el primer post del blog. Aquí puedes compartir tus pensamientos e ideas.', 
         'Admin', 
         GETDATE()),
        
        ('Introducción a .NET 8', 
         '.NET 8 es la última versión LTS de Microsoft. Incluye mejoras de rendimiento y nuevas características.', 
         'Tech Writer', 
         DATEADD(DAY, -2, GETDATE())),
        
        ('Desarrollo Full Stack', 
         'El desarrollo full stack combina frontend y backend para crear aplicaciones completas. Es una habilidad muy demandada en la industria.', 
         'Developer', 
         DATEADD(DAY, -5, GETDATE())),
        
        ('SQL Server Best Practices', 
         'Algunas mejores prácticas para trabajar con SQL Server incluyen: usar índices apropiados, normalizar correctamente y optimizar consultas.', 
         'DBA Expert', 
         DATEADD(DAY, -7, GETDATE())),
        
        ('API REST con .NET', 
         'Las APIs REST son fundamentales en el desarrollo moderno. .NET ofrece excelentes herramientas para crear APIs robustas y escalables.', 
         'Backend Developer', 
         DATEADD(DAY, -10, GETDATE()));
    
    PRINT 'Datos de ejemplo insertados exitosamente.';
END
ELSE
BEGIN
    PRINT 'La tabla Posts ya contiene datos. No se insertaron datos de ejemplo.';
END
GO

-- Mostrar los posts insertados
SELECT 
    [Id],
    [Title],
    [Author],
    [CreatedAt]
FROM [dbo].[Posts]
ORDER BY [CreatedAt] DESC;
GO
