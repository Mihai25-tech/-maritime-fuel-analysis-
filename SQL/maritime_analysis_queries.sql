-- Maritime Fuel Efficiency Analysis - SQL Script
-- Project by Mykhailo Busniak
-- Data Analyst Portfolio Project

-- =====================================================
-- PART 1: CREATE DATABASE SCHEMA
-- =====================================================

-- Create main voyages table
CREATE TABLE IF NOT EXISTS voyages (
    voyage_id VARCHAR(10) PRIMARY KEY,
    vessel_name VARCHAR(100),
    vessel_type VARCHAR(50),
    departure_port VARCHAR(100),
    arrival_port VARCHAR(100),
    departure_date DATE,
    arrival_date DATE,
    voyage_duration_days DECIMAL(10,2),
    port_days DECIMAL(10,2),
    cargo_type VARCHAR(50),
    cargo_weight_mt DECIMAL(10,2),
    cargo_utilization_pct DECIMAL(5,2),
    distance_nm DECIMAL(10,2),
    avg_speed_knots DECIMAL(5,2),
    weather_condition VARCHAR(20),
    total_fuel_consumed_mt DECIMAL(10,2),
    daily_fuel_consumption_mt DECIMAL(10,2),
    fuel_per_nm_mt DECIMAL(10,4),
    fuel_per_ton_nm_g DECIMAL(10,4),
    fuel_type VARCHAR(20),
    fuel_price_usd_per_mt DECIMAL(10,2),
    total_fuel_cost_usd DECIMAL(15,2),
    avg_engine_rpm DECIMAL(5,2),
    avg_engine_load_pct DECIMAL(5,2),
    exhaust_temp_celsius DECIMAL(5,2),
    fuel_temp_celsius DECIMAL(5,2),
    cooling_water_temp_celsius DECIMAL(5,2),
    month INTEGER,
    quarter INTEGER,
    season VARCHAR(10),
    efficiency_score DECIMAL(10,2),
    high_efficiency BOOLEAN,
    low_efficiency BOOLEAN,
    year INTEGER
);

-- =====================================================
-- PART 2: KEY PERFORMANCE INDICATORS (KPIs)
-- =====================================================

-- KPI 1: Overall Fleet Performance
SELECT 
    COUNT(voyage_id) as total_voyages,
    ROUND(SUM(total_fuel_consumed_mt), 2) as total_fuel_mt,
    ROUND(SUM(total_fuel_cost_usd), 2) as total_fuel_cost_usd,
    ROUND(AVG(daily_fuel_consumption_mt), 2) as avg_daily_consumption_mt,
    ROUND(AVG(fuel_per_ton_nm_g), 4) as avg_fuel_efficiency_g_per_ton_nm,
    ROUND(SUM(distance_nm), 2) as total_distance_nm,
    ROUND(SUM(cargo_weight_mt), 2) as total_cargo_mt
FROM voyages;

-- KPI 2: Monthly Performance Trends
SELECT 
    month,
    COUNT(voyage_id) as voyages_count,
    ROUND(AVG(fuel_per_ton_nm_g), 4) as avg_efficiency,
    ROUND(AVG(daily_fuel_consumption_mt), 2) as avg_daily_consumption,
    ROUND(SUM(total_fuel_cost_usd), 2) as total_cost
FROM voyages
GROUP BY month
ORDER BY month;

-- KPI 3: Weather Impact Analysis
SELECT 
    weather_condition,
    COUNT(voyage_id) as voyages_count,
    ROUND(AVG(fuel_per_ton_nm_g), 4) as avg_fuel_efficiency,
    ROUND(AVG(daily_fuel_consumption_mt), 2) as avg_daily_consumption,
    ROUND(AVG(avg_speed_knots), 2) as avg_speed
FROM voyages
GROUP BY weather_condition
ORDER BY avg_fuel_efficiency;

-- =====================================================
-- PART 3: EFFICIENCY ANALYSIS
-- =====================================================

