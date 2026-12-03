# Data analysis portfolio: INF304 Python for Data Analysis

Notebooks behind my portfolio case studies. Every project follows the same path:
**collect → clean → analyse → visualise**, with Python, pandas, NumPy, SQL, matplotlib, seaborn,
statsmodels and scikit-learn.

| # | Question | Data | Main skills | Notebook |
|---|---|---|---|---|
| 1 | Do Almaty exchange offices follow the National Bank, or does the National Bank follow them? | 31,644 hourly quotes from 144 offices, scraped from kurs.kz + NBK rates (XML) | web scraping, scheduled collection, cleaning log, `merge_asof`, time series, event study | [analysis.ipynb](01_fx_offices_vs_nbk/analysis.ipynb) |
| 2 | When and where is Beijing's air the dirtiest, and can we predict tomorrow's PM2.5? | 140,256 hourly rows × 18 columns, 4 stations, 2013–2017 (UCI) | groupby, pivot tables, resampling, rolling windows, OLS, Random Forest | [assignment4.ipynb](02_beijing_air_quality/assignment4.ipynb) |
| 3 | Does a bigger budget buy a bigger box office? | TMDB 5000: 4,803 movies × 20 + 4 columns (two CSV files) | merge, cleaning zeros, explode, stack/melt, matplotlib, seaborn | [assignment3.ipynb](03_tmdb_movies/assignment3.ipynb) |
| 4 | Can one analyst bring data from 7 different sources into one clean table? | CSV, JSON, Excel, XML, HTML, SQLite, Web API + 504 krisha.kz listings | `read_*`, `json_normalize`, SQL (CTE, JOIN, GROUP BY), requests, BeautifulSoup, regex | [data_collection.ipynb](04_multi_format_collection/data_collection.ipynb) |
| 5 | When did the tenge fall the most since 2010? | 4,391 daily USD/KZT rates, 2010–2026 (Yahoo Finance) | DatetimeIndex, `resample`, `shift`, `pct_change`, OHLC, rolling mean | [practice11.ipynb](05_tenge_story/practice11.ipynb) |
| 6 | Who had the best chance to survive the Titanic? | 891 passengers × 12 columns | missing values, duplicates, `map`/`replace`, `cut`/`qcut`, outliers, regex | [practice6.ipynb](06_titanic_cleaning/practice6.ipynb) |

Charts used on the website are in [`charts/`](charts).

## Data & ethics

| Project | Source and permission | Personal data? |
|---|---|---|
| 1 Exchange offices | Public rate pages of kurs.kz, collected once an hour (polite rate, no login); official NBK rates. KASE was **not** scraped because its terms forbid copying. | No. Offices are businesses; no people. Raw scraped files are not published here. |
| 2 Beijing air | UCI Machine Learning Repository, CC BY 4.0. | No. |
| 3 Movies | TMDB 5000 dataset (Kaggle), used for study. | Only public film credits (actors, directors). |
| 4 Multi-source | Course files (synthetic customers with `@example.kz` emails); frankfurter.dev public API; public krisha.kz listing pages, collected once for study. | Synthetic customers only. From krisha.kz no seller names or phone numbers were collected; raw files are not published. |
| 5 Tenge | Yahoo Finance via `yfinance`, for personal study. | No. The data is not redistributed. |
| 6 Titanic | Public teaching dataset. | Historical passenger list (1912), used as in every course. |

The notebooks were copied from my course work; the student ID was removed. The final
project is a team project: this folder contains only my part (see its first cell).
