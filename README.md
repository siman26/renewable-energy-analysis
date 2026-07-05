# 可再生能源数据分析项目

本项目通过 Python 和 SQL 对可再生能源数据集进行完整的分析，涵盖数据清洗、存储、查询分析与可视化，旨在模拟真实世界中的数据工作流，并回答与能源结构、投资效益和环境表现相关的关键业务问题。

---

## 项目概述

本项目以 Kaggle 上的可再生能源数据集为基础，使用 Python（Pandas）完成数据清洗与转换，将数据导入 SQLite 数据库，并利用 SQL 进行多维度的业务分析。最终产出包括：

- 清洗后的数据集
- 4 个核心业务指标的分析结果（发电效率、存储效率、环境效益、净投资额）
- 一份综合汇总表，用于横向对比不同能源类型在各维度的表现

---

## 技术栈

| 工具 / 语言 | 用途 |
| :--- | :--- |
| **Python (Pandas)** | 数据清洗、格式转换、导出 |
| **Jupyter Lab** | 开发与调试环境 |
| **SQLite** | 数据存储与查询分析 |
| **sqliteviz** | 在线 SQL 查询与结果导出 |
| **Git / GitHub** | 版本控制与项目托管 |

---

## 项目结构

```
Renewable-energy-analysis-using-SQL-and-python/
│
├── data_clean/                          # 数据清洗模块
│   ├── python_data_clean.ipynb          # 数据清洗代码 Jupyter Notebook
│   └── cleaned_data.csv                 # 清洗后的数据
│
├── data_analysis/                       # 数据分析模块
│   ├── sql_data_analysis.sql            # 所有 SQL 分析查询代码
│   ├── results/                         # SQL查询结果（表格）
│   └── visual/                          # 可视化图表
│
├── energy_dataset_.csv                  # 原始数据（Kaggle下载）
└── README.md                            # 项目说明文档
```

---

## 分析问题与业务价值

### 1. 发电效率：满负荷运转时间
- **指标**：利用小时数 = 总发电量 ÷ 总装机容量
- **业务意义**：衡量能源的发电效率，数值越高，说明设备利用率越好。

### 2. 存储效率：储能系统损耗
- **指标**：平均存储效率（%）
- **业务意义**：存储效率越高，能量在“存-取”过程中的损耗越低，储能方案的经济性越好。

### 3. 环境效益：温室气体减排与空气污染改善
- **方法**：将 `GHG_Emission_Reduction_tCO2e` 和 `Air_Pollution_Reduction_Index` 进行归一化处理后合并为“综合环境得分”
- **业务意义**：衡量不同能源类型在应对气候变化和改善空气质量方面的综合表现。

### 4. 净投资额：项目实际承担的资金成本
- **指标**：净投资额 = 总投资 - 总激励（补贴）
- **业务意义**：扣除补贴后，项目实际需要的资金投入，反映能源的商业吸引力。

### 5. 综合分析表
将上述四个指标按“能源类型”合并为一张汇总表，便于横向对比各能源的综合表现。

---

## 核心结论

| 能源类型 | 利用小时数 | 平均存储效率 | 综合环境得分 | 净投资额（亿美元） |
| :--- | :--- | :--- | :--- | :--- |
| Geothermal | 514.37 | 74.89 | 1.918 | 5040.90 |
| Solar | 514.13 | 75.33 | 1.966 | 5341.81 |
| Wave | 512.98 | 75.15 | 1.901 | 4989.60 |
| Tidal | 510.50 | 75.44 | 1.926 | 5054.98 |
| Biomass | 509.86 | 75.21 | 1.970 | 5221.28 |
| Wind | 506.44 | 75.81 | **1.981** | 5332.66 |
| Hydroelectric | 494.89 | 74.69 | 1.967 | 5237.04 |

- **发电效率**：地热能（Geothermal）的利用小时数最高（514.37），水力发电（Hydroelectric）最低（494.89）。
- **存储效率**：风力发电（Wind）的存储效率最高（75.81%），水力发电最低（74.69%）。
- **综合环境得分**：风力发电（Wind）得分最高（1.981），波浪能（Wave）得分最低（1.901），表明风能在温室气体减排和空气污染改善方面的综合贡献最大。
- **净投资额**：波浪能（Wave）的净投资额最低（约 4989.6 亿美元），太阳能（Solar）最高（约 5341.81 亿美元）。

### 可视化图表

![发电效率对比](data_analysis/visual/发电效率对比图.png)

![综合环境得分](data_analysis/visual/环境得分对比图.png)

> 更多图表请查看 `data_analysis/visual/` 文件夹。

---

## 📚 数据来源

- **数据集名称**：Renewable Energy Systems Dataset
- **原始来源**：本项目基于 GitHub 仓库 [Jey-krishna/Renewable-energy-analysis-using-SQL-and-python](https://github.com/Jey-krishna/Renewable-energy-analysis-using-SQL-and-python) 中的数据集进行分析。
- **数据集原始出处**：[Kaggle 上的同名数据集](https://www.kaggle.com/datasets/girumwondemagegn/dataset-for-renewable-energy-systems)
- **许可证**：原项目遵循 **Apache 2.0 许可证** 开源（仓库根目录包含 `LICENSE` 文件）。

















