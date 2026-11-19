# CLAUDE.md - Guía de Desarrollo iOS
## 🔧 Configuracion basica
> Nunca hagas cambios sobre los archivos sin antes pedir autorizacion

## 🏛️ Arquitectura y Estructura
El proyecto sigue **Clean Architecture** y principios SOLID

## 💾 Persistencia (SwiftData)
- Los modelos de SwiftData deben vivir en la capa de Data/Models.
- Nunca expongas modelos de SwiftData directamente en la capa de UI; transfórmalos a estructuras de dominio o structs inmutables.
- Las consultas y modificaciones concurrentes deben manejarse a través de un `@ModelActor` dedicado para evitar bloqueos del hilo principal.
## 🧹 Estándares de Código y Estilo
1. **Cero Force Unwrapping (`!`):** Está prohibido usar `!` en el código de producción. Utiliza `guard let`, `if let`, o manejo seguro de errores (`throws` / `Result`).
2. **Inyección de Dependencias:** Utiliza inicializadores explícitos (`init`) recibiendo protocolos en lugar de instanciar dependencias directamente dentro de las clases o vistas.
3. **Inmutabilidad:** Prefiere `let` sobre `var` siempre que sea posible.
5. **Manejo de Errores:** Define enums de error personalizados que adopten `Error` y maneja los fallos de manera explícita en la UI o los ViewModels.
