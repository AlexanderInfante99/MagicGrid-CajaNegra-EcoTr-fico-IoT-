# Escenarios B2 – EcoTráfico-IoT

Los dos primeros escenarios son ejemplos completos. Los demás se dejan como guías para que el estudiante los complete y los ajuste con trazabilidad.

## UC-01 – Consultar condiciones integradas de una intersección

- **Actor principal:** Analista de movilidad/ambiente. Actor secundario: operador del centro de control.
- **Objetivo:** consultar información ambiental y vehicular integrada para una intersección y periodo.
- **Sujeto:** EcoTráfico-IoT.
- **Precondiciones:** plataforma disponible; registros existentes para la zona/periodo; actor autorizado conforme a política pendiente.
- **Disparador:** el analista necesita revisar condiciones de una intersección.
- **Flujo principal:**
  1. El actor selecciona intersección/zona y periodo.
  2. El SoI valida los parámetros.
  3. El SoI recupera registros disponibles de las variables observadas.
  4. El SoI organiza la información temporal y espacialmente.
  5. El SoI presenta valores, unidades, marcas temporales y disponibilidad.
  6. El actor revisa los resultados.
- **Alternativas:** si hay datos parciales, se presentan con indicación explícita de vacíos; si falta periodo, se solicita o aplica uno acordado.
- **Excepciones:** zona fuera del ámbito; ausencia de registros; fallo temporal de consulta.
- **Postcondición:** información disponible presentada sin alterar mediciones ni inventar datos.
- **Necesidad:** NEED-01.
- **Flujos:** FL-01 y FL-03 (ver catálogo).
- **MoE:** MOE-02, MOE-04 y MOE-05, según se concreten.
- **Criterios de aceptación:** consulta identifica zona y periodo; presenta variable/unidad/tiempo; diferencia dato ausente de dato medido.

## UC-02 – Gestionar alerta por superación de umbral ambiental

- **Actor principal:** Operador del centro de control.
- **Objetivo:** recibir y consultar alerta local cuando una medición válida supera un umbral ambiental definido.
- **Sujeto:** EcoTráfico-IoT.
- **Precondiciones:** plataforma operativa; mediciones recibidas; umbrales configurados. Umbrales dados: CO₂ > 1000 ppm, temperatura > 38 °C o ICA > 150.
- **Disparador:** medición válida supera uno de los umbrales.
- **Flujo principal:**
  1. El SoI recibe medición, unidad, tiempo y referencia espacial.
  2. Verifica la validez según reglas que deben precisarse.
  3. Compara con el umbral aplicable.
  4. Genera alerta local.
  5. Registra variable, valor, umbral, ubicación y tiempo.
  6. Comunica la alerta al operador.
  7. El operador consulta el detalle.
- **Alternativas:** si no supera umbral, no se genera esta alerta; si internet está caído, la alerta local no depende de internet y los datos pendientes se conservan.
- **Excepciones:** medición inválida; fallo del canal de comunicación al operador (mecanismo alternativo por definir).
- **Postcondición:** alerta local generada en menos de 500 ms y evento consultable.
- **Necesidad:** NEED-02.
- **Flujos:** FL-01 y FL-02.
- **MoE:** MOE-01.
- **Criterios de aceptación:** alerta asociada a medición válida, identifica variable/valor/unidad/ubicación/hora y cumple <500 ms.
- **Precaución:** esto no equivale a la condición crítica compuesta por congestión alta y mala calidad del aire; la definición de mala calidad del aire está pendiente.

## UC-03 – Consultar históricos y tendencias

- **ID y nombre:** UC-03 – Consultar históricos y tendencias.
- **Actor principal/secundarios:** Actor principal: Analista de movilidad/ambiente. Actores secundarios: Gerencia de Movilidad y Gestión Ambiental; Autoridades municipales y ambientales.
- **Objetivo:** recuperar series históricas integradas por zona y periodo para analizar tendencias temporales, identificar episodios recurrentes y comparar comportamiento ambiental y vehicular entre intersecciones.
- **Sujeto (SoI):** Plataforma IoT Evolutiva para Monitoreo Ambiental y Flujo Vehicular Urbano (EcoTráfico-IoT).
- **Precondiciones:** el SoI está disponible; existen registros históricos conservados para las zonas y fechas solicitadas; el actor posee permisos de consulta según niveles de acceso por definir.
- **Disparador:** el analista requiere evaluar evolución temporal o comparar condiciones ambientales y vehiculares entre zonas o periodos.
- **Flujo principal numerado:**
  1. El actor selecciona una o más zonas/intersecciones, las variables de interés, el rango temporal y el criterio de comparación o agrupación.
  2. El SoI valida la coherencia de los parámetros ingresados (existencia de zonas y rango de fechas válido).
  3. El SoI recupera los registros históricos válidos correspondientes al alcance solicitado.
  4. El SoI alinea temporal y espacialmente las series de variables ambientales y flujo vehicular.
  5. El SoI presenta las series históricas, indicadores comparativos y metadatos de completitud de datos.
  6. El actor inspecciona las tendencias y diferencias entre periodos o zonas.
