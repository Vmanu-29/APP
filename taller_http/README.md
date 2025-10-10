# taller_http

## APi usada

**TheMealDB** - Endpoint principal usado:
- Lista por categoría: `https://www.themealdb.com/api/json/v1/1/filter.php?c=Seafood`
  Ejemplo respuesta (simplificada):
  {
      "meals": [
        {
          "strMeal": "Baked salmon with fennel & tomatoes",
          "strMealThumb": "https://www.themealdb.com/images/media/meals/1548772327.jpg",
          "idMeal": "52959"
        },
        ...
      ]
    }

    
    - Detalle por id: `https://www.themealdb.com/api/json/v1/1/lookup.php?i=52959`
    
    ## Arquitectura
    Carpetas:
    - `models/` modelos y parseo JSON
    - `services/` lógica HTTP y manejo de errores
    - `views/` pantallas (List, Detail)
    - `config/` rutas con `go_router`
    
    ## Rutas (go_router)
    - `name: 'list'` -> `/` (Listado)
    - `name: 'detail'` -> `/detail/:id` (Detalle)
      - Parámetros enviados: `id` en params y `extra` con `{ name, thumbnail }` (opcional)
    
    ## Cómo correr
    1. `flutter pub get`
    2. `flutter run`
    
    ## Flujo Git (resumen)
    - Crear rama desde `dev`: `git checkout dev && git pull origin dev && git checkout -b feature/taller_http`
    - Hacer commits, push `git push -u origin feature/taller_http`
    - Abrir PR `feature/taller_http -> dev`
    - Tras review: merge a `dev` y luego `dev -> main` según política.
    
    ## Evidencias (PDF)
    Incluir:
    - URL del repo en la primera página
    - Capturas: Listado cargado, Detalle con parámetros recibidos, captura consola con logs y errores simulados
    - Breve explicación de decisiones técnicas