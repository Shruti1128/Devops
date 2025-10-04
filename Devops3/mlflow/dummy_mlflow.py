import mlflow, random

def run_experiment():
    mlflow.set_experiment("devops_dummy_experiment")
    with mlflow.start_run():
        x = random.random()
        y = 2 * x + random.random() * 0.1
        mlflow.log_param("multiplier", 2)
        mlflow.log_metric("x", x)
        mlflow.log_metric("y", y)
        mlflow.log_artifact(__file__)
        print("Logged dummy experiment to MLflow")

if __name__ == '__main__':
    run_experiment()
