<div align="center">

# Plataforma Integral de Monitoreo y Observabilidad

### SRE · FinOps · Contabilidad y Finanzas

**Evaluación Final Transversal — ADY1103 | Duoc UC**  
**Valentina Paz Astudillo Martínez · Sector 5 · Diciembre 2026**

<p align="center">
  <img src="https://img.shields.io/badge/AWS-232F3E?style=for-the-badge" alt="AWS" />
  <img src="https://img.shields.io/badge/Terraform-844FBA?style=for-the-badge" alt="Terraform" />
  <img src="https://img.shields.io/badge/Docker-2496ED?style=for-the-badge" alt="Docker" />
  <img src="https://img.shields.io/badge/Python-3776AB?style=for-the-badge" alt="Python" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Prometheus-E6522C?style=for-the-badge" alt="Prometheus" />
  <img src="https://img.shields.io/badge/Grafana-F46800?style=for-the-badge" alt="Grafana" />
  <img src="https://img.shields.io/badge/Amazon_CloudWatch-FF9900?style=for-the-badge" alt="CloudWatch" />
  <img src="https://img.shields.io/badge/Ubuntu-E95420?style=for-the-badge" alt="Ubuntu" />
</p>

| Paneles Grafana | Dashboards | Recursos etiquetados | Prueba SEV-1 |
|:---:|:---:|:---:|:---:|
| **25** | **4** | **7** | **Ejecutada** |

