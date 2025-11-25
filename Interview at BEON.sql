-- Databricks notebook source
-- MAGIC %md
-- MAGIC # Imports

-- COMMAND ----------

-- MAGIC %python
-- MAGIC import pandas as pd
-- MAGIC
-- MAGIC from pyspark.sql import SparkSession
-- MAGIC from pyspark.sql.functions import *
-- MAGIC from pyspark.sql.types import *

-- COMMAND ----------

-- MAGIC %python
-- MAGIC temp_path_nyc_airlines = "/Workspace/Users/allan.rdata@gmail.com/nyc_airlines.csv"
-- MAGIC temp_path_nyc_airports = "/Workspace/Users/allan.rdata@gmail.com/nyc_airports.csv"
-- MAGIC temp_path_nyc_flights_fixed = "/Workspace/Users/allan.rdata@gmail.com/nyc_flights_fixed.csv"
-- MAGIC temp_path_nyc_planes = "/Workspace/Users/allan.rdata@gmail.com/nyc_planes.csv"
-- MAGIC temp_path_nyc_weather = "/Workspace/Users/allan.rdata@gmail.com/nyc_weather.csv"
-- MAGIC
-- MAGIC
-- MAGIC nyc_airports = spark.createDataFrame(pd.read_csv(temp_path_nyc_airports))
-- MAGIC nyc_airlines = spark.createDataFrame(pd.read_csv(temp_path_nyc_airlines))
-- MAGIC nyc_flights_fixed = spark.createDataFrame(pd.read_csv(temp_path_nyc_flights_fixed))
-- MAGIC nyc_planes = spark.createDataFrame(pd.read_csv(temp_path_nyc_planes))
-- MAGIC nyc_weather = spark.createDataFrame(pd.read_csv(temp_path_nyc_weather))
-- MAGIC
-- MAGIC nyc_airports.createOrReplaceTempView("nyc_airports")
-- MAGIC nyc_airlines.createOrReplaceTempView("nyc_airlines")
-- MAGIC nyc_flights_fixed.createOrReplaceTempView("nyc_flights_fixed")
-- MAGIC nyc_planes.createOrReplaceTempView("nyc_planes")
-- MAGIC nyc_weather.createOrReplaceTempView("nyc_weather")

-- COMMAND ----------

SELECT * FROM nyc_airports

-- COMMAND ----------

-- MAGIC %md
-- MAGIC # Questions

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## 1. Determine the number of distinct destinations connected to the airport.
-- MAGIC

-- COMMAND ----------

SELECT
  origin,
  COUNT(DISTINCT dest)
FROM nyc_flights_fixed
GROUP BY ALL

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## 2. Calculate the rounded average of distinct destinations for each day.
-- MAGIC

-- COMMAND ----------

SELECT
  origin,
  DATE_FORMAT(time_hour, 'yyyy-MM-dd') AS date,
  COUNT(DISTINCT dest),
  COUNT(dest) / COUNT(DISTINCT dest)

FROM nyc_flights_fixed

GROUP BY ALL

ORDER BY origin, date ASC

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## 9. Determine the most common plane manufacturer
-- MAGIC

-- COMMAND ----------

SELECT
  manufacturer, 
  COUNT(tailnum),
  COUNT(DISTINCT tailnum)
FROM nyc_planes
GROUP BY 1
ORDER BY 2 DESC

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## 10. Identify the most common plane model.

-- COMMAND ----------

SELECT
  model, 
  manufacturer,
  COUNT(tailnum),
  COUNT(DISTINCT tailnum)
FROM nyc_planes

GROUP BY 1,2
HAVING
  COUNT(tailnum) > 100
  
ORDER BY 3 DESC

-- COMMAND ----------

select * from nyc_planes