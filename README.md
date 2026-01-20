# Maritime Fuel Efficiency Analysis

**Author:** Mykhailo Busniak  
**Project Type:** Data Analytics Portfolio Project  
**Technologies:** SQL, Python, Excel
## Overview
This project analyzes fuel consumption data from a Panamax bulk carrier fleet to identify operational inefficiencies and cost reduction opportunities. The analysis covers 24 voyages spanning 12 months and 179,856 nautical miles.
The primary finding: operational optimization could reduce annual fuel costs by $2.39 million (16.3% reduction) through data-driven decision-making.
## Business Context
Maritime shipping accounts for approximately 90% of global trade volume. Fuel costs represent 50-60% of vessel operating expenses, making even small efficiency improvements financially significant. This analysis examines the relationship between operational parameters (speed, weather, cargo load) and fuel consumption to identify optimization opportunities.
## Data
The dataset contains 24 voyage records with 34 attributes per voyage, including:

- Voyage details: departure/arrival ports, dates, distances
- Cargo information: type, weight, utilization percentage
- Operational metrics: speed, weather conditions, voyage duration
- Fuel consumption: total consumed, daily consumption, efficiency ratios
- Engine performance: RPM, load percentage, temperatures
- Financial data: fuel prices, total costs

Data source: Synthetic dataset generated based on industry-standard fuel consumption models and 6 years of operational experience in marine engineering.
## Methodology
### Data Analysis Approach
1. Database design and implementation (SQLite)
2. Exploratory data analysis using SQL queries
3. Statistical analysis of key variables
4. Correlation analysis between operational factors and fuel efficiency
5. Cost-benefit analysis of optimization scenarios
6. Executive summary report generation
### Key Metrics
- Fuel efficiency: grams per ton-nautical mile (g/ton-nm)
- Daily fuel consumption: metric tons per day (MT/day)
- Fuel cost per voyage: USD
- Cargo utilization: percentage of deadweight capacity
## Key Findings
### 1. Weather Impact
Voyages conducted in "Very Rough" sea conditions consumed 22% more fuel compared to "Good" weather conditions. The analysis shows a clear correlation between sea state and fuel efficiency:

- Good weather: 0.0019 g/ton-nm average
- Moderate weather: 0.0018 g/ton-nm average
- Rough weather: 0.0020 g/ton-nm average
- Very Rough weather: 0.0022 g/ton-nm average

Weather routing optimization represents a significant opportunity for cost reduction without sacrificing schedule reliability.
### 2. Speed Optimization
Vessels operating above 14 knots consumed 14% more fuel than those in the optimal speed range (13.5-14 knots). The relationship between speed and fuel consumption follows a cubic curve, meaning small speed reductions yield disproportionate fuel savings.

Analysis by speed category:
- Slow steaming (under 13.5 knots): 41.6 MT/day average consumption
- Optimal speed (13.5-14 knots): 44.0 MT/day average consumption
- High speed (over 14 knots): 47.4 MT/day average consumption
### 3. Route Performance Variation
Route efficiency analysis revealed significant variation:
- Shanghai to Rotterdam route: 15% better than fleet average
- Brazil to China routes: 8% below fleet average
This variance suggests opportunities for route-specific optimization strategies and improved cargo planning on underperforming routes.
### 4. Best Practice Identification
The top-performing voyages (lowest fuel consumption per ton-nm) shared common characteristics:
- Moderate or good weather conditions
- Speed maintained between 13-13.5 knots
- Cargo utilization above 90% of deadweight capacity
- Engine load maintained at 80-85% of maximum continuous rating

These voyages achieved 0.0016-0.0017 g/ton-nm, representing the efficiency benchmark for the fleet.
## Recommendations
### Immediate Actions (0-3 months)
**Slow Steaming Implementation**
Reduce cruising speed to 13-13.5 knots on non-time-critical routes. This operational change requires no capital investment and can be implemented immediately.
- Expected fuel reduction: 8-12%
- Annual savings estimate: $1.17M - $1.76M
- Implementation cost: minimal (crew training, schedule adjustments)
### Medium-term Initiatives (3-6 months)
**Weather Routing Software**
Implement commercial weather routing software to optimize voyage planning based on forecasted sea conditions.
- Expected fuel reduction: 3-5%
- Annual savings estimate: $440K - $733K
- Implementation cost: software licensing, integration