- **Flujos alternativos:**
  - **A1 (Datos faltantes en ciertos intervalos):** el SoI muestra las series disponibles marcando explícitamente los periodos sin información o con datos inválidos, sin interpolar ni fabricar valores.
  - **A2 (Comparación multi-zona con distinta cobertura):** el SoI indica el porcentaje de registros válidos disponible en cada zona para evitar comparaciones sesgadas.
- **Excepciones:**
  - **E1 (Rango temporal inválido o sin registros históricos):** el SoI notifica que no existen datos almacenados para el intervalo seleccionado.
  - **E2 (Zona no incluida en el despliegue piloto):** el SoI informa que la ubicación solicitada no cuenta con cobertura.
  - **E3 (Fallo en la recuperación histórica):** el SoI comunica la indisponibilidad temporal sin mostrar resultados parciales como completos.
- **Postcondiciones:** las series históricas y comparativas quedan desplegadas con trazabilidad temporal/espacial y transparencia sobre vacíos; los datos almacenados permanecen inalterados.
- **Necesidades B1 relacionadas:** NEED-03, NEED-07, NEED-09 (y preparación de datos consistente con NEED-08).
- **Flujos B3 relacionados:** FL-01 y FL-03.
- **MoE B4 relacionadas:** MOE-04, MOE-05 y MOE-06.
- **Supuestos/asuntos por validar:** alcance territorial definitivo de intersecciones piloto; granularidad temporal de agregación histórica; formato y permisos de exportación para autoridades externas.
- **Criterios de aceptación:** permite filtrar y comparar al menos dos periodos o zonas; mantiene unidades y referencias temporales consistentes; identifica explícitamente intervalos sin cobertura.

## UC-04 – Consultar información pública

- **ID y nombre:** UC-04 – Consultar información pública.
- **Actor principal/secundarios:** Actor principal: Ciudadano/conductor. Actor secundario: ninguno (sujeto a política de difusión institucional).
- **Objetivo:** acceder a información comprensible, actualizada y pertinente sobre las condiciones ambientales y de congestión vial en corredores monitoreados para orientar decisiones cotidianas de desplazamiento o exposición.
- **Sujeto (SoI):** Plataforma IoT Evolutiva para Monitoreo Ambiental y Flujo Vehicular Urbano (EcoTráfico-IoT).
- **Precondiciones:** el SoI está operativo; existen mediciones recientes validadas; se encuentra vigente la política institucional de publicación de datos abiertos/ciudadanos.
- **Disparador:** el ciudadano o conductor consulta el estado ambiental y vehicular de un corredor vial o recibe una notificación pública aplicable.
- **Flujo principal numerado:**
  1. El actor solicita consultar el estado actual de una zona o corredor vial monitoreado.
  2. El SoI verifica los permisos y filtros definidos por la política de acceso público.
  3. El SoI recupera las mediciones válidas más recientes para la zona seleccionada.
  4. El SoI aplica el nivel de agregación e interpretación ciudadana autorizado (por ejemplo, indicadores comprensibles de calidad del aire y nivel de congestión).
  5. El SoI presenta la información pública junto con la hora de última actualización.
  6. El actor visualiza las condiciones del entorno vial.
- **Flujos alternativos:**
  - **A1 (Condición de alerta pública vigente):** si existe una superación de umbral habilitada para difusión ciudadana, el SoI destaca el aviso preventivo contextualizado por zona.
  - **A2 (Información desactualizada por interrupción de enlace):** si el punto de monitoreo no ha sincronizado lecturas recientes, el SoI indica la última hora válida conocida en lugar de presentarla como tiempo real.
