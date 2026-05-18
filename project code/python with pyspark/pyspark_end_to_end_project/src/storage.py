def write_data(df, output_path, format="parquet"):
    """
    Writes a PySpark DataFrame to the specified output path.
    """
    try:
        print(f"Writing data to: {output_path} in {format} format...")
        df.write.format(format).mode("overwrite").save(output_path)
        print("Data written successfully.")
    except Exception as e:
        print(f"Error writing data: {e}")
        raise e
