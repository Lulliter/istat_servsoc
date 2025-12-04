#!/bin/bash
# ============================================================================
# ISTAT Social Services Data Extraction Script
# ============================================================================
# Extracts social services spending data for a specific Italian region/province
# from the ISTAT bulk download file.
#
# Usage: bash extract_region.sh INPUT_DIR OUTPUT_DIR REGION_CODE [OUTPUT_NAME]
#
# Arguments:
#   INPUT_DIR    - Directory containing BL_DCIS_SPESESERSOC1.zip
#   OUTPUT_DIR   - Directory where to save extracted CSV
#   REGION_CODE  - ISTAT region code (e.g., ITC45, IT108, ITD52)
#   OUTPUT_NAME  - Optional name for output file (default: REGION_CODE)
#
# Examples:
#   bash extract_region.sh . extracted_data ITC45 Milano
#   bash extract_region.sh . extracted_data IT108 MonzaBrianza
#   bash extract_region.sh . extracted_data ITD52 Parma
#
# Common region codes:
#   LOMBARDIA:
#   ITC41 = Varese
#   ITC42 = Como
#   ITC43 = Lecco
#   ITC44 = Sondrio
#   ITC45 = Milano
#   IT108 = Monza e Brianza (uses different code format)
#   ITC46 = Bergamo
#   ITC47 = Brescia
#   ITC48 = Pavia
#   ITC49 = Lodi
#   ITC4A = Cremona
#   ITC4B = Mantova
#
#   EMILIA-ROMAGNA:
#   ITD51 = Piacenza
#   ITD52 = Parma
#   ITD53 = Reggio Emilia
#   ITD54 = Modena
#   ITD55 = Bologna
#   ITD56 = Ferrara
#   ITD57 = Ravenna
#   ITD58 = Forlì-Cesena
#   ITD59 = Rimini
#
# ============================================================================

# Check arguments
if [ $# -lt 3 ]; then
    echo "Error: Missing required arguments"
    echo "Usage: bash extract_region.sh INPUT_DIR OUTPUT_DIR REGION_CODE [OUTPUT_NAME]"
    echo ""
    echo "Example:"
    echo "  bash extract_region.sh . extracted_data ITC45 Milano"
    exit 1
fi

# Parse arguments
INPUT_DIR="$1"
OUTPUT_DIR="$2"
REGION_CODE="$3"
OUTPUT_NAME="${4:-$REGION_CODE}"

# Expand tilde to home directory
INPUT_DIR="${INPUT_DIR/#\~/$HOME}"
OUTPUT_DIR="${OUTPUT_DIR/#\~/$HOME}"

# Construct file paths
ZIP_FILE="${INPUT_DIR}/BL_DCIS_SPESESERSOC1.zip"
OUTPUT_FILE="${OUTPUT_DIR}/servsoc_${OUTPUT_NAME}.csv"

echo ""
echo "========================================"
echo "ISTAT Data Extraction"
echo "========================================"
echo ""
echo "Input ZIP: $ZIP_FILE"
echo "Output CSV: $OUTPUT_FILE"
echo "Region code: $REGION_CODE"
echo ""

# Check if ZIP file exists
if [ ! -f "$ZIP_FILE" ]; then
    echo "Error: ZIP file not found at $ZIP_FILE"
    exit 1
fi

# Create output directory
mkdir -p "$OUTPUT_DIR"

# Extract header
echo "Extracting header..."
unzip -p "$ZIP_FILE" Cube288.csv | head -1 > "$OUTPUT_FILE"

# Extract and filter data
echo "Filtering data for region $REGION_CODE..."
echo "(This may take a few minutes)"
echo ""

unzip -p "$ZIP_FILE" Cube288.csv | grep "^A;${REGION_CODE};" >> "$OUTPUT_FILE"

# Calculate statistics
FILE_SIZE=$(du -h "$OUTPUT_FILE" | cut -f1)
ROW_COUNT=$(wc -l < "$OUTPUT_FILE" | tr -d ' ')
DATA_ROWS=$((ROW_COUNT - 1))

echo ""
echo "========================================"
echo "Extraction Complete!"
echo "========================================"
echo "Output file: $OUTPUT_FILE"
echo "File size: $FILE_SIZE"
echo "Data rows: $DATA_ROWS"
echo ""
