from pyspark.sql import SparkSession

def create_spark_session(app_name="PySpark_End_to_End_Project"):
    """
    Creates and returns a SparkSession.
    """
    try:
        spark = SparkSession.builder \
            .appName(app_name) \
            .master("local[*]") \
            .getOrCreate()
        
        # Set log level to reduce console output noise
        spark.sparkContext.setLogLevel("ERROR")
        
        print(f"SparkSession created successfully with App Name: {app_name}")
        return spark
    except Exception as e:
        print(f"Error creating SparkSession: {e}")
        raise e
