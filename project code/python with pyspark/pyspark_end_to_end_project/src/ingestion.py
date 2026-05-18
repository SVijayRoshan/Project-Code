def ingest_csv_data(spark, file_path):
    """
    Reads a CSV file into a PySpark DataFrame.
    """
    try:
        print(f"Reading data from: {file_path}")
        df = spark.read.csv(
            file_path,
            header=True,
            inferSchema=True
        )
        print(f"Data read successfully. Row count: {df.count()}")
        return df
    except Exception as e:
        print(f"Error reading CSV file: {e}")
        raise e
