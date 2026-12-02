from extract import extract_data
from transform import transform_data
from load import load_data
from logger import logger


def main():
    try:
        logger.info("=" * 60)
        logger.info("NCBI Gene ETL Pipeline Started")
        logger.info("=" * 60)

        # Extract
        data = extract_data()

        # Transform
        df = transform_data(data)

        # Load
        load_data(df)

        logger.info("=" * 60)
        logger.info("NCBI Gene ETL Pipeline Completed Successfully")
        logger.info("=" * 60)

    except Exception as e:
        logger.exception(f"Pipeline failed: {e}")
        raise


if __name__ == "__main__":
    main()