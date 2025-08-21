# 🚀 PySpark Optimization Techniques Demo

A comprehensive Jupyter notebook demonstrating advanced PySpark optimization techniques with interactive examples and performance analysis.

## 📋 Table of Contents

- [Overview](#overview)
- [Notebook Features](#notebook-features)
- [Installation](#installation)
- [Quick Start](#quick-start)
- [Optimization Techniques](#optimization-techniques)
- [Performance Monitoring](#performance-monitoring)
- [Best Practices](#best-practices)
- [Troubleshooting](#troubleshooting)

## 🎯 Overview

This project provides an interactive Jupyter notebook that demonstrates comprehensive PySpark optimization techniques through hands-on examples and performance analysis. Perfect for data engineers and analysts learning advanced Spark optimization strategies.

### Key Benefits

- 📓 **Interactive Learning**: Step-by-step optimization demos in Jupyter notebook
- 🔧 **Hands-on Practice**: Run code examples and see results immediately
- 📊 **Performance Analysis**: Real-time metrics and comparative analysis
- 🎯 **Production-Ready**: Techniques applicable to real-world scenarios
- 📈 **Visual Learning**: Execution plans and performance visualizations

## 📓 Notebook Features

### Interactive Optimization Demos
- **🔥 Caching Strategies**: Compare MEMORY_ONLY, MEMORY_AND_DISK, and DISK_ONLY storage levels
- **⚡ Partitioning Strategies**: Hash, range, and custom partitioning with performance analysis
- **🔗 Join Optimization**: Broadcast joins vs regular joins with execution plan comparison
- **🎯 Predicate Pushdown & Column Pruning**: Query optimization techniques with detailed explanations
- **📊 SQL Optimization**: CTEs, window functions, and complex analytical queries

### Learning Features
- **📝 Detailed Explanations**: Comprehensive markdown for each optimization technique
- **🔍 Execution Plans**: Visual query execution analysis with `explain(True)`
- **📊 Performance Metrics**: Real-time execution time and memory usage tracking
- **🎯 Best Practices**: Production-ready recommendations and use cases
- **💡 Code Examples**: Ready-to-run code cells with sample data generation

## 🛠️ Installation

### Prerequisites

- Python 3.8+
- Java 8 or 11 (for Spark)
- At least 8GB RAM recommended
- 2+ CPU cores recommended

### Quick Setup

1. **Clone and install everything automatically:**
   ```bash
   git clone https://github.com/yourusername/pyspark-optimization-demo.git
   cd pyspark-optimization-demo
   ./install_pyspark.sh
   ```

   This script will:
   - Install Java 11 (OpenJDK)
   - Create Python virtual environment
   - Install PySpark and all dependencies
   - Configure Spark settings
   - Generate sample datasets

## 🚀 Quick Start

### Start the Interactive Notebook

```bash
./start_notebook.sh
```

This will:
- Activate the Python virtual environment
- Set up Spark environment variables
- Launch Jupyter notebook with the optimization demo
- Open the notebook in your browser

### Manual Launch

```bash
source activate_env.sh
jupyter notebook notebooks/PySpark_Optimization_Demo.ipynb
```

### What You'll See

The notebook opens with 5 interactive optimization demos:

1. **🔥 Caching Strategies** - Compare different storage levels
2. **⚡ Partitioning Strategies** - Hash, range, and custom partitioning  
3. **🔗 Join Optimization** - Broadcast joins and execution plans
4. **🎯 Predicate Pushdown & Column Pruning** - Query optimization
5. **📊 SQL Optimization** - CTEs and window functions

### How to Use the Notebook

1. **Run cells sequentially** - Each demo builds on the previous setup
2. **Read the markdown** - Detailed explanations for each technique
3. **Execute code cells** - See performance metrics and results
4. **Analyze execution plans** - Understand how Spark optimizes queries
5. **Compare performance** - Side-by-side analysis of different approaches

## 🧠 Optimization Techniques

### 1. 🔥 Caching Strategies
- **MEMORY_ONLY**: Fastest access, limited by memory size
- **MEMORY_AND_DISK**: Memory with disk spillover
- **DISK_ONLY**: Unlimited storage, slower access
- **Performance comparison** with real metrics

### 2. ⚡ Partitioning Strategies  
- **Hash Partitioning**: Even distribution based on hash values
- **Range Partitioning**: Ordered distribution by value ranges
- **Custom Partitioning**: User-defined distribution logic
- **Partition skew analysis** and optimization

### 3. 🔗 Join Optimization
- **Regular Joins**: Standard shuffle-based joins
- **Broadcast Joins**: Small table broadcasted to all executors
- **Execution plan comparison** with `explain(True)`
- **Performance benchmarking** of different join strategies

### 4. 🎯 Predicate Pushdown & Column Pruning
- **Filter pushdown** to data sources for early filtering
- **Column selection** optimization to reduce I/O
- **Query optimization** techniques with examples
- **Performance impact** analysis

### 5. 📊 SQL Optimization
- **Common Table Expressions (CTEs)** for complex queries
- **Window Functions** for analytical operations
- **Complex SQL queries** with performance analysis
- **Best practices** for SQL optimization

## 📊 Performance Monitoring

The notebook includes comprehensive performance monitoring:

### Real-time Metrics
- **Execution Time**: Total operation duration
- **Memory Usage**: Peak memory consumption  
- **Result Count**: Number of records processed
- **Partition Count**: Data distribution analysis

### Performance Comparison
Each demo includes side-by-side performance comparison:
```
📊 RESULTS:
No Cache         |     1.25s |   45.67MB
Memory Cache     |     0.34s |   78.90MB
Disk Cache       |     2.10s |   12.34MB
```

### Execution Plan Analysis
Use `explain(True)` to understand how Spark optimizes queries:
- **Physical Plan**: How data is processed
- **Optimized Logical Plan**: Query optimization steps
- **Parsed Logical Plan**: Original query structure

## 🏆 Best Practices

### 1. Caching Strategy
- Use `MEMORY_ONLY` for small, frequently accessed datasets
- Use `MEMORY_AND_DISK` for large datasets with memory constraints
- Monitor cache hit ratios and adjust accordingly

### 2. Join Optimization
- Always broadcast small dimension tables (< 100MB)
- Use broadcast joins for lookup tables
- Analyze execution plans to understand join strategies

### 3. Partitioning
- Aim for 128MB - 1GB partitions
- Partition by frequently filtered columns
- Use coalesce instead of repartition when reducing partitions

### 4. Query Optimization
- Use column pruning and predicate pushdown
- Leverage window functions instead of self-joins
- Enable Adaptive Query Execution (AQE)

### 5. Performance Monitoring
- Monitor Spark UI at http://localhost:4040
- Track execution time and memory usage
- Analyze query plans for optimization opportunities

## 🔧 Troubleshooting

### Common Issues

1. **Java not found**
   ```bash
   # Install Java 11
   brew install openjdk@11
   export JAVA_HOME=/opt/homebrew/opt/openjdk@11/libexec/openjdk.jdk/Contents/Home
   ```

2. **Memory issues**
   - Reduce dataset size in the notebook
   - Increase Spark driver memory in configuration
   - Use disk caching for large datasets

3. **Performance issues**
   - Check Spark UI for bottlenecks
   - Analyze execution plans
   - Monitor resource utilization

### Getting Help

- Check Spark UI: http://localhost:4040
- Review execution plans with `explain(True)`
- Monitor logs in the `logs/` directory

## 📚 Resources

- [Spark SQL Performance Tuning](https://spark.apache.org/docs/latest/sql-performance-tuning.html)
- [PySpark Optimization Techniques](https://medium.com/@sounder.rahul/hands-on-coding-pyspark-optimization-techniques-construction-domain-data-6508cb822bf9)
- [Spark Configuration](https://spark.apache.org/docs/latest/configuration.html)

## 📄 License

This project is licensed under the Apache License 2.0. 