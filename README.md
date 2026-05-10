# 📱 Google Play Store Data Analysis

> An end-to-end data analysis project exploring trends, ratings, installs, and app categories on the Google Play Store — using Python, SQL, and Power BI.

---

## 📌 Project Overview

This project performs a comprehensive analysis of the Google Play Store dataset to uncover insights about app distribution, user ratings, install patterns, and category trends. The goal is to help developers and product teams make data-driven decisions when launching or improving Android apps.

**Key Questions Answered:**
- Which app categories dominate the Play Store?
- What factors influence higher user ratings?
- How are installs distributed across free vs paid apps?
- Which categories have the most engaged users (reviews)?
- How has app publishing grown over the years?

---

## 📊 Key Insights

| Insight | Finding |
|---|---|
| 🏆 Top category | Family (375 apps) leads all categories |
| ⭐ Highest rated | Game & Family categories avg 4.1★ |
| 💰 Free vs Paid | 83.6% of apps are free |
| 📥 Most installs | Game category dominates total installs |
| 📈 Growth trend | 6.3× increase in new apps from 2010 to 2016 |
| 💬 Most reviews | Games receive significantly more user reviews |

---

## 🗂️ Repository Structure

```
Google_play_store/
│
├── 📁 Data/                  # Raw and cleaned dataset (CSV)
├── 📁 Notebook/              # Python EDA and analysis (Jupyter Notebooks)
├── 📁 SQl_Queries/           # SQL scripts for data exploration
├── 📁 Dashboard/             # Power BI .pbix dashboard file
├── 📁 Screenshort/           # Dashboard screenshots
└── README.md
```

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| **Python (Pandas,Numpy)** | Data cleaning, EDA, visualization |
| **SQL** | Data querying and aggregation |
| **Power BI** | Interactive dashboard and reporting |
| **Jupyter Notebook** | Analysis and documentation |

---

## 📷 Dashboard Preview

![Google Play Store Dashboard](https://raw.githubusercontent.com/Divyakonnur25/Google_play_store/main/Screenshort/googleplaystore_analysis.png)

> Built in Power BI — includes KPI cards, bar charts, donut chart, treemap, scatter plot, and interactive filters by category, type, year, and content rating.

---

## 📂 Dataset

- **Source:** [Kaggle — Google Play Store Apps](https://www.kaggle.com/datasets/lava18/google-play-store-apps)
- **Records:** ~10,000 apps
- **Fields:** App name, Category, Rating, Reviews, Size, Installs, Type (Free/Paid), Price, Content Rating, Genres, Last Updated, Current Version, Android Version

---

## 🔍 Analysis Performed

### Python (EDA)
- Handled missing values and data type inconsistencies
- Cleaned `Installs`, `Price`, and `Size` columns for numeric analysis
- Visualized distributions, correlations, and category-level comparisons

### SQL
- Aggregated total installs, average ratings by category
- Filtered top-performing apps per category
- Compared free vs paid app metrics

### Power BI Dashboard
- 5 KPI summary cards (Total Apps, Installs, Avg Rating, Reviews, Avg Size)
- Top 5 categories by app count (bar chart)
- Free vs Paid distribution (donut chart)
- Reviews vs Rating analysis (scatter plot)
- Top installs by category (treemap)
- Top rated apps by category (bar chart)
- Interactive slicers: Category, Type, Year, Rating Category, Content Rating

---

## 💡 Recommendations

Based on the analysis:

1. **Target the Family or Game category** — highest install volumes and user engagement
2. **Launch as a free app** — 83.6% of apps are free; monetize via in-app purchases
3. **Focus on quality** — apps with 4.0+ ratings receive disproportionately more installs
4. **Optimize app size** — avg size is 12.3 MB; lightweight apps tend to have higher install rates

---

## 🚀 How to Run

**Python Notebook:**
```bash
pip install pandas matplotlib seaborn jupyter
jupyter notebook Notebook/analysis.ipynb
```

**SQL Queries:**
- Open any SQL client (MySQL Workbench, DBeaver, etc.)
- Load the dataset from the `Data/` folder
- Run scripts from `SQl_Queries/`

**Power BI Dashboard:**
- Open `Dashboard/*.pbix` in Power BI Desktop (free download from Microsoft)

---

## 👩‍💻 Author

**Divya Konnur**
- 🔗 [GitHub](https://github.com/Divyakonnur25)
- 💼 [LinkedIn]([https://www.linkedin.com/in/divyakonnur25](https://www.linkedin.com/in/divya-konnur-4982a3345?utm_source=share_via&utm_content=profile&utm_medium=member_android)) 

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

---

*If you found this project helpful, please consider giving it a ⭐ — it helps others discover it!*
