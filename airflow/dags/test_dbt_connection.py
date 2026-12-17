import os
import subprocess

from airflow.sdk import dag, task
from airflow.hooks.base import BaseHook
import pendulum


@dag(
    dag_id="test_dbt_connection",
    schedule=None,
    start_date=pendulum.datetime(2026, 12, 17, tz="UTC"),
    catchup=False,
    tags=["dbt", "databricks", "test"],
)
def test_dbt_connection():

    @task
    def verify_dbt_connection():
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
                "debug",
                "--project-dir",
                "/opt/airflow/supply_chain_dbt",
                "--profiles-dir",
                "/home/airflow/.dbt",
            ],
            env=env,
            check=True,
        )

    verify_dbt_connection()


test_dbt_connection()