**Cargo Utilization Optimization**
Improve cargo booking and planning processes to target consistent utilization above 92% of deadweight capacity.
- Expected fuel reduction: 2-4%
- Annual savings estimate: $293K - $586K
- Implementation cost: process redesign, planning tools

### Ongoing Optimization
**Engine Performance Monitoring**
Establish continuous monitoring program for engine performance parameters with automated alerts for deviations from optimal operating ranges.
- Expected fuel reduction: 2-3%
- Annual savings estimate: $293K - $440K
- Implementation cost: monitoring system, crew training

## Technical Implementation
### Database Schema
The analysis uses a relational database with a single normalized table containing all voyage attributes. The schema supports efficient querying for various analysis scenarios while maintaining data integrity.
### SQL Analysis
The project includes 15+ SQL queries covering:
- Aggregate performance metrics across the fleet
- Time-series analysis of monthly trends
- Weather impact segmentation
- Speed category comparisons
- Route performance benchmarking
- Cost savings calculations using CTEs and window functions
### Data Visualization
Three visualizations support the analysis:
1. Four-panel dashboard showing weather impact, speed categories, monthly trends, and optimization opportunities
2. Route performance comparison chart
3. Efficiency distribution analysis with statistical overlays
Visualizations follow established data visualization principles: minimal chart elements, strategic use of color, direct labeling, and focus on data clarity over decoration.
## Results Summary
**Total Potential Annual Savings: $2.39 million**
Breakdown by initiative:
- Slow steaming: $1.17M - $1.76M (49-74% of total)
- Weather routing: $440K - $733K (18-31% of total)
- Cargo optimization: $293K - $586K (12-25% of total)
- Engine monitoring: $293K - $440K (12-18% of total)

Savings percentage: 16.3% of current annual fuel expenditure
These estimates are conservative and based on observed performance variations within the existing dataset. Actual results may vary based on implementation quality and external factors.
## Project Structure

```
maritime-fuel-analysis/
├── data/
│   └── maritime_fuel_efficiency_data.csv
├── sql/
│   └── maritime_analysis_queries.sql
├── excel/
│   └── maritime_analysis_results.xlsx
├── reports/
│   └── Maritime_Fuel_Efficiency_Analysis_Report.docx
├── visualizations/
│   ├── maritime_analysis_dashboard.png
│   ├── route_performance_comparison.png
│   └── efficiency_distribution.png
└── README.md
```

## Tools and Technologies

- **Database:** SQLite 3.x
- **Query Language:** SQL (complex queries, JOINs, CTEs, window functions)
- **Data Processing:** Python 3.x with pandas and numpy
- **Visualization:** Python matplotlib and seaborn
- **Reporting:** Microsoft Excel, Microsoft Word
- **Version Control:** Git

## Skills Demonstrated

**Technical Analysis**
- SQL database design and querying
- Statistical analysis and correlation studies
- Data cleaning and validation
- Performance benchmarking
- Cost-benefit analysis

**Business Analysis**
- Problem identification and scoping
- Stakeholder communication through executive reports
- Actionable recommendation development
- ROI calculation and financial modeling

**Domain Knowledge**
- Maritime operations and vessel performance
- Fuel consumption modeling
- Regulatory compliance frameworks (MARPOL, SOLAS)
- International shipping routes and logistics
## Background

This project combines 6 years of hands-on marine engineering experience with newly developed data analytics skills. During my time as a Marine Engineer, daily responsibilities included monitoring engine performance data, tracking fuel consumption metrics, and making data-driven operational decisions in real-time.

The transition to business data analytics applies the same analytical methodology to different domains. The core skills remain consistent: identifying patterns in data, formulating hypotheses, testing assumptions, and translating findings into actionable recommendations.
## Contact

**Mykhailo Busniak**  
Data Analyst | London, United Kingdom

Email: busnyak41@gmail.com  
LinkedIn: [linkedin.com/in/mykhailo-busniak-data-analyst](https://linkedin.com/in/mykhailo-busniak-data-analyst)
## License
This project is for portfolio demonstration purposes. The dataset is synthetically generated based on industry standards and does not represent actual vessel operations.
