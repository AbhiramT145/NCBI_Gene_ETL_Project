from sqlalchemy import create_engine

from logger import logger

from config import (
    DB_HOST,
    DB_PORT,
    DB_NAME,
    DB_USER,
    DB_PASSWORD
)



def load_data(df):

    try:

        logger.info("Loading started")


        engine = create_engine(
            f"postgresql+psycopg2://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}"
        )


        df.to_sql(
            "genes",
            engine,
            if_exists="replace",
            index=False
        )


        logger.info(
            f"Loading completed. Rows inserted: {len(df)}"
        )


    except Exception as e:

        logger.error(
            f"Loading failed: {e}"
        )

        raise