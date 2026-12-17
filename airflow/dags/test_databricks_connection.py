
from airflow.sdk import dag, task
import pendulum


@dag(
    dag_id="test_databricks_connection",
    schedule=None,
    start_date=pendulum.datetime(2026, 12, 16, tz="UTC"),
    catchup=False,
    tags=["databricks", "test"],
)
def test_databricks_connection():

    @task
    def verify_connection():
        from airflow.providers.databricks.hooks.databricks import DatabricksHook

        hook = DatabricksHook(
            databricks_conn_id="databricks_default"
        )

        success, message = hook.test_connection()

        print(message)

        if not success:
            raise Exception(f"Databricks connection failed: {message}")

        print("Databricks connection validated successfully.")

    verify_connection()


test_databricks_connection()