[Arquitectura](#arquitectura) · [Dashboards](#dashboards) · [Demostración](#demostracion) · [FinOps](#finops) · [Reproducción](#reproduccion)

</div>

---

## Declaración de uso de inteligencia artificial

Durante el desarrollo de este proyecto se utilizó **ChatGPT (OpenAI)** como herramienta de apoyo técnico y documental, principalmente para orientar la resolución de problemas, comprender conceptos relacionados con observabilidad y monitoreo, analizar métricas, revisar configuraciones y mejorar la organización de la documentación.

Su utilización permitió complementar el proceso de aprendizaje y apoyar la toma de decisiones técnicas durante la implementación de la solución. Entre las principales actividades en las que se utilizó como apoyo se encuentran:

- **Infraestructura como código:** orientación sobre la estructura y validación de configuraciones Terraform.
- **Monitoreo y observabilidad:** consultas sobre Prometheus, Grafana, CloudWatch y la interpretación de métricas.
- **Automatización y alertamiento:** apoyo en la comprensión de configuraciones AWS CLI, CloudWatch Alarms y notificaciones mediante Amazon SNS.
- **FinOps:** orientación para organizar la identificación, clasificación y etiquetado de recursos en AWS.
- **Documentación técnica:** apoyo en la elaboración del README, organización de evidencias y presentación de los resultados del proyecto.

Las consultas realizadas fueron utilizadas como referencia para comprender procedimientos, evaluar alternativas y resolver dificultades técnicas. Las configuraciones, ejecución de comandos, despliegue de infraestructura, pruebas de funcionamiento, simulación de incidentes y recopilación de evidencias fueron realizadas por la estudiante en el entorno de AWS Academy.

**La implementación, validación y resultados presentados corresponden al trabajo práctico desarrollado por la estudiante**, quien mantuvo la responsabilidad sobre las decisiones técnicas y la comprobación del funcionamiento de la solución.

## 01 · Descripción del proyecto

Solución de observabilidad para el módulo de auditoría de facturas de una empresa ficticia de software contable. Integra monitoreo de infraestructura, rendimiento de aplicación, operaciones de negocio, registros transaccionales, alertamiento y análisis financiero en una plataforma basada en AWS y herramientas open source.

El propósito es transformar la telemetría técnica en información útil para detectar incidentes críticos, orientar la recuperación del servicio y apoyar decisiones gerenciales durante períodos sensibles, como el cierre de mes fiscal.

## 02 · Incidente y objetivos

El [Post-Mortem del docente](Documentos%20PostMortem.pdf) describe el colapso del servicio de validación y cuadratura de facturas durante un cierre fiscal. La ausencia de monitoreo preventivo dificultó detectar la saturación de CPU, los timeouts y los documentos parcialmente procesados, afectando la conciliación bancaria, los pagos a proveedores y el cumplimiento tributario.

| Impacto del incidente original | Valor |
|---|---:|
| Tiempo de indisponibilidad | 95 minutos |
| Pérdida por minuto | USD 700 |
| Pérdida económica total | **USD 66.500** |
| Referencia de éxito de ingesta XML | 99,95 % |
| Saturación de CPU reportada | 100 % sostenido |

### Objetivos

- Detectar degradación y errores críticos mediante métricas y alertas.
- Correlacionar infraestructura, rendimiento, operaciones contables y costos.
- Centralizar logs estructurados para facilitar el diagnóstico de incidentes.
- Visualizar el flujo transaccional y el impacto económico potencial.
- Justificar la inversión en observabilidad y proponer mejoras de continuidad operativa.

## 03 · SLA, SLO, SLI y umbrales

El 99,95 % de éxito en la ingesta de XML es la referencia de servicio del caso. Se propone utilizarla como SLO de producción; el simulador no acredita el cumplimiento de ese objetivo. Los umbrales de demostración permiten distinguir su comportamiento normal, degradado y crítico.

| Concepto | Aplicación |
|---|---|
| SLA | Compromiso de servicio con clientes corporativos y exposición a penalizaciones. |
| SLO | Objetivo propuesto: al menos 99,95 % de éxito en la recepción documental en producción. |
| SLI | Proporción de operaciones exitosas, latencia P95, tasa HTTP 5xx y volumen transaccional. |
| Presupuesto de error | 0,05 % de operaciones fallidas respecto del objetivo de éxito. |

| Indicador | Normal | Advertencia | Crítico |
|---|---:|---:|---:|
| Latencia P95 | < 800 ms | 800–2.999 ms | ≥ 3.000 ms |
| Tasa HTTP 5xx | < 20 % | 20–49,99 % | ≥ 50 % |
| Pool de conexiones simulado | < 70 % | 70–89,99 % | ≥ 90 % |
| Kafka lag simulado | < 10 | 10–49 | ≥ 50 |
| Éxito de negocio (laboratorio) | ≥ 65 % | 40–64,99 % | < 40 % |
| Error crítico CloudWatch | 0 | — | ≥ 1 por 60 s |

Los umbrales de latencia y errores distinguen las condiciones de falla del simulador. Los límites de saturación y cola anticipan presión sobre dependencias. El umbral de éxito del laboratorio **no reemplaza el SLO de producción**: la carga sintética incorpora errores incluso durante la operación normal. En producción se recomienda alertamiento adicional por consumo del presupuesto de error, saturación real y ausencia de telemetría.

<a id="arquitectura"></a>
## 04 · Arquitectura tecnológica

```mermaid
flowchart TB
    U[Generador de carga] -->|HTTP| API[API Flask instrumentada]
    subgraph EC2[Amazon EC2 · Ubuntu · Docker Compose]
        U
        API
        NE[Node Exporter del host]
        P[Prometheus]
        G[Grafana]
        F[Forwarder systemd]
        A[CloudWatch Agent]
        API -->|/metrics| P
        NE -->|CPU RAM disco| P
        P --> G
        API -->|transactions.log| F
        F -->|Archivo local| A
    end
    subgraph AWS[Servicios administrados AWS]
        L[CloudWatch Logs]
        M[Metric Filters]
        C[Metricas personalizadas]
        D[Dashboard CloudWatch]
        AL[Alarma SEV-1]
        S[Amazon SNS]
        FIN[Metricas FinOps sinteticas]
        L --> M --> C --> AL --> S
        L --> D
        C --> D
    end
    A --> L
    API -->|PutMetricData via IAM| FIN
    FIN --> G
    S --> E[Correo de soporte]
    T[Terraform] -.-> EC2
```

| Componente | Función |
|---|---|
| Terraform | Aprovisionamiento de EC2 y Security Group; configuración de almacenamiento y etiquetas. |
| Amazon EC2 | Servidor t2.small con Ubuntu 22.04 y EBS gp3 cifrado de 20 GB. |
| Docker Compose | Orquestación de API, generador de carga, Prometheus y Grafana. |
| Node Exporter | Métricas reales de CPU, memoria y disco del host. |
| Prometheus | Recolección cada 15 s y retención de métricas de 7 días. |
| Grafana | Visualización técnica, operativa y financiera. |
| CloudWatch Agent / Logs | Centralización de registros JSON; retención configurada de 7 días. |
| CloudWatch / SNS | Métricas derivadas de logs, alarmas y notificaciones automáticas. |

**Decisiones de diseño:** infraestructura compacta para laboratorio, almacenamiento persistente de Prometheus y Grafana, API accesible localmente, acceso a Grafana y SSH restringido al administrador, rol IAM con credenciales temporales e IMDSv2 obligatorio. El límite de saltos IMDS se configuró en 2 para permitir acceso desde Docker al rol de la instancia. No se incorporaron claves AWS estáticas al código.

## 05 · Monitoreo y consultas PromQL

Prometheus obtiene métricas desde la API Flask y Node Exporter. Se combinan métricas reales del host con indicadores simulados de aplicación, como conexiones a base de datos y lag de Kafka.

**Latencia P95 — detección de degradación del servicio**

```promql
histogram_quantile(0.95, sum by (le) (rate(http_request_duration_seconds_bucket[5m])))
```

**Tasa de errores HTTP 5xx — detección de fallos de servidor**

```promql
100 * sum(rate(http_requests_total{status_code=~"5.."}[1m]))
/ sum(rate(http_requests_total[1m]))
```

**Utilización real de CPU — detección de saturación del host**

```promql
100 * (1 - avg(rate(node_cpu_seconds_total{job="node-exporter",mode="idle"}[1m])))
```

**Utilización real de memoria**

```promql
100 * (1 - node_memory_MemAvailable_bytes{job="node-exporter"}
/ node_memory_MemTotal_bytes{job="node-exporter"})
```

**Éxito de operaciones contables**

```promql
100 * sum(rate(business_transactions_total{tx_type="auditoria_factura",state="success"}[1m]))
/ sum(rate(business_transactions_total{tx_type="auditoria_factura"}[1m]))
```

Las agregaciones permiten analizar el comportamiento global del servicio. La tasa se interpreta cuando existe tráfico; la ausencia de muestras no equivale a cero errores. El P95 es una estimación obtenida desde los buckets del histograma.

<a id="dashboards"></a>
## 06 · Dashboards

### 01 — Infraestructura y SRE

**9 paneles · Audiencia técnica**

Solicitudes por segundo, latencia P95, errores HTTP 5xx, pool de conexiones, Kafka lag, estado de salud, CPU, RAM y disco. Facilita distinguir una falla simulada de aplicación de la saturación real del host.

[Descargar configuración JSON](dashboards/grafana/01%20Infraestructura%20SRE.json)

### 02 — Operaciones de Negocio

**8 paneles · Audiencia operativa y gerencial**

Volumen transaccional, operaciones exitosas y fallidas, porcentaje de éxito, evolución de operaciones por minuto, distribución de resultados, operaciones de auditoría exitosas e importe de IVA observado.

[Descargar configuración JSON](dashboards/grafana/02%20Negocio%20Contabilidad.json)

**Alcance:** el contador de operaciones no equivale necesariamente a facturas únicas; `TaxAmount` es un gauge del último importe exitoso observado, no la suma de IVA en tránsito. El simulador registra identificadores de transacción y folio, pero no demuestra por sí solo trazabilidad completa de un mismo documento a través de todas las etapas. Para producción se propone un identificador persistente, deduplicación y consolidación por estado documental.

### 03 — FinOps y pérdidas económicas

**8 paneles · Audiencia gerencial**

Costos sintéticos totales, por servicio, región y ambiente; distribución y evolución de costos, anomalías en CloudWatch Development y estimación de pérdidas asociadas al estado crítico del sistema.

[Descargar configuración JSON](dashboards/grafana/03%20Finops%20Contabilidad.json)

### 04 — CloudWatch Observabilidad

Dashboard nativo que centraliza errores HTTP 5xx, errores críticos SEV-1, estado de alarma, registros recientes de fallas y evolución de latencia.

[Descargar configuración JSON](dashboards/cloudwatch/cloudwatch-dashboard.json)

## 07 · Logs, trazabilidad y alertamiento

La API genera logs estructurados con identificadores, endpoint, estado HTTP, latencia y datos de negocio. Un servicio systemd transfiere nuevos registros a un archivo del host; CloudWatch Agent los envía al grupo `/eft/contabilidad/transactions`.

```mermaid
flowchart LR
    A[Log JSON] --> B[Forwarder y Agent]
    B --> C[CloudWatch Logs]
    C --> D[Metric Filter SEV-1]
    D --> E[CriticalTransactionErrors]
    E --> F[Alarma ALARM]
    F --> G[Amazon SNS]
    G --> H[Correo de soporte]
```

| Configuración | Valor |
|---|---|
| Namespace | `EFT/Contabilidad` |
| Métrica general | `HTTP5xxErrors` |
| Métrica crítica | `CriticalTransactionErrors` |
| Condición crítica | HTTP 500–599 y latencia ≥ 3.000 ms |
| Estadística | Sum |
| Período de evaluación | 60 segundos |
| Umbral de alarma | ≥ 1 evento crítico |
| Alarma | `EFT-Contabilidad-SEV1` |
| Tema SNS | `EFT-Contabilidad-Alertas` |

Filtro de error crítico:

```text
{ $.latency_ms >= 3000 && $.status_code >= 500 && $.status_code < 600 }
```

La simulación activó la alarma y generó una notificación automática por correo. La recuperación fue manual mediante el simulador; la alarma está configurada para notificar el estado ALARM, no para enviar correos de recuperación. El monitoreo facilita la intervención del equipo, pero no evita ni repara automáticamente el incidente.

El forwarder transmite registros nuevos sin garantizar recuperación de logs históricos o perdidos durante una interrupción. Para producción se recomienda rotación local, transporte durable y alarma por ausencia de datos.

<a id="demostracion"></a>
## 08 · Demostración del incidente SEV-1

| Evidencia audiovisual | Descripción | Acceso |
|---|---|---|
| Activación | Transición desde condiciones normales a estado crítico. | [Ver video 01](evidencias/01%20Activacion%20Incidente.mp4) |
| Recuperación | Transición desde estado crítico a recuperación operativa. | [Ver video 02](evidencias/02%20Recuperacion%20Incidente.mp4) |

Los videos fueron publicados mediante Git LFS para conservar su calidad. GitHub puede requerir descargarlos para reproducirlos. Se recomienda descargarlos antes de la defensa, que se realizará sin consola AWS en vivo.

```mermaid
stateDiagram-v2
    [*] --> Operacion
    Operacion --> Critico: Activacion del simulador
    Critico --> Alerta: Evento critico detectado
    Alerta --> Recuperacion: Desactivacion manual
    Recuperacion --> Operacion: Retorno a condiciones habituales
```

En la prueba se observaron cambios de latencia, errores y estado de salud, afectación de operaciones de negocio y acumulación de pérdidas estimadas. No se afirma que la simulación reproduzca la saturación de CPU real del Post-Mortem ni que se haya medido una reducción específica de MTTD o MTTR.

<!-- Incorporar aquí capturas reales revisadas: targets UP, dashboards, log JSON, filtros, métrica, alarma ALARM, correo SNS y recuperación. No publicar credenciales ni datos personales. -->

<a id="finops"></a>
## 09 · Estrategia FinOps

Se aplicó una taxonomía común a los siete recursos del proyecto: EC2, Security Group, EBS, SNS, alarma, grupo de logs y dashboard CloudWatch.

| Etiqueta | Valor |
|---|---|
| `Project` | ADY1103-EFT |
| `Environment` | Lab |
| `Purpose` | Observability |
| `Department` | Contabilidad |
| `CostCenter` | Sector5 |
| `ManagedBy` | Terraform / AWS-CLI |

El etiquetado facilita inventario y atribución financiera. La activación de etiquetas de asignación de costos en Billing no fue verificada.

La fuente FinOps de Grafana utiliza métricas **sintéticas** del simulador (`EFT/FinOpsLab/Billing`, `HourlyEstimatedCharge`) desglosadas por servicio, región y ambiente. No representa la facturación real de AWS ni permite afirmar que se desplegaron RDS o Lambda en esta arquitectura.

### Costos del entorno

La consulta de Cost Explorer mediante AWS CLI para el período 1–7 de diciembre de 2026 (fin exclusivo: 8 de diciembre) devolvió valores prácticamente nulos y provisionales (`Estimated: True`). Por lo tanto, se propone un modelo comercial mensual independiente de créditos educativos.

| Componente | Supuesto mensual | USD estimados |
|---|---|---:|
| EC2 t2.small | 730 horas × 0,023 | 16,79 |
| EBS gp3 | 20 GB × 0,08 | 1,60 |
| IPv4 pública | 730 horas × 0,005 | 3,65 |
| Métricas personalizadas | 14 series × 0,30 | 4,20 |
| Ingesta de logs | 5 GB × 0,50 | 2,50 |
| Alarma estándar | 1 | 0,10 |
| Dashboard CloudWatch | 1 | 3,00 |
| Consultas GetMetricData | 100.000 métricas solicitadas | 1,00 |
| SNS | Reserva de planificación | 0,01 |
| Licencias open source | Prometheus, Grafana y Node Exporter | 0,00 |
| **Subtotal ilustrativo** | | **32,85** |
| **Presupuesto mensual propuesto** | Incluye margen para otros cargos | **40,00** |

Modelo referencial para us-east-1, no cotización ni factura. Los volúmenes de logs, consultas y notificaciones son supuestos; las tarifas deben contrastarse con las páginas oficiales antes de una contratación. No incluye un cálculo exhaustivo de almacenamiento de logs, Logs Insights, transferencia ni otros cargos variables. El presupuesto de USD 40 no es un límite de facturación ni un AWS Budget creado.

### Relación costo-beneficio

| Concepto | Valor |
|---|---:|
| Pérdida histórica del incidente | USD 66.500 |
| Presupuesto mensual propuesto | USD 40 |
| Presupuesto anual | USD 480 |
| Tiempo de pérdida equivalente al presupuesto anual | 41,14 segundos |

```mermaid
flowchart LR
    A[Incidente original: 95 min] --> B[Perdida USD 66.500]
    C[Escenario propuesto: 5 min] --> D[Perdida USD 3.500]
    B --> E[Perdida potencial evitada: USD 63.000]
    D --> E
```

Si un incidente equivalente se resolviera en 5 minutos en vez de 95, el impacto potencial se reduciría en USD 63.000 (94,74 %). Descontando USD 480 de presupuesto anual, el beneficio hipotético sería USD 62.520. Este escenario supone un incidente equivalente al año, pérdida lineal y capacidad efectiva de respuesta; no es una reducción observada en la prueba.

El panel de pérdidas utiliza un cálculo aproximado sobre muestras del estado crítico:

```promql
175 * sum_over_time(api_system_state{api_system_state="down"}[1h])
```

Cada muestra de 15 segundos equivale a USD 175 según la tasa del Post-Mortem. La ventana móvil de una hora puede incluir incidentes anteriores y no contabiliza muestras ausentes. No corresponde a una pérdida financiera real.

**Optimización propuesta:** retención acotada, revisión de consultas y cardinalidad, ajuste de frecuencia de actualización, control de anomalías, presupuestos de AWS y atribución por centro de costos. Las alertas de presupuesto son una recomendación futura, no un recurso cuya implementación se haya demostrado.

## 10 · Estructura del repositorio

```text
ADY1103-EFT-Contabilidad/
├── cloudwatch/
│   ├── eft-contabilidad.json
│   └── eft-transaction-logs.service
├── dashboards/
│   ├── cloudwatch/
│   └── grafana/
├── docker/
│   └── Dockerfile
├── evidencias/
│   ├── 01 Activacion Incidente.mp4
│   └── 02 Recuperacion Incidente.mp4
├── prometheus/
│   └── prometheus.yml
├── scripts/
│   └── setup-cloudwatch.ps1
├── terraform/
│   ├── main.tf
│   ├── outputs.tf
│   ├── variables.tf
│   └── .terraform.lock.hcl
├── .gitattributes
├── .gitignore
├── app.py
├── docker-compose.yml
├── load_generator.py
├── requirements.txt
├── Documentos PostMortem.pdf
└── README.md
```

<a id="reproduccion"></a>
## 11 · Reproducción de la solución

Configuraciones de referencia para un entorno autorizado AWS Academy. La copia local fue adaptada a las rutas del repositorio y no se verificó un redespliegue integral desde cero.

1. Clonar el repositorio con Git y Git LFS. Configurar credenciales temporales de AWS fuera del repositorio.
2. Adaptar VPC, subnet, clave SSH, perfil IAM y variables de Terraform al entorno autorizado. Validar con `terraform init`, `terraform fmt -check` y `terraform validate`; revisar el plan antes de aprovisionar.
3. Instalar Docker Compose y Node Exporter en el host Ubuntu. Copiar el proyecto, adaptar el target privado de Node Exporter en `prometheus/prometheus.yml` y revisar `docker compose config` antes de iniciar el stack.
4. Configurar en Grafana el datasource Prometheus (`http://prometheus:9090`) y CloudWatch con el rol IAM. Importar los tres JSON asignando las fuentes de datos correspondientes.
5. Instalar CloudWatch Agent, preparar `/opt/ady1103/logs` y adaptar las rutas del servicio systemd al directorio de instalación. Activar el servicio de forwarding y el agente con las configuraciones disponibles.
6. Crear o adaptar el grupo de logs y el dashboard nativo, ajustando los ARN al entorno. Ejecutar el script de CloudWatch con un correo autorizado y confirmar la suscripción SNS. El script presupone que grupo y dashboard existen.
7. Inicializar el sector 5 del simulador y comprobar targets, métricas y logs. Realizar pruebas de incidente únicamente en un laboratorio autorizado, restaurar el estado normal y verificar la alarma.

Archivos principales: [Terraform](terraform/main.tf) · [Compose](docker-compose.yml) · [Prometheus](prometheus/prometheus.yml) · [CloudWatch Agent](cloudwatch/eft-contabilidad.json) · [Automatización AWS](scripts/setup-cloudwatch.ps1).

**Seguridad y alcance:** el stack de laboratorio utiliza una sola EC2 y no constituye una arquitectura de alta disponibilidad. Grafana se expone mediante HTTP restringido por Security Group; se recomienda TLS, mínimo privilegio y acceso privado en producción. No publicar archivos de estado, planes, variables privadas, claves ni registros con datos sensibles.

## 12 · Conclusiones

La solución implementada integra telemetría de infraestructura, aplicación, negocio y costos, permitiendo visualizar un incidente crítico y notificar al equipo de soporte. La correlación de registros y métricas ayuda a reducir la ceguera operativa y facilita priorizar una respuesta según el impacto contable y económico.

La propuesta financiera muestra que una inversión controlada en observabilidad puede ser proporcionalmente menor que el impacto de un incidente crítico. Para avanzar a producción, se requiere validar el cumplimiento del SLO con carga representativa, medir MTTD/MTTR, consolidar impuestos por documento, implementar trazabilidad persistente y robustecer el alertamiento y la disponibilidad de la plataforma.

## 13 · Referencias

- [Repositorio base del docente — ADY1103-EFT](https://github.com/Fundacion-Instituto-Profesional-Duoc-UC/ADY1103-EFT)
- [Post-Mortem — documento del caso de estudio](Documentos%20PostMortem.pdf)
- [Prometheus — documentación](https://prometheus.io/docs/)
- [Grafana — documentación](https://grafana.com/docs/grafana/latest/)
- [AWS CloudWatch — documentación](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/WhatIsCloudWatch.html)
- [AWS — precios de EC2](https://aws.amazon.com/ec2/pricing/on-demand/), [EBS](https://aws.amazon.com/ebs/pricing/), [VPC](https://aws.amazon.com/vpc/pricing/), [CloudWatch](https://aws.amazon.com/cloudwatch/pricing/) y [SNS](https://aws.amazon.com/sns/pricing/)
- [Terraform — documentación](https://developer.hashicorp.com/terraform/docs)

---

<div align="center">

**Valentina Paz Astudillo Martínez**  
Evaluación Final Transversal · Monitoreo y Observabilidad · Duoc UC

*De la detección técnica a la toma de decisiones de negocio.*

</div>
