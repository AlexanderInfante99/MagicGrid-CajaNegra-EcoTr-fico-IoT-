# EcoTráfico-IoT: caso y alcance

## Descripción narrativa del problema
En las principales arterias viales de Lima Metropolitana, el crecimiento del parque automotor ha incrementado la presión sobre la movilidad urbana. Durante las horas de mayor circulación se forman congestiones en intersecciones y corredores viales. Los vehículos detenidos o desplazándose lentamente contribuyen a las emisiones y, en determinadas condiciones, coinciden con episodios de deterioro de la calidad del aire y aumento de la temperatura local. Peatones, conductores, vecinos y personas que realizan actividades cerca de las vías quedan expuestos a estas condiciones.

La Gerencia de Movilidad y Gestión Ambiental necesita comprender mejor la relación entre el comportamiento del tránsito y las condiciones ambientales. Sin embargo, la información disponible se encuentra fragmentada: las mediciones ambientales existentes no necesariamente se encuentran asociadas temporal y espacialmente con el flujo vehicular de cada intersección. Los reportes pueden proceder de distintas fuentes, tener diferentes frecuencias o presentar periodos sin información. Esta situación dificulta reconocer focos críticos, comparar zonas y comunicar oportunamente las condiciones que requieren atención.

Por ello, la Gerencia solicita a un equipo de Ingeniería de Sistemas una Plataforma IoT Evolutiva para Monitoreo Ambiental y Flujo Vehicular Urbano. La plataforma deberá ofrecer información integrada de las variables observadas, identificar condiciones que superen determinados umbrales, emitir alertas y conservar datos históricos. La solución debe ser distribuida, autónoma y de bajo costo, y debe prepararse para incorporar en una etapa posterior capacidades de analítica predictiva.

## Variables de primera fase
1. Temperatura ambiente (°C).
2. Humedad relativa (%).
3. Calidad del aire (ICA y/o material particulado).
4. Concentración de CO₂ (ppm).
5. Flujo vehicular (vehículos/minuto).

Frecuencia de actualización: cada 5 segundos. Alertas locales: CO₂ > 1000 ppm, temperatura > 38 °C o ICA > 150; emisión local en menos de 500 ms. Flujo > 25 vehículos/minuto se considera congestión alta.

## Ficha del Sistema de Interés
- Nombre: Plataforma IoT Evolutiva para Monitoreo Ambiental y Flujo Vehicular Urbano (EcoTráfico-IoT).
- **Propósito:** integrar y presentar información ambiental y vehicular contextualizada, identificar condiciones que requieren atención, emitir alertas y conservar información histórica para apoyar la supervisión y gestión urbana.
- Frontera: el SoI es la plataforma completa considerada como una unidad. Entorno, actores, infraestructura de conectividad y futuro servicio analítico se representan como externos cuando corresponda.
- Primera fase: observación de cinco variables, integración temporal/espacial, alertas por umbrales definidos, consulta de información e históricos, conservación temporal ante pérdida de internet.
- Fase futura: predicción de picos de contaminación con 30 minutos de anticipación y recomendaciones preventivas. No forma parte de la funcionalidad comprometida de primera fase.
- Exclusiones actuales: diseño interno de sensores, ESP32, gateway, broker MQTT, base de datos, backend, interfaz concreta y entrenamiento de IA.

## Asuntos por validar
- Delimitación geográfica y selección de intersecciones piloto.
- Definición operacional de “mala calidad del aire” para condición crítica conjunta.
- Unidad exacta de “50 lecturas” conservadas: por variable, nodo o registro multivariable.
- Política de acceso y publicación de datos para ciudadanía.
- Reglas de validación de mediciones y tratamiento de datos inválidos.
- Mecanismo y evidencia de sincronización tras recuperar conectividad.
- Metas de MoE sin valor explícito en el caso.

## Beneficiarios principales
- Gerencia de Movilidad y Gestión Ambiental: obtiene información integrada y contextualizada para identificar focos críticos, comparar zonas y sustentar decisiones de gestión urbana.
- Operadores del centro de control y analistas: reciben alertas oportunas ante condiciones críticas y acceden a registros históricos consistentes para supervisión y análisis de tendencias.
- Ciudadanos, conductores, peatones y vecinos: acceden a información comprensible sobre las condiciones ambientales y de tránsito en corredores viales (sujeto a política de publicación) y se benefician indirectamente de una gestión preventiva de la exposición ambiental.
- Personal técnico de operación y mantenimiento: dispone de visibilidad sobre el estado operativo y la continuidad/sincronización de la plataforma en campo.

## Restricciones y condiciones operacionales conocidas (Caja Negra)
- Frecuencia de actualización: las cinco variables observadas deben actualizarse cada 5 segundos.
- Desempeño de alertas locales: detección y emisión local en menos de 500 ms ante CO₂ > 1000 ppm, temperatura > 38 °C o ICA > 150.
- Umbral de congestión vehicular: flujo superior a 25 vehículos/minuto se clasifica como congestión alta.
- Restricción energética y de despliegue: operación en entorno exterior mediante energía solar y baterías, con un consumo máximo de 1.5 W y enfoque distribuido, autónomo y de bajo costo.
- Continuidad ante pérdida de conectividad: conservación local de al menos las últimas 50 lecturas durante cortes de internet y sincronización posterior al restablecer el enlace.

## Supuestos iniciales
- Disponibilidad de fuente energética en campo: las intersecciones seleccionadas cuentan con exposición solar suficiente para sostener la operación autónoma dentro del límite de 1.5 W.
- Referencia temporal y espacial válida: cada registro recibido por el SoI incluye identificación de punto de observación y marca temporal consistente para permitir la integración.
- Disponibilidad de infraestructura externa de conectividad: existe cobertura de red externa intermitente o continua en los corredores piloto para sincronizar los datos conservados localmente.
- Gestión de configuración de umbrales: los umbrales operativos de alerta son administrados por personal autorizado sin requerir rediseño del sistema.


