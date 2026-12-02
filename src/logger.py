import logging
import os

# Create logs directory if it doesn't exist
os.makedirs("logs", exist_ok=True)

# Create logger
logger = logging.getLogger("ncbi_etl")
logger.setLevel(logging.INFO)

# Prevent duplicate handlers
if logger.hasHandlers():
    logger.handlers.clear()

# Log format
formatter = logging.Formatter(
    "%(asctime)s | %(levelname)s | %(message)s"
)

# File handler
file_handler = logging.FileHandler("logs/etl.log")
file_handler.setLevel(logging.INFO)
file_handler.setFormatter(formatter)

# Console handler
console_handler = logging.StreamHandler()
console_handler.setLevel(logging.INFO)
console_handler.setFormatter(formatter)

# Add handlers
logger.addHandler(file_handler)
logger.addHandler(console_handler)