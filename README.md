# ISTAT Social Services Data Analysis

  Analysis of ISTAT social services expenditure data for Italian provinces.

  ## Data Files

  This repository does NOT include the large data files. You need to download them separately:

  ### Required Data Files:
  - `BL_DCIS_SPESESERSOC1.zip` (382MB)
  - `BL_DCIS_SPESESERSOC1_DSD.xml` (8.3MB)

  ### Download Instructions:
  1. Visit [ISTAT I.Stat Database](http://dati.istat.it/)
  2. Navigate to Social Services → Expenditure (DCIS_SPESESERSOC1)
  3. Download the bulk data file
  4. Place the zip and XML files in the project root directory

  ## Usage

  1. Download the data files (see above)
  2. Run the extraction scripts in `extract_data.qmd`
  3. Extracted data will be saved to `extracted_data/` directory

  ## Project Structure
  - `extract_data.qmd` - Main analysis notebook
  - `extract_region.sh` - Shell script for extracting regional data
  - `istat_servsoc.Rproj` - R project file