-- Analysis 1: Top 5 Most Efficient Voyages
SELECT 
    voyage_id,
    departure_port,
    arrival_port,
    cargo_type,
    ROUND(fuel_per_ton_nm_g, 4) as fuel_efficiency,
    weather_condition,
    ROUND(avg_speed_knots, 2) as speed,
    ROUND(cargo_utilization_pct, 2) as cargo_utilization
FROM voyages
ORDER BY fuel_per_ton_nm_g ASC
LIMIT 5;

-- Analysis 2: Top 5 Least Efficient Voyages
SELECT 
    voyage_id,
    departure_port,
    arrival_port,
    cargo_type,
    ROUND(fuel_per_ton_nm_g, 4) as fuel_efficiency,
    weather_condition,
    ROUND(avg_speed_knots, 2) as speed,
    ROUND(cargo_utilization_pct, 2) as cargo_utilization
FROM voyages
ORDER BY fuel_per_ton_nm_g DESC
LIMIT 5;

-- Analysis 3: Route Performance Comparison
SELECT 
    departure_port,
    arrival_port,
    COUNT(voyage_id) as voyages_count,
    ROUND(AVG(fuel_per_ton_nm_g), 4) as avg_efficiency,
    ROUND(AVG(total_fuel_cost_usd), 2) as avg_voyage_cost,
    ROUND(AVG(distance_nm), 2) as avg_distance
FROM voyages
GROUP BY departure_port, arrival_port
HAVING COUNT(voyage_id) >= 2
ORDER BY avg_efficiency;

-- =====================================================
-- PART 4: OPTIMIZATION OPPORTUNITIES
-- =====================================================

-- Opportunity 1: Speed Optimization Analysis
SELECT 
    CASE 
        WHEN avg_speed_knots < 13.5 THEN 'Slow (< 13.5 knots)'
        WHEN avg_speed_knots BETWEEN 13.5 AND 14.0 THEN 'Optimal (13.5-14.0 knots)'
        ELSE 'Fast (> 14.0 knots)'
    END as speed_category,
    COUNT(voyage_id) as voyages_count,
    ROUND(AVG(fuel_per_ton_nm_g), 4) as avg_efficiency,
    ROUND(AVG(daily_fuel_consumption_mt), 2) as avg_daily_consumption
FROM voyages
GROUP BY speed_category
ORDER BY avg_efficiency;

-- Opportunity 2: Cargo Utilization Impact
SELECT 
    CASE 
        WHEN cargo_utilization_pct < 85 THEN 'Low (< 85%)'
        WHEN cargo_utilization_pct BETWEEN 85 AND 92 THEN 'Medium (85-92%)'
        ELSE 'High (> 92%)'
    END as utilization_category,
    COUNT(voyage_id) as voyages_count,
    ROUND(AVG(fuel_per_ton_nm_g), 4) as avg_efficiency,
    ROUND(AVG(cargo_utilization_pct), 2) as avg_utilization
FROM voyages
GROUP BY utilization_category
ORDER BY avg_utilization;

-- Opportunity 3: Seasonal Analysis
SELECT 
    season,
    COUNT(voyage_id) as voyages_count,
    ROUND(AVG(fuel_per_ton_nm_g), 4) as avg_efficiency,
    ROUND(AVG(daily_fuel_consumption_mt), 2) as avg_daily_consumption,
    ROUND(SUM(total_fuel_cost_usd), 2) as total_cost
FROM voyages
GROUP BY season
ORDER BY avg_efficiency;

-- =====================================================
-- PART 5: COST SAVINGS ANALYSIS
-- =====================================================

