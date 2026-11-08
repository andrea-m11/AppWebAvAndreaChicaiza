# PoliMusic V3 – Arquitectura N-Tier

Aplicación web de música desarrollada en **ASP.NET Web Forms (.NET Framework 4.8)** con arquitectura **N-Tier (por capas)**.

## Estructura

| Proyecto | Capa | Función | Dependencias |
|---|---|---|---|
| `EntityLayer.PoliMusicV3` | Entidades | Clases del dominio (`User`, `Song`) y utilidades (`Hash`, `Constants`) | Ninguna |
| `DAL.PoliMusicV3` | Acceso a datos | Consultas y operaciones CRUD en SQL Server | `EntityLayer` |
| `BLL.PoliMusicV3` | Lógica de negocio | Validaciones y reglas; llama a la DAL | `EntityLayer`, `DAL` |
| `WebAppPoliMusicV3` | Presentación | Páginas web (Login, SignUp, Logout, Canciones) | `EntityLayer`, `BLL` |

> La capa web **no** accede directamente a la DAL; solo usa BLL y Entidades.

## Arquitectura

La aplicación se divide en capas independientes, cada una con una sola responsabilidad. Cada capa solo se comunica con la que tiene debajo, lo que facilita el mantenimiento, la reutilización del código y los cambios futuros (por ejemplo, cambiar la base de datos sin tocar las páginas web). Las entidades son compartidas por todas las capas para transportar los datos.

## Flujo de funcionamiento

```
Usuario → Página .aspx (Presentación) → BLL (Negocio) → DAL (Datos) → SQL Server
                                                                         ↓
Usuario ← Página .aspx (Presentación) ← BLL (Negocio) ← DAL (Datos) ← Resultado
```

## Funcionalidades

- Inicio y cierre de sesión (Forms Authentication)
- Registro de nuevos usuarios con contraseña cifrada (hash)
- Listado de canciones desde la base de datos con reproducción de audio

## Requisitos

- Visual Studio 2026 Community
- SQL Server (local o en Docker) con la base de datos `BDD_PoliMusic`
- Git

## Ejecución

1. Clonar el repositorio.
2. Abrir `SlnAppPoliMusic.slnx` en Visual Studio.
3. Ajustar la cadena de conexión `BDD_PoliMusicConnectionString` en el `Web.config`.
4. Establecer `WebAppPoliMusicV3` como proyecto de inicio y ejecutar.