# Automatizacion de observabilidad - EFT ADY1103
# Sector 5: Contabilidad y Finanzas

param(
    [Parameter(Mandatory=$true)]
    [string]$Email
)

$ErrorActionPreference = "Stop"

$Region = "us-east-1"
$Namespace = "EFT/Contabilidad"
$LogGroup = "/eft/contabilidad/transactions"
$TopicName = "EFT-Contabilidad-Alertas"
$AlarmName = "EFT-Contabilidad-SEV1"

# 1. Crear el tema SNS.
$TopicArn = aws sns create-topic `
    --name $TopicName `
    --region $Region `
    --query TopicArn `
    --output text `
    --no-cli-pager

if ($LASTEXITCODE -ne 0) { throw "Error creando SNS" }

# 2. Suscribir el correo del responsable.
# La suscripcion requiere confirmacion por correo.
aws sns subscribe `
    --topic-arn $TopicArn `
    --protocol email `
    --notification-endpoint $Email `
    --region $Region `
    --no-cli-pager

if ($LASTEXITCODE -ne 0) { throw "Error en suscripcion SNS" }

# 3. Detectar errores HTTP 5xx.
aws logs put-metric-filter `
    --log-group-name $LogGroup `
    --filter-name "Contabilidad-HTTP5xx" `
    --filter-pattern '{ $.status_code >= 500 && $.status_code < 600 }' `
    --metric-transformations "metricName=HTTP5xxErrors,metricNamespace=$Namespace,metricValue=1,defaultValue=0,unit=Count" `
    --region $Region `
    --no-cli-pager

if ($LASTEXITCODE -ne 0) { throw "Error creando filtro HTTP5xx" }

# 4. Detectar errores criticos SEV-1.
# Combina errores HTTP 5xx con latencia >= 3000 ms.
aws logs put-metric-filter `
    --log-group-name $LogGroup `
    --filter-name "Contabilidad-SEV1" `
    --filter-pattern '{ $.latency_ms >= 3000 && $.status_code >= 500 && $.status_code < 600 }' `
    --metric-transformations "metricName=CriticalTransactionErrors,metricNamespace=$Namespace,metricValue=1,defaultValue=0,unit=Count" `
    --region $Region `
    --no-cli-pager

if ($LASTEXITCODE -ne 0) { throw "Error creando filtro SEV1" }

# 5. Crear alarma automatica de incidentes criticos.
aws cloudwatch put-metric-alarm `
    --alarm-name $AlarmName `
    --alarm-description "Deteccion de incidentes SEV-1 en Contabilidad" `
    --namespace $Namespace `
    --metric-name CriticalTransactionErrors `
    --statistic Sum `
    --period 60 `
    --evaluation-periods 1 `
    --datapoints-to-alarm 1 `
    --threshold 1 `
    --comparison-operator GreaterThanOrEqualToThreshold `
    --treat-missing-data missing `
    --alarm-actions $TopicArn `
    --region $Region `
    --no-cli-pager

if ($LASTEXITCODE -ne 0) { throw "Error creando alarma" }

Write-Host "Configuracion de observabilidad completada."

# 6. Taxonomia FinOps de los recursos de observabilidad.
$AccountId = aws sts get-caller-identity --query Account --output text --no-cli-pager

$AlarmArn = "arn:aws:cloudwatch:${Region}:${AccountId}:alarm:EFT-Contabilidad-SEV1"
$DashboardArn = "arn:aws:cloudwatch::${AccountId}:dashboard/EFT-Contabilidad-Observabilidad"
$LogGroupArn = "arn:aws:logs:${Region}:${AccountId}:log-group:/eft/contabilidad/transactions"

$Tags = @(
    "Key=Project,Value=ADY1103-EFT"
    "Key=Environment,Value=Lab"
    "Key=Purpose,Value=Observability"
    "Key=ManagedBy,Value=AWS-CLI"
    "Key=Department,Value=Contabilidad"
    "Key=CostCenter,Value=Sector5"
)

# Etiquetado del tema SNS.
aws sns tag-resource --resource-arn $TopicArn --tags $Tags --region $Region --no-cli-pager
if ($LASTEXITCODE -ne 0) { throw "Error etiquetando SNS" }

# Etiquetado de la alarma operativa.
aws cloudwatch tag-resource --resource-arn $AlarmArn --tags $Tags --region $Region --no-cli-pager
if ($LASTEXITCODE -ne 0) { throw "Error etiquetando alarma" }

# Etiquetado del grupo de logs.
aws logs tag-resource --resource-arn $LogGroupArn --tags "Project=ADY1103-EFT,Environment=Lab,Purpose=Observability,ManagedBy=AWS-CLI,Department=Contabilidad,CostCenter=Sector5" --region $Region --no-cli-pager
if ($LASTEXITCODE -ne 0) { throw "Error etiquetando logs" }

# Etiquetado del dashboard unificado.
aws cloudwatch tag-resource --resource-arn $DashboardArn --tags $Tags --region $Region --no-cli-pager
if ($LASTEXITCODE -ne 0) { throw "Error etiquetando dashboard" }

Write-Host "Taxonomia FinOps aplicada correctamente."
