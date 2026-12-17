
import os
import subprocess

from airflow.sdk import dag, task
from airflow.hooks.base import BaseHook
from airflow.providers.databricks.operators.databricks import (
    DatabricksRunNowOperator,
)
import pendulum


@dag(
    dag_id="supply_chain_pipeline",
    description="Orchestration complète Supply Chain",
    schedule=None,
    start_date=pendulum.datetime(2026, 12, 16, tz="UTC"),
    catchup=False,
    tags=["supply-chain", "databricks", "dbt", "etl"],
)
def supply_chain_pipeline():

    run_databricks_etl = DatabricksRunNowOperator(
        task_id="run_bronze_silver",
        databricks_conn_id="databricks_default",
        job_id=709094771422100,
    )

    def execute_dbt(command):
        connection = BaseHook.get_connection("databricks_default")

        env = os.environ.copy()
        env["DATABRICKS_TOKEN"] = connection.password
        env["PATH"] = (
            "/home/airflow/dbt-venv/bin:"
            + env.get("PATH", "")
        )

        subprocess.run(
            [
                "dbt",
                command,
                "--project-dir",
                "/opt/airflow/supply_chain_dbt",
                "--profiles-dir",
                "/home/airflow/.dbt",
            ],
            env=env,
            check=True,
        )

    @task
    def run_dbt_build():
        execute_dbt("build")

    @task
    def run_dbt_test():
        execute_dbt("test")

    build = run_dbt_build()
    test = run_dbt_test()

    run_databricks_etl >> build >> test


supply_chain_pipeline()