-- Calculate potential savings if all voyages matched best efficiency
WITH efficiency_benchmark AS (
    SELECT 
        MIN(fuel_per_ton_nm_g) as best_efficiency,
        AVG(fuel_per_ton_nm_g) as avg_efficiency
    FROM voyages
)
SELECT 
    COUNT(v.voyage_id) as total_voyages,
    ROUND(SUM(v.total_fuel_consumed_mt), 2) as actual_fuel_consumed_mt,
    ROUND(SUM(v.total_fuel_cost_usd), 2) as actual_fuel_cost_usd,
    ROUND(SUM(v.cargo_weight_mt * v.distance_nm * eb.best_efficiency / 1000), 2) as optimized_fuel_consumed_mt,
    ROUND(SUM(v.cargo_weight_mt * v.distance_nm * eb.best_efficiency / 1000) * 
          AVG(v.fuel_price_usd_per_mt), 2) as optimized_fuel_cost_usd,
    ROUND(SUM(v.total_fuel_consumed_mt) - 
          SUM(v.cargo_weight_mt * v.distance_nm * eb.best_efficiency / 1000), 2) as potential_fuel_savings_mt,
    ROUND(SUM(v.total_fuel_cost_usd) - 
          (SUM(v.cargo_weight_mt * v.distance_nm * eb.best_efficiency / 1000) * 
           AVG(v.fuel_price_usd_per_mt)), 2) as potential_cost_savings_usd,
    ROUND((SUM(v.total_fuel_cost_usd) - 
           (SUM(v.cargo_weight_mt * v.distance_nm * eb.best_efficiency / 1000) * 
            AVG(v.fuel_price_usd_per_mt))) / 
          SUM(v.total_fuel_cost_usd) * 100, 2) as savings_percentage
FROM voyages v, efficiency_benchmark eb;

-- =====================================================
-- PART 6: CORRELATION ANALYSIS
-- =====================================================

-- Analyze relationship between speed and fuel consumption
SELECT 
    voyage_id,
    ROUND(avg_speed_knots, 2) as speed,
    ROUND(daily_fuel_consumption_mt, 2) as daily_consumption,
    weather_condition,
    ROUND(cargo_utilization_pct, 2) as cargo_pct
FROM voyages
ORDER BY avg_speed_knots;

-- Analyze engine load vs efficiency
SELECT 
    CASE 
        WHEN avg_engine_load_pct < 80 THEN 'Low Load (< 80%)'
        WHEN avg_engine_load_pct BETWEEN 80 AND 85 THEN 'Optimal (80-85%)'
        ELSE 'High Load (> 85%)'
    END as engine_load_category,
    COUNT(voyage_id) as voyages_count,
    ROUND(AVG(fuel_per_ton_nm_g), 4) as avg_efficiency,
    ROUND(AVG(avg_engine_load_pct), 2) as avg_load_pct
FROM voyages
GROUP BY engine_load_category
ORDER BY avg_efficiency;

-- =====================================================
-- PART 7: EXECUTIVE SUMMARY QUERY
-- =====================================================

-- Complete overview for dashboard
SELECT 
    'Total Voyages' as metric,
    CAST(COUNT(voyage_id) AS VARCHAR) as value
FROM voyages
UNION ALL
SELECT 
    'Total Fuel Consumed (MT)',
    CAST(ROUND(SUM(total_fuel_consumed_mt), 2) AS VARCHAR)
FROM voyages
UNION ALL
SELECT 
    'Total Fuel Cost (USD)',
    '$' || CAST(ROUND(SUM(total_fuel_cost_usd), 2) AS VARCHAR)
FROM voyages
UNION ALL
SELECT 
    'Average Fuel Efficiency (g/ton-nm)',
    CAST(ROUND(AVG(fuel_per_ton_nm_g), 4) AS VARCHAR)
FROM voyages
UNION ALL
SELECT 
    'Best Efficiency (g/ton-nm)',
    CAST(ROUND(MIN(fuel_per_ton_nm_g), 4) AS VARCHAR)
FROM voyages
UNION ALL
SELECT 
    'Total Distance Sailed (NM)',
    CAST(ROUND(SUM(distance_nm), 2) AS VARCHAR)
FROM voyages
UNION ALL
SELECT 
    'Total Cargo Transported (MT)',
    CAST(ROUND(SUM(cargo_weight_mt), 2) AS VARCHAR)
FROM voyages;

-- =====================================================
-- END OF SQL QUERIES
-- =====================================================
