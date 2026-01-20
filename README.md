# Maritime Fuel Efficiency Analysis

**Portfolio Project by Mykhailo Busniak**  
*Data Analyst | SQL • Python • Excel*

---

## 📊 Project Overview

This project analyzes fuel consumption efficiency for a Panamax bulk carrier fleet, identifying operational optimization opportunities that could save **$2.39 million annually (16.3% reduction)** through data-driven decision-making.

### Key Highlights
- **24 voyages** analyzed across 12 months (2024)
- **179,856 nautical miles** sailed
- **$14.66M** total fuel expenditure
- **16.3% potential cost savings** identified

---

## 🎯 Business Problem

Maritime shipping accounts for ~90% of global trade, with fuel costs representing 50-60% of vessel operating expenses. Small improvements in fuel efficiency can generate millions in annual savings while reducing environmental impact.

**Research Question:** What operational factors most significantly impact fuel efficiency, and what data-driven recommendations can optimize performance?

---

## 📁 Project Structure

```
maritime-fuel-analysis/
├── data/
│   └── maritime_fuel_efficiency_data.csv          # Raw voyage data (24 records)
├── sql/
│   └── maritime_analysis_queries.sql              # Analysis queries
├── database/
│   └── maritime_fuel_analysis.db                  # SQLite database
├── excel/
│   └── maritime_analysis_results.xlsx             # Query results for dashboard
├── reports/
│   └── Maritime_Fuel_Efficiency_Analysis_Report.docx  # Executive summary
├── scripts/
│   ├── generate_maritime_data.py                  # Data generation script
│   └── load_and_analyze.py                        # Data loading & analysis
└── README.md
```

---

## 🔧 Technologies Used

- **SQL (SQLite):** Data querying, aggregation, window functions, CTEs
- **Python:** pandas, numpy (data generation & processing)
- **Excel:** Pivot tables, dashboards, KPI visualization
- **Tools:** VS Code, Git, Jupyter Notebook

---

## 📈 Key Findings

### 1. Weather Impact Analysis
- Voyages in **'Very Rough'** conditions consumed **22% more fuel** than 'Good' weather
- Weather routing optimization could significantly reduce this penalty

### 2. Speed Optimization
- Vessels operating at **>14 knots** consumed **14% more fuel** than optimal speed (13.5-14 knots)
- Slow steaming offers immediate savings potential

### 3. Route Efficiency
- **Shanghai-Rotterdam** route: **15% better** than average efficiency
- **Brazil-China** routes: **8% below average**, indicating optimization opportunities

### 4. Best Practices
- Top 5 voyages achieved **0.0016-0.0017 g/ton-nm** through:
  - Moderate weather conditions
  - Optimal speed (13-13.5 knots)
  - High cargo utilization (>90%)

---

## 💡 Recommendations

| Action | Impact | Timeline | Annual Savings |
|--------|--------|----------|----------------|
| Slow steaming (13-13.5 knots) | 8-12% fuel reduction | Immediate | $1.17M - $1.76M |
| Weather routing software | 3-5% fuel reduction | 3 months | $440K - $733K |
| Cargo utilization optimization | 2-4% fuel reduction | 6 months | $293K - $586K |
| Engine performance monitoring | 2-3% fuel reduction | Ongoing | $293K - $440K |

**Total Potential Savings: $2.39M/year (16.3%)**

---

## 📊 SQL Analysis Highlights

### Key Performance Indicators
```sql
SELECT 
    COUNT(voyage_id) as total_voyages,
    ROUND(SUM(total_fuel_consumed_mt), 2) as total_fuel_mt,
    ROUND(AVG(fuel_per_ton_nm_g), 4) as avg_fuel_efficiency
FROM voyages;
```

### Weather Impact Analysis
```sql
SELECT 
    weather_condition,
    COUNT(voyage_id) as voyages,
    ROUND(AVG(fuel_per_ton_nm_g), 4) as avg_efficiency
FROM voyages
GROUP BY weather_condition
ORDER BY avg_efficiency;
```

### Cost Savings Calculation
```sql
WITH efficiency_benchmark AS (
    SELECT MIN(fuel_per_ton_nm_g) as best_efficiency
    FROM voyages
)
SELECT 
    ROUND(SUM(total_fuel_cost_usd) - 
          (SUM(cargo_weight_mt * distance_nm * best_efficiency / 1000) * 
           AVG(fuel_price_usd_per_mt)), 2) as potential_savings_usd
FROM voyages, efficiency_benchmark;
```

---

## 📊 Data Schema

### Voyages Table (34 columns)

**Voyage Information:**
- `voyage_id`, `vessel_name`, `departure_port`, `arrival_port`, `departure_date`, `arrival_date`

**Cargo Details:**
- `cargo_type`, `cargo_weight_mt`, `cargo_utilization_pct`

