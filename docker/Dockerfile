# Imagen base ligera de Python para el simulador.
FROM python:3.11-slim

# Directorio de trabajo dentro del contenedor.
WORKDIR /app

# Permite visualizar los registros inmediatamente.
ENV PYTHONUNBUFFERED=1

# Evita generar archivos temporales de Python.
ENV PYTHONDONTWRITEBYTECODE=1

# Copia e instala las dependencias del proyecto.
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copia el simulador original entregado por el docente.
COPY app.py .
COPY load_generator.py .

# Puerto utilizado por la API Flask.
EXPOSE 5000

# Inicia la aplicacion transaccional.
CMD ["python", "app.py"]
