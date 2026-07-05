-- 发电效率：满负荷运转时间
select Type_of_Renewable_Energy as 能源类型, 
round(sum(Energy_Production_MWh) / sum(Installed_Capacity_MW), 2)as 利用小时数
from cleaned_data 
group by 能源类型
order by 利用小时数 desc;

-- 存储效率：存储效率越高，存储损耗越低
select Type_of_Renewable_Energy as 能源类型, round(avg(Storage_Efficiency_Percentage), 2)as 平均存储效率 
from cleaned_data
group by Type_of_Renewable_Energy 
order by 平均存储效率 desc;

-- 净投资额：项目实际承担的资金成本
select Type_of_Renewable_Energy as 能源类型, 
round((sum(Initial_Investment_USD) - sum(Financial_Incentives_USD)) / 100000000, 2) as 净投资额_亿美元
from cleaned_data 
group by 能源类型 
order by 净投资额_亿美元 asc;

-- 环境效益
WITH 
  env_data AS (
      SELECT 
      	Type_of_Renewable_Energy,
      	SUM(GHG_Emission_Reduction_tCO2e) AS sum_GHG_Emission_Reduction_tCO2e,
      	SUM(Air_Pollution_Reduction_Index) AS sum_Air_Pollution_Reduction_Index
      FROM cleaned_data
      GROUP BY Type_of_Renewable_Energy
  ),
  max_data AS (
      SELECT 
    	MAX(sum_GHG_Emission_Reduction_tCO2e) AS max_sum_GHG_Emission_Reduction_tCO2e, 
    	MAX(sum_Air_Pollution_Reduction_Index) AS max_sum_Air_Pollution_Reduction_Index
      FROM env_data
  )
  
SELECT 
    e.Type_of_Renewable_Energy as 能源类型,
    ROUND(
        (e.sum_GHG_Emission_Reduction_tCO2e / m.max_sum_GHG_Emission_Reduction_tCO2e) 
      + (e.sum_Air_Pollution_Reduction_Index / m.max_sum_Air_Pollution_Reduction_Index), 
        3
    ) AS 综合环境得分
FROM env_data e
CROSS JOIN max_data m
ORDER BY 综合环境得分 DESC;

-- 综合分析表格
SELECT 
    a.能源类型,
    a.利用小时数,
    b.平均存储效率,
    c.综合环境得分,
    d.净投资额_亿美元
FROM efficiency a
LEFT JOIN storage b ON a.能源类型 = b.能源类型
LEFT JOIN env c ON a.能源类型 = c.能源类型
LEFT JOIN invest d ON a.能源类型 = d.能源类型
ORDER BY a.利用小时数 DESC;



















