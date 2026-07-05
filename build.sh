#!/bin/bash
# ============================================================
# InternSphere — Build & Deploy Script for Apache Tomcat 11
# ============================================================

set -e

# === CONFIGURATION ===
TOMCAT_HOME="/Users/rishabhpatil/Documents/apache-tomcat-11.0.21"
PROJECT_DIR="/Users/rishabhpatil/Desltop/PROJECT/ADV Java LCA 2 project"
APP_NAME="InternSphere"
BUILD_DIR="${PROJECT_DIR}/build"
CLASSES_DIR="${BUILD_DIR}/WEB-INF/classes"
LIB_DIR="${PROJECT_DIR}/web/WEB-INF/lib"
CLASSPATH="${LIB_DIR}/jakarta.servlet-api-6.1.0.jar:${LIB_DIR}/jakarta.servlet.jsp-api-4.0.0.jar:${LIB_DIR}/mysql-connector-j-9.6.0.jar"

echo ""
echo "╔══════════════════════════════════════════════════╗"
echo "║          INTERNSPHERE BUILD SYSTEM               ║"
echo "║          Blood Moon v2.0 Production              ║"
echo "╚══════════════════════════════════════════════════╝"
echo ""

# === STEP 1: Clean ===
echo "▸ [1/5] Cleaning previous build..."
rm -rf "${BUILD_DIR}"
echo "  ✓ Clean complete"

# === STEP 2: Create Structure ===
echo "▸ [2/5] Creating build structure..."
mkdir -p "${CLASSES_DIR}"
echo "  ✓ Structure created"

# === STEP 3: Compile Java ===
echo "▸ [3/5] Compiling Java sources..."
cd "${PROJECT_DIR}/src"
JAVA_FILES=$(find . -name "*.java")
JAVA_COUNT=$(echo "$JAVA_FILES" | wc -l | tr -d ' ')
echo "  → Found ${JAVA_COUNT} Java files"

javac -d "${CLASSES_DIR}" \
      -cp "${CLASSPATH}" \
      -source 17 -target 17 \
      $JAVA_FILES 2>&1

echo "  ✓ Compilation successful (${JAVA_COUNT} classes)"
cd "${PROJECT_DIR}"

# === STEP 4: Assemble WAR ===
echo "▸ [4/5] Assembling WAR..."
cp -r "${PROJECT_DIR}/web/"* "${BUILD_DIR}/"
echo "  ✓ WAR assembled"

# === STEP 5: Deploy ===
echo "▸ [5/5] Deploying to Tomcat 11..."
# Remove old deployment
rm -f "${TOMCAT_HOME}/webapps/${APP_NAME}.war" 2>/dev/null || true
rm -rf "${TOMCAT_HOME}/webapps/${APP_NAME}" 2>/dev/null || true
# Create WAR
cd "${BUILD_DIR}"
jar -cf "${TOMCAT_HOME}/webapps/${APP_NAME}.war" .
echo "  ✓ Deployed: ${APP_NAME}.war"

echo ""
echo "╔══════════════════════════════════════════════════╗"
echo "║  ✓ BUILD SUCCESSFUL                             ║"
echo "║  → WAR: ${APP_NAME}.war                          ║"
echo "║  → URL: http://localhost:8080/${APP_NAME}/       ║"
echo "╚══════════════════════════════════════════════════╝"
echo ""
echo "To start Tomcat:"
echo "  ${TOMCAT_HOME}/bin/startup.sh"
echo ""
echo "To stop Tomcat:"
echo "  ${TOMCAT_HOME}/bin/shutdown.sh"
echo ""
