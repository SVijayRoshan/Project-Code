# PySpark End-to-End Data Pipeline Project

This project is inspired by the curriculum of the "PYSPARK End to End Developer Course". It demonstrates a complete data engineering pipeline using Apache Spark with Python (PySpark).

## Project Overview

The pipeline executes the following stages:
1. **Ingestion**: Reads raw sales data from a CSV file.
2. **Transformation (Pre-processing)**: Cleans the data by handling null values.
3. **Transformation (Aggregations)**: 
   - Uses PySpark **DataFrame API** to calculate total sales and transaction counts by product category.
   - Uses **Spark SQL** to calculate total and average sales by region.
4. **Storage**: Writes the processed data back to disk in both `parquet` (for performance) and `csv` (for human readability) formats.

## Project Structure

```text
pyspark_end_to_end_project/
│
├── data/                   # Data storage
│   ├── input/              # Raw data files (sales_data.csv)
│   └── output/             # Processed data written by Spark
│
├── src/                    # Source code modules
│   ├── __init__.py
│   ├── utils.py            # SparkSession creation and setup
│   ├── ingestion.py        # Data reading logic
│   ├── transformations.py  # DataFrame and Spark SQL logic
│   └── storage.py          # Data writing logic
│
├── main.py                 # Entry point to run the pipeline
├── requirements.txt        # Python dependencies
└── README.md               # Project documentation
```

## Setup Instructions

1. **Install Java (Prerequisite):** PySpark 3.4+ requires Java 17. 
   - **On Mac:** You can install it using Homebrew:
     ```bash
     brew install openjdk@17
     sudo ln -sfn /opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk /Library/Java/JavaVirtualMachines/openjdk-17.jdk
     ```
2. **Install Python Dependencies:**
   ```bash
   pip install -r requirements.txt
   ```

## Running the Pipeline

Execute the main script from the root of the project:

```bash
python main.py
```

## Expected Output

You will see console output showing:
- The initial schema and raw data sample.
- The results of the aggregated transformations (Sales by Category and Sales by Region).
- Logs indicating successful writes to the `data/output/` directory.

The `data/output` folder will contain new subfolders containing the processed partitioned files.
