#!/bin/bash
# Start Jupyter notebook with PySpark optimization demo

echo "🚀 Starting Jupyter Notebook with PySpark Optimization Demo"
echo "=========================================================="

# Check if virtual environment exists
if [ ! -d "venv" ]; then
    echo "❌ Virtual environment not found. Please run install_pyspark.sh first."
    exit 1
fi

# Activate virtual environment
source venv/bin/activate

# Set Java environment variables
if [ -d "/Users/monika.nikam/homebrew/opt/openjdk@11" ]; then
    export JAVA_HOME="/Users/monika.nikam/homebrew/opt/openjdk@11/libexec/openjdk.jdk/Contents/Home"
    export PATH="/Users/monika.nikam/homebrew/opt/openjdk@11/bin:$PATH"
elif [ -d "/opt/homebrew/opt/openjdk@11" ]; then
    export JAVA_HOME="/opt/homebrew/opt/openjdk@11/libexec/openjdk.jdk/Contents/Home"
    export PATH="/opt/homebrew/opt/openjdk@11/bin:$PATH"
fi

# Set Spark environment variables
export SPARK_HOME=$(python -c "import pyspark; print(pyspark.__path__[0])")
export PYTHONPATH=$SPARK_HOME/python:$SPARK_HOME/python/lib/py4j-0.10.9.7-src.zip:$PYTHONPATH
export SPARK_CONF_DIR=$(pwd)/config

echo "✅ Environment activated"
echo "📊 Java Home: $JAVA_HOME"
echo "🔥 Spark Home: $SPARK_HOME"
echo "🌐 Spark UI will be available at: http://localhost:4040"
echo ""
echo "📝 Opening notebook: notebooks/PySpark_Optimization_Demo.ipynb"
echo ""

# Start Jupyter notebook
jupyter notebook notebooks/PySpark_Optimization_Demo.ipynb 