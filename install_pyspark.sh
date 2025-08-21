#!/bin/bash

# PySpark Installation Script for macOS
# Installs PySpark and dependencies for optimization demos

set -e

echo "Starting PySpark Installation for macOS..."

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check prerequisites
check_prerequisites() {
    print_info "Checking prerequisites..."
    
    # Check Homebrew
    if ! command -v brew &> /dev/null; then
        print_error "Homebrew not found. Install with:"
        echo "  /bin/bash -c \"\$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)\""
        exit 1
    fi
    
    # Check Python
    if ! command -v python3 &> /dev/null; then
        print_info "Installing Python 3..."
        brew install python
    fi
    
    # Check Java
    if ! command -v java &> /dev/null; then
        print_info "Java not found. Will install OpenJDK 11..."
    else
        JAVA_VERSION=$(java -version 2>&1 | head -n 1 | cut -d'"' -f2)
        print_info "Java $JAVA_VERSION found"
    fi
    
    print_success "Prerequisites check completed"
}

# Install Java
install_java() {
    print_info "Installing Java (OpenJDK 11)..."
    
    # Check if Java is already installed
    if command -v java &> /dev/null; then
        JAVA_VERSION=$(java -version 2>&1 | head -n 1 | cut -d'"' -f2)
        print_success "Java $JAVA_VERSION already installed"
        return
    fi
    
    # Install OpenJDK 11
    brew install openjdk@11
    
    # Set up Java environment variables
    JAVA_HOME_PATH="/Users/monika.nikam/homebrew/opt/openjdk@11/libexec/openjdk.jdk/Contents/Home"
    JAVA_BIN_PATH="/Users/monika.nikam/homebrew/opt/openjdk@11/bin"
    
    # Add to current session
    export JAVA_HOME="$JAVA_HOME_PATH"
    export PATH="$JAVA_BIN_PATH:$PATH"
    
    # Add to shell profile for persistence
    if [[ "$SHELL" == *"zsh"* ]]; then
        SHELL_PROFILE="$HOME/.zshrc"
    else
        SHELL_PROFILE="$HOME/.bash_profile"
    fi
    
    # Add Java paths to shell profile if not already present
    if ! grep -q "JAVA_HOME" "$SHELL_PROFILE"; then
        echo "" >> "$SHELL_PROFILE"
        echo "# Java configuration for PySpark" >> "$SHELL_PROFILE"
        echo "export JAVA_HOME=\"$JAVA_HOME_PATH\"" >> "$SHELL_PROFILE"
        echo "export PATH=\"$JAVA_BIN_PATH:\$PATH\"" >> "$SHELL_PROFILE"
    fi
    
    # Verify Java installation
    if command -v java &> /dev/null; then
        JAVA_VERSION=$(java -version 2>&1 | head -n 1 | cut -d'"' -f2)
        print_success "Java $JAVA_VERSION installed and configured"
    else
        print_error "Java installation failed"
        exit 1
    fi
}

# Setup Python environment
setup_python_env() {
    print_info "Setting up Python environment..."
    
    # Create virtual environment first
    if [ ! -d "venv" ]; then
        python3 -m venv venv
        print_success "Virtual environment created"
    else
        print_warning "Virtual environment already exists"
    fi
    
    # Activate virtual environment
    source venv/bin/activate
    print_success "Virtual environment activated"
    
    # Upgrade pip
    pip install --upgrade pip
    
    # Install PySpark and dependencies
    print_info "Installing PySpark and dependencies..."
    pip install pyspark==3.5.0 pandas numpy matplotlib seaborn jupyter faker psutil memory-profiler
    
    print_success "Python environment setup completed"
}

# Create Spark configuration
create_spark_config() {
    print_info "Creating Spark configuration..."
    
    mkdir -p config
    cat > config/spark-defaults.conf << 'EOF'
# Spark Configuration for Optimization Demos
spark.master                     local[*]
spark.app.name                   PySparkOptimizationDemo
spark.sql.adaptive.enabled       true
spark.sql.adaptive.coalescePartitions.enabled true
spark.sql.adaptive.skewJoin.enabled true
spark.sql.adaptive.localShuffleReader.enabled true
spark.sql.adaptive.advisoryPartitionSizeInBytes 128m
spark.sql.adaptive.coalescePartitions.minPartitionNum 1
spark.sql.adaptive.coalescePartitions.initialPartitionNum 200
spark.sql.adaptive.skewJoin.skewedPartitionFactor 5
spark.sql.adaptive.skewJoin.skewedPartitionThresholdInBytes 256m
spark.sql.autoBroadcastJoinThreshold 10485760
spark.sql.shuffle.partitions 200
spark.sql.files.maxPartitionBytes 134217728
spark.sql.files.openCostInBytes 4194304
spark.sql.inMemoryColumnarStorage.compressed true
spark.sql.inMemoryColumnarStorage.batchSize 10000
EOF

    print_success "Spark configuration created"
}

# Create project structure
create_project_structure() {
    print_info "Creating project structure..."
    
    mkdir -p data/{raw,processed,optimized}
    mkdir -p notebooks scripts logs results
    
    print_success "Project structure created"
}

# Create activation script
create_activation_script() {
    print_info "Creating activation script..."
    
    cat > activate_env.sh << 'EOF'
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
if [ -d "/Users/monika.nikam/homebrew/opt/openjdk@11" ]; then
    export JAVA_HOME="/Users/monika.nikam/homebrew/opt/openjdk@11/libexec/openjdk.jdk/Contents/Home"
    export PATH="/Users/monika.nikam/homebrew/opt/openjdk@11/bin:$PATH"
elif [ -d "/opt/homebrew/opt/openjdk@11" ]; then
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
EOF

    chmod +x activate_env.sh
    print_success "Activation script created"
}

# Create requirements.txt
create_requirements() {
    cat > requirements.txt << 'EOF'
pyspark==3.5.0
pandas>=1.5.0
numpy>=1.21.0
matplotlib>=3.5.0
seaborn>=0.11.0
jupyter>=1.0.0
faker>=18.0.0
psutil>=5.9.0
memory-profiler>=0.60.0
ipykernel>=6.0.0
EOF

    print_success "Requirements file created"
}

# Main installation
main() {
    echo "PySpark Optimization Demo Installation"
    echo "======================================"
    
    check_prerequisites
    install_java
    setup_python_env
    create_spark_config
    create_project_structure
    create_activation_script
    create_requirements
    
    echo ""
    echo "Installation completed successfully!"
    echo ""
    echo "Next steps:"
    echo "1. Activate environment: source activate_env.sh"
    echo "2. Test installation: python scripts/test_installation.py"
    echo "3. Run optimization demos: python scripts/optimization_demos.py"
    echo "4. Start Jupyter: jupyter notebook"
    echo ""
    echo "Note: The virtual environment has been created and activated."
    echo "All packages have been installed in the 'venv' directory."
}

main 