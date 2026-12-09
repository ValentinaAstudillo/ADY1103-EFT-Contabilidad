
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

[Arquitectura](#arquitectura) · [Dashboards](#dashboards) · [Demostración](#demostración) · [FinOps](#finops) · [Reproducción](#reproducción)

</div>

---

## 01 · Visión general

Plataforma integral de observabilidad orientada al monitoreo de una solución de software contable, que combina prácticas de **Site Reliability Engineering (SRE)** y **FinOps** para proporcionar visibilidad sobre la infraestructura, las operaciones transaccionales y el comportamiento económico de los recursos tecnológicos.

La solución integra herramientas de monitoreo, visualización, gestión de logs, alertamiento y automatización de infraestructura sobre AWS.

### Objetivos de la plataforma

- Supervisar el estado y rendimiento de la infraestructura.
- Monitorear el comportamiento de las operaciones contables.
- Centralizar métricas y registros de actividad.
- Detectar condiciones operativas críticas mediante alarmas.
- Visualizar indicadores económicos y anomalías de costos.
- Organizar los recursos mediante una taxonomía de etiquetado FinOps.

## 02 · Arquitectura de la solución

La arquitectura utiliza una instancia EC2 con Ubuntu como entorno de ejecución, donde se despliegan los servicios mediante Docker Compose.

Terraform permite gestionar la infraestructura, mientras que Prometheus, Grafana y CloudWatch proporcionan las capacidades de observabilidad.

### Mapa de arquitectura

```mermaid
flowchart TB
    USER["Usuarios y generador de carga"]

    subgraph AWS["AWS Academy · EC2 Ubuntu 22.04"]
        subgraph DOCKER["Docker Compose"]
            API["API Flask"]
            LOAD["Load Generator"]
            PROM["Prometheus"]
            GRAF["Grafana"]
        end

        CW["Amazon CloudWatch"]
        SNS["Amazon SNS"]
    end

    TF["Terraform"]

    USER --> LOAD
    LOAD --> API
    API --> PROM
    PROM --> GRAF
    API --> CW
    CW --> SNS
    TF -.-> AWS
```

### Flujo de datos

| Etapa | Servicio | Responsabilidad |
|---|---|---|
| 01 | Load Generator | Simulación de actividad transaccional |
| 02 | Flask API | Procesamiento y exposición de métricas |
| 03 | Prometheus | Recolección de métricas |
| 04 | Grafana | Visualización de indicadores |
| 05 | CloudWatch | Centralización de logs y evaluación de alarmas |
| 06 | SNS | Distribución de notificaciones |

## 03 · Componentes tecnológicos

| Tecnología | Aplicación |
|---|---|
| AWS EC2 | Infraestructura de ejecución |
| Terraform | Infraestructura como código |
| Ubuntu 22.04 | Sistema operativo |
| Docker Compose | Administración de contenedores |
| Python / Flask | Aplicación transaccional |
| Prometheus | Monitoreo de métricas |
| Grafana | Dashboards de observabilidad |
| Amazon CloudWatch | Logs y alarmas |
| Amazon SNS | Notificaciones |

### Integración tecnológica

La plataforma combina tres áreas principales:

- **Infraestructura:** aprovisionamiento y administración mediante AWS y Terraform.
- **Observabilidad:** recopilación, análisis y visualización de métricas y registros.
- **Gestión operativa y financiera:** alertamiento, clasificación de recursos y estimación de costos.

## 04 · Dashboards de observabilidad

La plataforma dispone de cuatro dashboards: tres desarrollados en Grafana y uno en Amazon CloudWatch.

| Dashboard | Área | Enfoque |
|---|---|---|
| 01 · Infraestructura SRE | Infraestructura | Estado del sistema, rendimiento y recursos |
| 02 · Negocio Contabilidad | Operaciones | Comportamiento de las transacciones |
| 03 · FinOps Contabilidad | Finanzas | Costos, distribución y anomalías |
| 04 · CloudWatch | Operaciones | Monitoreo y seguimiento de eventos |

### Archivos exportados

- `dashboards/grafana/01 Infraestructura SRE.json`
- `dashboards/grafana/02 Negocio Contabilidad.json`
- `dashboards/grafana/03 Finops Contabilidad.json`
- `dashboards/cloudwatch/cloudwatch-dashboard.json`

Los archivos JSON permiten conservar y reutilizar las configuraciones de los dashboards.

## 05 · Observabilidad y gestión de incidentes

La solución incorpora monitoreo de métricas y registros, junto con un mecanismo de alertamiento para identificar condiciones operativas críticas.

### Flujo de alertamiento

```mermaid
flowchart TD
    A["Actividad de la aplicación"] --> B["Métricas y registros"]
    B --> C["CloudWatch"]
    C --> D{"Evaluación de umbral"}
    D -->|Condición crítica| E["Alarma SEV-1"]
    D -->|Sin condición crítica| F["Estado NORMAL"]
    E --> G["Amazon SNS"]
    G --> H["Notificación"]
    H --> I["Validación y recuperación"]
    I --> F
```

### Configuración de alertamiento

| Elemento | Identificación |
|---|---|
| Alarma | EFT-Contabilidad-SEV1 |
| Tema SNS | EFT-Contabilidad-Alertas |
| Grupo de logs | /eft/contabilidad/transactions |
| Servicio de monitoreo | Amazon CloudWatch |

### Prueba de incidente SEV-1

Se realizaron pruebas de transición entre estados operativos para comprobar el comportamiento del mecanismo de alertamiento y recuperación.

| Escenario | Estado observado |
|---|---|
| Operación normal | NORMAL |
| Simulación de condición crítica | ALARM |
| Recuperación del servicio | NORMAL |

### Ciclo de gestión de incidentes

```mermaid
flowchart LR
    A["Monitoreo"] --> B["Detección"]
    B --> C["Alerta SEV-1"]
    C --> D["Intervención"]
    D --> E["Recuperación"]
    E --> F["Validación"]
    F --> A
```

## 06 · FinOps y gobierno de recursos

La solución incorpora una estrategia de identificación y clasificación de recursos mediante etiquetas, facilitando su organización y seguimiento.

### Taxonomía implementada

| Etiqueta | Valor | Propósito |
|---|---|---|
| Project | ADY1103-EFT | Identificación del proyecto |
| Department | Contabilidad | Área responsable |
| CostCenter | Sector5 | Clasificación del centro de costo |
| Environment | Lab | Identificación del ambiente |
| Purpose | Observability | Finalidad del recurso |
| ManagedBy | Terraform / AWS-CLI | Administración del recurso |

### Recursos identificados

| Recurso | Servicio AWS | Administración |
|---|---|---|
| Instancia de monitoreo | EC2 | Terraform |
| Grupo de seguridad | EC2 | Terraform |
| Volumen | EBS | Terraform |
| Tema de alertamiento | SNS | AWS CLI |
| Grupo de registros | CloudWatch Logs | AWS CLI |
| Alarma operativa | CloudWatch | AWS CLI |
| Dashboard financiero/operativo | CloudWatch | AWS CLI |

### Consulta de costos

Se utiliza AWS Cost Explorer API mediante AWS CLI para consultar información de costos agrupada por servicio.

La disponibilidad de los datos depende de los permisos del entorno y de la actualización de la información de facturación.

### Estimación de costos AWS

Como complemento de la estrategia FinOps, se realizó una estimación económica mediante **AWS Pricing Calculator**, considerando los principales servicios utilizados en la infraestructura de monitoreo y observabilidad.

La estimación permite proyectar el costo operativo de la solución y visualizar la participación de cada servicio en el presupuesto tecnológico.

**Parámetros considerados:**

- Región: US East (N. Virginia).
- Periodo de evaluación: 12 meses.
- Infraestructura: instancia EC2 Linux t2.small.
- Monitoreo: Amazon CloudWatch.
- Alertamiento: Amazon SNS.
- Conectividad: dirección IPv4 pública.

#### Resumen de costos estimados

| Servicio AWS | Descripción | Costo mensual |
|---|---|---:|
| Amazon EC2 | Servidor de observabilidad | USD 18.39 |
| Amazon CloudWatch | Monitoreo, métricas y registros | USD 1.10 |
| Amazon SNS | Alertas operativas SEV-1 | USD 0.00 |
| Amazon VPC | Dirección IPv4 pública | USD 3.65 |
| **Total estimado** | | **USD 23.14** |

#### Proyección económica

| Indicador | Valor |
|---|---:|
| Costo inicial | USD 0.00 |
| Costo mensual estimado | USD 23.14 |
| Proyección anual (12 meses) | USD 277.68 |

#### Evidencia de AWS Pricing Calculator

La siguiente captura presenta el resumen consolidado de los servicios considerados en la estimación.

<p align="center">
  <img src="evidencias/costos/Costos.png" alt="Estimación de costos de infraestructura en AWS" width="100%">
</p>

<p align="center">
  <em>Figura: Resumen de estimación económica mediante AWS Pricing Calculator.</em>
</p>

**Documento de respaldo:** [Consultar estimación detallada de costos AWS (PDF)](evidencias/costos/Estimacion-Costos-AWS.pdf).

> **Consideración:** Los valores corresponden a una estimación referencial basada en los parámetros ingresados en AWS Pricing Calculator. No representan una factura ni necesariamente el costo real de operación. El consumo efectivo dependerá de la utilización de los recursos, las condiciones de facturación y los servicios efectivamente activos.

## 07 · Evidencias y demostraciones

El repositorio incluye material audiovisual y documentación visual que permiten revisar la implementación y el comportamiento de la solución.

### Evidencias documentales

📄 **[Anexo de evidencias técnicas](evidencias/Evidencias-EFT-Valentina-Astudillo.pdf)**

Documento consolidado con capturas y registros visuales del desarrollo y validación del proyecto.

### Demostraciones audiovisuales

| Evidencia | Descripción |
|---|---|
| [01 · Activación del incidente](evidencias/01%20Activacion%20Incidente.mp4) | Transición desde estado normal a estado crítico |
| [02 · Recuperación del incidente](evidencias/02%20Recuperacion%20Incidente.mp4) | Retorno desde estado crítico a estado normal |

Los videos se encuentran almacenados mediante Git LFS.

### Evidencias FinOps

| Archivo | Descripción |
|---|---|
| [Costos.png](evidencias/costos/Costos.png) | Captura del resumen de AWS Pricing Calculator |
| [Estimacion-Costos-AWS.pdf](evidencias/costos/Estimacion-Costos-AWS.pdf) | Documento PDF de la estimación económica |

## 08 · Estructura del repositorio

```text
ADY1103-EFT-Contabilidad/
│
├── cloudwatch/
│   ├── eft-contabilidad.json
│   └── eft-transaction-logs.service
│
├── dashboards/
│   ├── cloudwatch/
│   │   └── cloudwatch-dashboard.json
│   └── grafana/
│       ├── 01 Infraestructura SRE.json
│       ├── 02 Negocio Contabilidad.json
│       └── 03 Finops Contabilidad.json
│
├── docker/
│   └── Dockerfile
│
├── evidencias/
│   ├── 01 Activacion Incidente.mp4
│   ├── 02 Recuperacion Incidente.mp4
│   ├── Evidencias-EFT-Valentina-Astudillo.pdf
│   └── costos/
│       ├── Costos.png
│       └── Estimacion-Costos-AWS.pdf
│
├── prometheus/
│   └── prometheus.yml
│
├── scripts/
│   └── setup-cloudwatch.ps1
│
├── terraform/
│   ├── main.tf
│   ├── outputs.tf
│   ├── variables.tf
│   └── .terraform.lock.hcl
│
├── app.py
├── docker-compose.yml
├── load_generator.py
├── requirements.txt
├── Documentos PostMortem.pdf
├── .gitignore
└── README.md
```

## 09 · Reproducción del entorno

### Requisitos

- Cuenta y acceso al laboratorio AWS Academy.
- AWS CLI configurado.
- Terraform 1.5 o superior.
- Acceso a una instancia Ubuntu.
- Docker y Docker Compose.
- Git y Git LFS.

### Infraestructura

Desde la carpeta `terraform`:

```powershell
terraform init
terraform validate
terraform plan
terraform apply
```

Las variables de configuración deben definirse en el entorno local antes de ejecutar el despliegue.

### Servicios de monitoreo

Desde el directorio que contiene `docker-compose.yml`:

```bash
docker compose up -d --build
```

Verificar el estado de los contenedores:

```bash
docker compose ps
```

### Revisión de logs

```bash
docker compose logs -f
```

La configuración de CloudWatch se encuentra en la carpeta `cloudwatch/` y el procedimiento de configuración está documentado en `scripts/`.

**Nota:** La reproducción depende de disponer de los permisos, credenciales, recursos y configuraciones requeridos en AWS Academy.

## 10 · Alcance de la solución

La plataforma integra capacidades de infraestructura, monitoreo, observabilidad y gestión económica en un entorno centralizado.

Sus principales capacidades son:

- Monitoreo de infraestructura y aplicaciones.
- Visualización de indicadores operativos y de negocio.
- Centralización de registros transaccionales.
- Detección de condiciones críticas.
- Gestión de alertas y recuperación operativa.
- Clasificación de recursos mediante etiquetas FinOps.
- Estimación y proyección de costos de infraestructura.
- Exportación y reutilización de dashboards.
- Conservación de evidencias técnicas y audiovisuales.

### Resultados del proyecto

La implementación permite integrar las prácticas SRE y FinOps en una misma solución, relacionando la disponibilidad de los servicios, la supervisión de las operaciones y el control económico de la infraestructura.

De esta manera, el proyecto proporciona una visión integral del funcionamiento y la administración de una plataforma tecnológica orientada al ámbito contable.

## 11 · Declaración de uso de inteligencia artificial

Durante el desarrollo de este proyecto se utilizó **ChatGPT (OpenAI)** como herramienta de apoyo técnico y documental para orientar la resolución de problemas, comprender conceptos de observabilidad, analizar métricas, revisar configuraciones y organizar la documentación.

Su utilización permitió complementar el proceso de aprendizaje en las siguientes actividades:

- Infraestructura como código: orientación sobre Terraform.
- Monitoreo: consultas sobre Prometheus, Grafana y CloudWatch.
- Automatización: apoyo en configuraciones AWS CLI, alarmas y SNS.
- FinOps: organización de la taxonomía y clasificación de recursos.
- Documentación: apoyo en la estructuración y presentación del repositorio.

Las consultas fueron utilizadas como referencia para comprender procedimientos y evaluar alternativas. La ejecución de comandos, implementación, pruebas de funcionamiento, simulación de incidentes y recopilación de evidencias fueron realizadas por la estudiante en AWS Academy.

**La implementación, validación y resultados presentados corresponden al trabajo práctico desarrollado por la estudiante**, quien mantuvo la responsabilidad sobre las decisiones técnicas y la comprobación del funcionamiento de la solución.

---

<div align="center">

**ADY1103 · Evaluación Final Transversal**

SRE · Observabilidad · FinOps · Contabilidad y Finanzas

**Diciembre 2026**

</div>
