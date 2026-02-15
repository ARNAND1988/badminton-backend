FROM python:3.11-alpine
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app /app/app
COPY wsgi.py /app/
CMD ["gunicorn", "-b", "0.0.0.0:8000", "wsgi:app"]
