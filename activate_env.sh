#!/bin/bash
# Activate PySpark environment

echo "Activating PySpark Optimization Demo Environment..."

# Check if virtual environment exists
if [ ! -d "venv" ]; then
    echo "Error: Virtual environment not found. Please run install_pyspark.sh first."
    exit 1
fi

# Activate virtual environment
source venv/bin/activate

# Set Java environment variables
if [ -d "/opt/homebrew/opt/openjdk@11" ]; then
    export JAVA_HOME="/opt/homebrew/opt/openjdk@11/libexec/openjdk.jdk/Contents/Home"
    export PATH="/opt/homebrew/opt/openjdk@11/bin:$PATH"
elif command -v /usr/libexec/java_home &> /dev/null; then
    export JAVA_HOME=$(/usr/libexec/java_home -v 11 2>/dev/null || /usr/libexec/java_home)
else
    echo "Warning: Java not found. Please install Java 11 or later."
fi

# Set Spark environment variables
export SPARK_HOME=$(python -c "import pyspark; print(pyspark.__path__[0])")
export PYTHONPATH=$SPARK_HOME/python:$SPARK_HOME/python/lib/py4j-0.10.9.7-src.zip:$PYTHONPATH
export SPARK_CONF_DIR=$(pwd)/config

echo "Environment activated successfully!"
echo "Java Home: $JAVA_HOME"
echo "Spark Home: $SPARK_HOME"
echo "Spark Config: $SPARK_CONF_DIR"
echo ""
echo "Available commands:"
echo "  python scripts/test_installation.py"
echo "  python scripts/optimization_demos.py"
echo "  jupyter notebook"
echo "  python -c \"import pyspark; print('PySpark version:', pyspark.__version__)\""
