import os
from src.utils import create_spark_session
from src.ingestion import ingest_csv_data
from src.transformations import clean_data, calculate_sales_by_category, calculate_sales_by_region
from src.storage import write_data

def main():
    # 1. Initialize Spark Session
    spark = create_spark_session("EndToEndPySparkPipeline")

    # Define paths
    base_dir = os.path.dirname(os.path.abspath(__file__))
    input_path = os.path.join(base_dir, "data", "input", "sales_data.csv")
    output_path_category = os.path.join(base_dir, "data", "output", "sales_by_category")
    output_path_region = os.path.join(base_dir, "data", "output", "sales_by_region")

    try:
        # 2. Data Ingestion
        print("\n--- PHASE 1: DATA INGESTION ---")
        raw_df = ingest_csv_data(spark, input_path)
        raw_df.show(5)

        # 3. Data Transformation & Processing
        print("\n--- PHASE 2: DATA TRANSFORMATION ---")
        # Clean Data
        clean_df = clean_data(raw_df)

        # Transformation 1: Sales by Category (DataFrame API)
        category_df = calculate_sales_by_category(clean_df)
        print("Sales by Category:")
        category_df.show()

        # Transformation 2: Sales by Region (Spark SQL)
        region_df = calculate_sales_by_region(clean_df)
        print("Sales by Region:")
        region_df.show()

        # 4. Data Storage / Persistence
        print("\n--- PHASE 3: DATA STORAGE ---")
        # Save as Parquet (standard columnar format for big data)
        write_data(category_df, output_path_category, format="parquet")
        
        # Save as CSV for easy viewing
        write_data(region_df, output_path_region, format="csv")

        print("\nPipeline executed successfully!")

    except Exception as e:
        print(f"\nPipeline failed with error: {e}")
    finally:
        # Stop Spark Session to release resources
        spark.stop()
        print("SparkSession stopped.")

if __name__ == "__main__":
    main()