**Performance Metrics:**
- `distance_nm`, `avg_speed_knots`, `voyage_duration_days`

**Fuel Consumption:**
- `total_fuel_consumed_mt`, `daily_fuel_consumption_mt`, `fuel_per_nm_mt`, `fuel_per_ton_nm_g`

**Engine Performance:**
- `avg_engine_rpm`, `avg_engine_load_pct`, `exhaust_temp_celsius`, `fuel_temp_celsius`

**Financial:**
- `fuel_type`, `fuel_price_usd_per_mt`, `total_fuel_cost_usd`

**Analysis:**
- `weather_condition`, `efficiency_score`, `high_efficiency`, `low_efficiency`

---

## 🚀 How to Run This Project

### Prerequisites
```bash
# Python 3.8+
pip install pandas numpy openpyxl

# SQLite (usually pre-installed)
sqlite3 --version
```

### Steps

1. **Clone the repository**
```bash
git clone https://github.com/yourusername/maritime-fuel-analysis.git
cd maritime-fuel-analysis
```

2. **Generate data**
```bash
python scripts/generate_maritime_data.py
```

3. **Load into database and run analysis**
```bash
python scripts/load_and_analyze.py
```

4. **Explore SQL queries**
```bash
sqlite3 database/maritime_fuel_analysis.db
.read sql/maritime_analysis_queries.sql
```

5. **Open Excel dashboard**
```bash
open excel/maritime_analysis_results.xlsx
# Create pivot tables and charts from query results
```

---

## 📚 Methodology

### Data Generation
- Created **realistic synthetic dataset** based on:
  - 6 years of maritime engineering experience
  - Industry-standard fuel consumption formulas
  - Real-world operational constraints

### Variables Considered
- **Speed:** Cubic relationship with fuel consumption
- **Weather:** 1.0x to 1.25x multiplier
- **Cargo weight:** Linear impact on efficiency
- **Engine load:** Optimal range 80-85% MCR
- **Route distance:** Operational planning factor

### Analysis Techniques
- **Descriptive statistics:** Central tendency, variability
- **Comparative analysis:** Weather, speed, routes
- **Correlation analysis:** Speed vs consumption, load vs efficiency
- **Optimization modeling:** Best-case benchmarking
- **Cost-benefit analysis:** ROI calculations

---

## 🎓 Skills Demonstrated

### Technical Skills
- ✅ **SQL:** Complex queries, JOINs, window functions, CTEs, aggregations
- ✅ **Python:** Data manipulation (pandas), statistical analysis (numpy)
- ✅ **Excel:** Pivot tables, dashboard design, data visualization
- ✅ **Data Cleaning:** Handling missing values, outlier detection
- ✅ **Statistical Analysis:** Descriptive stats, correlation analysis

### Analytical Skills
- ✅ **Problem-solving:** Identifying efficiency drivers
- ✅ **Critical thinking:** Evaluating trade-offs (speed vs cost)
- ✅ **Business acumen:** Translating findings to financial impact
- ✅ **Communication:** Creating executive-ready reports

### Domain Expertise
- ✅ **Maritime operations:** 6 years hands-on experience
- ✅ **Performance monitoring:** Real-time KPI tracking
- ✅ **Regulatory compliance:** MARPOL, SOLAS standards
- ✅ **Predictive maintenance:** Data-driven decision making

---

## 📄 Deliverables

1. **SQL Database:** 24-voyage dataset with 34 attributes
2. **SQL Queries:** 15+ analysis queries covering KPIs, optimization, correlations
3. **Excel Workbook:** 8 sheets with query results, pivot tables, charts
4. **Executive Report:** 1-page DOCX with findings and recommendations
5. **Documentation:** This comprehensive README

---

## 🔮 Future Enhancements

- **Real-time dashboard:** Power BI or Tableau visualization
- **Predictive modeling:** Machine learning for fuel consumption forecasting
- **Route optimization:** Algorithm for optimal speed/route selection
- **API integration:** Live fuel price data
- **Expanded dataset:** Multi-vessel fleet comparison

---

## 📧 Contact

**Mykhailo Busniak**  
Data Analyst | Transitioning from Marine Engineering to Business Analytics

- **Email:** busnyak41@gmail.com
- **LinkedIn:** [linkedin.com/in/mykhailo-busniak-data-analyst](https://linkedin.com/in/mykhailo-busniak-data-analyst)
- **Location:** London, United Kingdom

---

## 📝 License

This project is for portfolio demonstration purposes. Data is synthetically generated based on industry standards and does not represent actual vessel operations.

---

## 🙏 Acknowledgments

- **Maritime domain knowledge:** 6 years as Marine Engineer on Panamax bulk carriers
- **Data analysis techniques:** DataCamp, Mode Analytics SQL courses
- **Inspiration:** Real-world fuel optimization challenges in maritime industry

---

**⭐ If you found this project interesting, please consider giving it a star!**
