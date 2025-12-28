FROM python:3.8-slim
WORKDIR /app/src/app
COPY . .
RUN pip install --no-cache-dir --editable .
ENV FLASK_APP=flaskr
ENV FLASK_ENV=development
ENV FLASK_RUN_HOST=0.0.0.0
ENV FLASK_RUN_PORT=5000
EXPOSE 5000
CMD ["flask", "run"]
