FROM python:3.12-slim
WORKDIR /app

# Package downloaded from Assured OSS by the build (see cloudbuild.yaml)
COPY wheels/ /tmp/wheels/
RUN pip install --no-cache-dir --no-index --find-links=/tmp/wheels urllib3==1.26.11

# Everything else from PyPI
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .
CMD ["python", "app.py"]
