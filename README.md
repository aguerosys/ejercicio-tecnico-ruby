# Webhook API

Servicio backend en Ruby on Rails con un endpoint para recibir mensajes por webhook, validarlos y devolver una respuesta automatica.

## Endpoint

`POST /webhook`

Payload esperado:

```json
{
	"phone": "123456789",
	"message": "Hola, quiero información"
}
```

Respuestas:

- Si el mensaje contiene `informacion`, responde `Gracias por tu interes. En breve te contactaremos.`
- Si el mensaje contiene `precio`, responde `Nuestros precios comienzan desde 29€ al mes.`
- Para cualquier otro caso, responde `Gracias por escribirnos.`

Si falta `phone` o `message`, responde:

```json
{
	"error": "Invalid request"
}
```

## Ejecucion local

```bash
bin/setup
bin/rails server
```

## Ejecucion con Docker

Desde la carpeta `api_app`:

```bash
docker compose up --build
```

Esto levanta:

- La app Rails en `http://localhost:3000`
- PostgreSQL en `localhost:5432`

Prueba rapida del webhook:

```bash
curl -X POST http://localhost:3000/webhook \
	-H "Content-Type: application/json" \
	-d '{"phone":"123456789","message":"Hola, quiero informacion"}'
```

## Pruebas

```bash
bin/rails test test/integration/webhooks_test.rb
```

## Detalles de implementacion

- La logica de validacion y respuesta estan separadas en servicios.
- Cada mensaje recibido se registra en `log/webhook_messages.log` como una linea JSON.
- Tambien se emite una entrada de logging basica a traves del logger de Rails.
