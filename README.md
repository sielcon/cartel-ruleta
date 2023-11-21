# Documentación Técnica de la Aplicación de Ruleta MQTT

## 1. Preinstalación

### Configuración del Archivo .env

Antes de utilizar la aplicación de Ruleta MQTT, es necesario configurar un archivo `.env` que contenga los siguientes parámetros:

- **ID**: Este parámetro es el nombre del producto y se utiliza para identificar los terminales de este producto en el broker MQTT.

- **HEALTH_TIMEOUT**: Este valor define el tiempo que la aplicación esperará antes de publicar su estado en la red MQTT. Debe especificarse en segundos.

- **HOST**: La dirección del broker MQTT al que la aplicación se conectará.

- **PORT**: El puerto en el que el broker MQTT está escuchando.

Asegúrese de que estos parámetros se configuren correctamente antes de ejecutar la aplicación.

## 2. Uso de la Red MQTT

La aplicación de Ruleta MQTT interactúa con el broker MQTT para publicar su estado y recibir información de configuración y estado de la mesa. A continuación, se detallan los aspectos clave de su funcionamiento:

### Publicación de Estado

La aplicación publicará su estado en el siguiente tópico del broker MQTT:

```
sts/c/$ID/$DEVICE_ID/alive
```

Donde `$ID` es el nombre del producto configurado en el archivo `.env` y `$DEVICE_ID` es el identificador único de la aplicación que se muestra en la consola al ejecutarla.

### Suscripción a Tópicos

La aplicación se suscribirá a los siguientes tópicos del broker MQTT para recibir información de configuración y estado de la mesa:

#### Tópico de Configuración

```
sts/s/$ID/config
```

Este tópico contiene los siguientes parámetros de configuración de la pantalla/mesa:

- **roulette_type**: Un entero que puede tener uno de los siguientes valores: 0 (Americano con 00), 1 (Francés con 00), o 2 (Francés con 0). Este valor identifica el tipo de ruleta que se utilizará.

- **skin**: Un entero que puede estar en el rango [0, 3] para identificar el skin que se utilizará.

- **openTime**: Un diccionario con informacion sobre la apertura de la mesa, en caso de estar cerrada.

#### Tópico de Estado

```
sts/s/$ID/status
```

Este tópico contiene información sobre el estado actual de la mesa, incluyendo los siguientes parámetros:

- **table_state**: Un string que representa el estado actual de la mesa. Puede ser uno de los siguientes valores: "1", "2", "3" o "4", correspondientes a las pantallas disponibles.

- **last_numbers**: Un array de enteros que contiene los últimos 30 números en orden descendente en los que ha salido la ruleta.

- **statistics**: Un array de enteros que indica cuántas veces ha salido cada número desde la apertura de la mesa.

- **betConfig**: Un diccionario con la configuracion de las apuestas de la mesa.

La aplicación utilizará esta información para actualizar su estado y presentar la información correspondiente en la pantalla.

Es importante asegurarse de que la configuración del archivo `.env` sea correcta y de que la aplicación esté suscrita a los tópicos adecuados para un funcionamiento óptimo.

## 3. Argumentos de Línea de Comandos

La aplicación de Ruleta MQTT admite la utilización de argumentos de línea de comandos para configuraciones de prueba y depuración. Estos argumentos no deben utilizarse en producción, ya que están destinados principalmente para pruebas. Los siguientes argumentos de línea de comandos están disponibles:

- `--skin number`: Permite elegir el skin por defecto con el que se iniciará la aplicación. El argumento `number` debe ser un entero en el rango [0, 3] que corresponde al índice del skin deseado.

- `--use_spacebar`: Habilita la opción de ciclar entre los estados de la aplicación con el skin seleccionado al presionar la tecla SPACE.

- `--loop_time number`: Establece el tiempo, en segundos, para ciclar entre los estados de la aplicación con el skin seleccionado. El argumento `number` debe ser un valor numérico que indique el tiempo de ciclo en segundos.

- `--use_windowed`: Inicia la aplicacion en modo ventana, en vez de pantalla completa.

Ejemplo de uso de argumentos de línea de comandos:

```
python app.py --skin 2 --use_spacebar --loop_time 5
```

Esto iniciará la aplicación con el tercer skin (índice 2), habilitará la opción de ciclar con la tecla SPACE y tambien configurará un tiempo de ciclo de 5 segundos. Recuerde que estos argumentos son para pruebas y depuración y no deben utilizarse en un entorno de producción.
