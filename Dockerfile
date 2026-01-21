FROM python:3.11-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends build-essential libpq-dev gcc git curl \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /usr/app

# Install dbt and adapter
COPY requirements.txt /usr/app/requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

COPY . /usr/app

ENV PATH="/root/.local/bin:${PATH}"

ENTRYPOINT ["bash","-c","tail -f /dev/null"]
