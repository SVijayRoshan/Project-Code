from pyspark.sql.functions import col, sum, avg, count

def clean_data(df):
    """
    Performs basic data cleaning (e.g., dropping nulls).
    """
    print("Cleaning data...")
    # Drop rows with null values in critical columns
    cleaned_df = df.dropna(subset=["transaction_id", "amount", "customer_id"])
    return cleaned_df

def calculate_sales_by_category(df):
    """
    Aggregates total sales amount by product category.
    """
    print("Calculating total sales by category...")
    category_sales_df = df.groupBy("product_category") \
                          .agg(sum("amount").alias("total_sales"),
                               count("transaction_id").alias("transaction_count")) \
                          .orderBy(col("total_sales").desc())
    return category_sales_df

def calculate_sales_by_region(df):
    """
    Aggregates total sales and average transaction amount by region.
    """
    print("Calculating sales metrics by region...")
    # Using Spark SQL for this transformation
    df.createOrReplaceTempView("sales_data")
    
    query = """
        SELECT 
            region, 
            SUM(amount) as total_regional_sales,
            AVG(amount) as avg_transaction_amount
        FROM sales_data
        GROUP BY region
        ORDER BY total_regional_sales DESC
    """
    
    region_sales_df = df.sparkSession.sql(query)
    return region_sales_df
