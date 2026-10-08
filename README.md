# Ontario_Wildfire_Analysis

An analysis of Ontario's Fire Disturbance Point data (MNRF): 63,767 fires from 1976 to 2022. It looks at fire size, trends in size and frequency over time, where fires happen, what causes them, and where large lightning-caused fires cluster (k-means and DBSCAN). It also has an interactive map of fires over 40 hectares.

**View the report:** https://mikaelsyed.github.io/Ontario_Wildfire_Analysis/

### Files

| File | What it is |
|---|---|
| `Ontario_Wildfire_Analysis_RMD.Rmd` | The analysis. Knit it in RStudio to rebuild `index.html`. |
| `Fire_Disturbance_Point.csv` | Fire points from the Ontario Ministry of Natural Resources and Forestry |
| `data/` | Ontario outline and Great Lakes from Natural Earth (public domain), plus the script that prepared them |
| `assets/` | Report theme matching [mikaelsyed.com](https://mikaelsyed.com) |
