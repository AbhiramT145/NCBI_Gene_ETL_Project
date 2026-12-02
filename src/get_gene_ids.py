import requests

from logger import logger


def get_gene_ids():

    try:

        logger.info("Starting gene ID extraction")


        url = "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esearch.fcgi"


        params = {

            "db": "gene",
            "term": "human[organism]",
            "retmax": 100,
            "retmode": "json"

        }


        response = requests.get(
            url,
            params=params,
            timeout=10
        )


        response.raise_for_status()


        data = response.json()


        gene_ids = data["esearchresult"]["idlist"]


        logger.info(
            f"Successfully extracted {len(gene_ids)} gene IDs"
        )


        return gene_ids


    except Exception as e:

        logger.error(
            f"Gene ID extraction failed: {e}"
        )

        raise