- **Excepciones:**
  - **E1 (Datos restringidos o política de publicación no habilitada):** el SoI limita la vista únicamente a los indicadores autorizados y bloquea datos operativos internos.
  - **E2 (Zona sin cobertura o datos inválidos):** el SoI informa que no hay información pública disponible para ese tramo en ese momento.
- **Postcondiciones:** el ciudadano/conductor dispone de información comprensible y contextualizada conforme a las reglas de publicación vigentes, sin exponer datos operativos sensibles ni predicciones no comprometidas en primera fase.
- **Necesidades B1 relacionadas:** NEED-04.
- **Flujos B3 relacionados:** FL-01 (Entorno físico → SoI) y FL-05 (SoI → Ciudadano/conductor).
- **MoE B4 relacionadas:** MOE-02 y MOE-05.
- **Supuestos/asuntos por validar:** política de acceso y publicación de datos para ciudadanía (qué variables se muestran crudas o categorizadas); canales públicos autorizados; criterio de restricción por privacidad/seguridad operativa.
- **Criterios de aceptación:** muestra solo información autorizada como pública; incluye marca temporal de vigencia; diferencia claramente entre condición normal, alerta vigente e información no disponible.

## UC-05 – Gestionar continuidad y sincronización

- **ID y nombre:** UC-05 – Gestionar continuidad y sincronización.
- **Actor principal/secundarios:** Actor principal: Personal técnico de operación y mantenimiento. Actores secundarios: Infraestructura / proveedor de conectividad (sistema externo); Administrador del sistema.
- **Objetivo:** asegurar la conservación temporal de las mediciones durante interrupciones de conectividad externa, ejecutar la sincronización ordenada al restablecerse el enlace y verificar la continuidad operativa sin pérdida de información.
- **Sujeto (SoI):** Plataforma IoT Evolutiva para Monitoreo Ambiental y Flujo Vehicular Urbano (EcoTráfico-IoT).
- **Precondiciones:** el SoI se encuentra operando en campo con alimentación autónoma; el mecanismo de retención local de al menos 50 lecturas está habilitado; existe intercambio con la infraestructura externa de conectividad.
- **Disparador:** se detecta pérdida de conectividad a internet o se verifica el restablecimiento del enlace externo tras una interrupción.
- **Flujo principal numerado:**
  1. El SoI detecta la pérdida de disponibilidad de la infraestructura externa de conectividad.
  2. El SoI continúa adquiriendo las cinco variables cada 5 segundos y emitiendo alertas locales en menos de 500 ms sin depender de internet.
  3. El SoI conserva localmente las lecturas pendientes (al menos las últimas 50 lecturas) preservando su marca temporal e identificación espacial.
  4. El SoI registra el evento de interrupción y notifica la condición de estado operativo cuando corresponde.
  5. Al restablecerse la conectividad externa, el SoI inicia la transmisión ordenada de los registros conservados hacia la infraestructura de conectividad.
  6. El SoI recibe las confirmaciones de sincronización y actualiza el estado de continuidad.
  7. El personal técnico consulta el estado de sincronización y confirma la recuperación de la continuidad de datos.
- **Flujos alternativos:**
  - **A1 (Interrupción prolongada que supera el mínimo de 50 lecturas):** el SoI aplica la política definida de retención local (por validar en Caja Blanca) y registra el intervalo potencial de pérdida para trazabilidad.
  - **A2 (Inestabilidad intermitente del enlace):** el SoI reanuda la sincronización pendiente desde el último registro confirmado sin generar duplicados.
- **Excepciones:**
  - **E1 (Fallo persistente de sincronización pese a enlace activo):** el SoI mantiene los registros retenidos localmente y reporta anomalía de transferencia al personal técnico.
  - **E2 (Pérdida de energía o degradación de autonomía en campo):** el SoI registra la interrupción de operación para su diagnóstico por mantenimiento.
