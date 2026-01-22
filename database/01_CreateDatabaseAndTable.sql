-- =============================================
-- Script: Crear Base de Datos y Tabla Posts
-- Descripción: Crea la base de datos QaFullstackDemo y la tabla Posts
-- =============================================

-- 1) Crear DB si no existe
IF DB_ID('QaFullstackDemo') IS NULL
BEGIN
    CREATE DATABASE QaFullstackDemo;
    PRINT 'Base de datos QaFullstackDemo creada exitosamente.';
END
ELSE
BEGIN
    PRINT 'La base de datos QaFullstackDemo ya existe.';
END
GO

USE QaFullstackDemo;
GO

-- 2) Crear tabla Posts si no existe
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Posts]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Posts] (
        [Id] INT IDENTITY(1,1) PRIMARY KEY,
        [Title] NVARCHAR(200) NOT NULL,
        [Content] NVARCHAR(MAX) NOT NULL,
        [Author] NVARCHAR(100) NULL,
        [CreatedAt] DATETIME2 NOT NULL DEFAULT GETDATE(),
        [UpdatedAt] DATETIME2 NULL
    );
    
    PRINT 'Tabla Posts creada exitosamente.';
END
ELSE
BEGIN
    PRINT 'La tabla Posts ya existe.';
END
GO

-- 3) Crear índice para mejorar búsquedas por título
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_Posts_Title' AND object_id = OBJECT_ID('dbo.Posts'))
BEGIN
    CREATE INDEX IX_Posts_Title ON [dbo].[Posts]([Title]);
    PRINT 'Índice IX_Posts_Title creado exitosamente.';
END
GO

-- 4) Crear índice para ordenar por fecha de creación
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_Posts_CreatedAt' AND object_id = OBJECT_ID('dbo.Posts'))
BEGIN
    CREATE INDEX IX_Posts_CreatedAt ON [dbo].[Posts]([CreatedAt] DESC);
    PRINT 'Índice IX_Posts_CreatedAt creado exitosamente.';
END
GO

PRINT 'Script ejecutado correctamente.';
GO
