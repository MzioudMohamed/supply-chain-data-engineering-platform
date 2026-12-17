
FROM apache/airflow:3.4.1

COPY requirements.txt /requirements.txt

RUN pip install --no-cache-dir \
    "apache-airflow==3.4.1" \
    -r /requirements.txt

# Dedicated virtual environment for dbt
RUN python -m venv /home/airflow/dbt-venv

RUN /home/airflow/dbt-venv/bin/pip install --no-cache-dir \
    "dbt-core==1.12.7" \
    "dbt-databricks==1.13.1"

ENV PATH="/home/airflow/dbt-venv/bin:${PATH}"