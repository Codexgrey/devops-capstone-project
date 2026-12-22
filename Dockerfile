# set base image
FROM python:3.9-slim

# establish working directory, install dependencies
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# copying app contents
COPY service/ ./service/

# switch to a non-root user
RUN useradd --uid 1000 theia && chown -R theia /app
USER theia

# run the service
EXPOSE 8080
CMD ["gunicorn", "--bind=0.0.0.0:8080", "--log-level=info", "service:app"]