- **Postcondiciones:** las lecturas retenidas durante el corte quedan sincronizadas con su referencia temporal original y el personal técnico dispone de evidencia del estado de continuidad.
- **Necesidades B1 relacionadas:** NEED-05 y NEED-10 (y soporta integridad histórica de NEED-03 y NEED-08).
- **Flujos B3 relacionados:** FL-01 (Entorno físico → SoI), FL-06 (Infraestructura de conectividad ↔ SoI) y FL-07 (Personal técnico ↔ SoI).
- **MoE B4 relacionadas:** MOE-03 y MOE-04.
- **Supuestos/asuntos por validar:** definición exacta de la unidad de “50 lecturas” (por variable, por nodo o por registro multivariable completo); mecanismo y evidencia formal de sincronización tras recuperar conectividad; política de sobrescritura ante cortes extensos.
- **Criterios de aceptación:** ante corte de red, conserva al menos 50 lecturas sin detener la observación ni las alertas locales; al reconectar, sincroniza los registros pendientes manteniendo sus marcas temporales originales y reporta el estado al personal técnico.

## UC-06 – Revisar calidad y estado de la información

- **ID y nombre:** UC-06 – Revisar calidad y estado de la información.
- **Actor principal/secundarios:** Actor principal: Administrador del sistema. Actores secundarios: Personal técnico de operación y mantenimiento; Analista de movilidad/ambiente.
- **Objetivo:** supervisar el estado de validez, completitud y puntualidad de las mediciones registradas en el SoI para identificar registros incompletos, inválidos o atrasados y prevenir interpretaciones erróneas.
- **Sujeto (SoI):** Plataforma IoT Evolutiva para Monitoreo Ambiental y Flujo Vehicular Urbano (EcoTráfico-IoT).
- **Precondiciones:** el SoI recibe y almacena mediciones con metadatos de estado; existen reglas iniciales de validación de datos; el administrador está autenticado con privilegios de supervisión.
- **Disparador:** el administrador realiza una revisión periódica de integridad de información o el SoI detecta anomalías de calidad/puntualidad en los registros.
- **Flujo principal numerado:**
  1. El actor solicita el reporte de calidad y estado operativo de la información por zona y periodo.
  2. El SoI evalúa los registros recibidos frente a los criterios de validez, completitud y frecuencia esperada (5 segundos).
  3. El SoI clasifica los registros según su estado: válidos, inválidos, incompletos o atrasados por sincronización diferida.
  4. El SoI presenta indicadores de cobertura de datos válidos y el detalle de incidencias detectadas por punto de observación.
  5. El actor revisa las anomalías identificadas y registra observaciones o deriva acciones de mantenimiento.
- **Flujos alternativos:**
  - **A1 (Actualización de reglas o umbrales de validación):** el administrador autorizado ajusta parámetros de supervisión conforme a los procedimientos operativos definidos.
  - **A2 (Registros atrasados regularizados tras sincronización):** el SoI actualiza la clasificación de completitud del periodo una vez incorporados los datos diferidos válidos.
- **Excepciones:**
  - **E1 (Ausencia total de datos de un punto de monitoreo):** el SoI señala la falta de reporte en el periodo evaluado sin asumir valores por defecto.
  - **E2 (Reglas de validación aún no definidas para una variable):** el SoI etiqueta el registro como pendiente de validación según corresponda.
- **Postcondiciones:** el estado de calidad y disponibilidad de los datos queda auditado y visible para los actores autorizados, evitando el uso de mediciones inválidas en alertas o análisis.
- **Necesidades B1 relacionadas:** NEED-06 y NEED-05 (y soporta confiabilidad para NEED-01, NEED-03 y NEED-08).
- **Flujos B3 relacionados:** FL-01 (Entorno físico → SoI) y FL-07 (Personal técnico ↔ SoI).
- **MoE B4 relacionadas:** MOE-02 y MOE-04.
- **Supuestos/asuntos por validar:** reglas explícitas de validación de mediciones y tratamiento de datos inválidos (rangos físicos admisibles, detección de valores congelados o atípicos); roles exactos entre administrador y personal técnico.
- **Criterios de aceptación:** distingue explícitamente datos válidos, inválidos, incompletos y atrasados; calcula la proporción de registros válidos por zona y periodo; impide que datos inválidos disparen alertas confirmadas.

## Plantilla obligatoria para escenarios pendientes
- ID y nombre:
- Actor principal/secundarios:
- Objetivo:
- Sujeto (SoI):
- Precondiciones:
- Disparador:
- Flujo principal numerado:
- Flujos alternativos:
- Excepciones:
- Postcondiciones:
- Necesidades B1 relacionadas:
- Flujos B3 relacionados:
- MoE B4 relacionadas:
- Supuestos/asuntos por validar:
- Criterios de aceptación: