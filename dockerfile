# 1. Llamamos la imagen base de nuestro proyecto con el python 3.1 y su versión más ligera
FROM python:3.10-slim

# 2. Definimos directorio de trabajo dentro del contenedor
WORKDIR /app

# 3. Copiamos el archivo de requqerimientos e instalamos dependencias
COPY requirements.txt .
RUN pip install -r requirements.txt


# 4. Copiamos todos los archivos 
COPY . .

#5. Exponemos el puerto de trabajo
EXPOSE 8501

#6. El comando para ejeuctar la app
CMD ["streamlit", "run","app.py","--server.port=8501","--server.address=0.0.0.0"]
 