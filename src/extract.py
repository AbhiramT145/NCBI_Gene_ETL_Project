import requests
import json
import os

from get_gene_ids import get_gene_ids
from logger import logger


url = "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esummary.fcgi"



def extract_data():

    try:

        logger.info("Extraction started")


        gene_ids = get_gene_ids()


        all_genes = {}


        for gene_id in gene_ids:


            params = {

                "db": "gene",
                "id": gene_id,
                "retmode": "json"

            }


            response = requests.get(
                url,
                params=params,
                timeout=10
            )


            response.raise_for_status()


            data = response.json()


            gene_data = data["result"][gene_id]


            all_genes[gene_id] = gene_data



        os.makedirs("../data", exist_ok=True)


        with open(
            "../data/raw_gene_data.json",
            "w"
        ) as file:

            json.dump(
                all_genes,
                file,
                indent=4
            )


        logger.info(
            f"Extraction completed. Genes extracted: {len(all_genes)}"
        )


        return all_genes



    except Exception as e:


        logger.error(
            f"Extraction failed: {e}"
        )


        raise