import pandas as pd

from logger import logger



def transform_data(data):

    try:

        logger.info("Transformation started")


        genes = []


        for gene_id, gene_info in data.items():


            genes.append({

                "gene_id": int(gene_id),

                "symbol": gene_info.get("name"),

                "description": gene_info.get("description"),

                "chromosome": gene_info.get("chromosome")

            })


        df = pd.DataFrame(genes)


        logger.info(
            f"Transformation completed. Rows created: {len(df)}"
        )


        return df



    except Exception as e:


        logger.error(
            f"Transformation failed: {e}"
        )


        raise