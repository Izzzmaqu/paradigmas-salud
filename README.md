# ParadigmasSalud

## Configuración de la IA (Gemini)

El backend usa el modelo **Gemini** de Google (vía la librería `google-genai`)
para humanizar y explicar las recomendaciones que genera el motor de reglas
de Prolog. Se usa el **tier gratuito de Google AI Studio**: no requiere
tarjeta de crédito ni pago para correr el proyecto.

Cada integrante debe generar su propia API key gratuita:

1. Entrar a https://aistudio.google.com/apikey y crear una key (gratis).
2. Copiar `.env.example` a `.env` en la raíz del proyecto.
3. Completar la variable en `.env`:

   ```
   GEMINI_API_KEY=tu_api_key_aqui
   ```

El archivo `.env` es local de cada persona y **no se sube a git** (ya está
en `.gitignore`).

Si `GEMINI_API_KEY` no está configurada, el endpoint de recomendaciones
sigue funcionando con la parte de Prolog, pero el campo de explicación
humanizada devuelve un mensaje indicando que falta la key, en vez de que
falle el servidor.

## Correr el backend

```
pip install -r requirements.txt
uvicorn app.main:app --reload
```

La documentación interactiva queda disponible en `/docs`.
