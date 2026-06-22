FROM python:3.10-slim

# Establecer el directorio de trabajo
WORKDIR /app

# Crear un usuario no root (requerido por Hugging Face)
RUN useradd -m -u 1000 user
USER user
ENV PATH="/home/user/.local/bin:$PATH"

# Copiar requerimientos e instalarlos
COPY --chown=user:user requirements.txt .
RUN pip install --no-cache-dir --user -r requirements.txt

# Copiar todo el código
COPY --chown=user:user . .

# Exponer el puerto 7860 (Obligatorio en Hugging Face Spaces)
EXPOSE 7860
ENV PORT=7860

# Comando para iniciar el servidor con timeout largo
CMD ["gunicorn", "-b", "0.0.0.0:7860", "--timeout", "120", "app:aplicacion"]
