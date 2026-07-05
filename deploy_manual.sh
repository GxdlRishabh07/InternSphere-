#!/bin/bash
# Run this from your Mac Terminal (not from IDE)
TOMCAT_HOME="$HOME/Documents/apache-tomcat-11.0.21"
PROJECT_DIR="$HOME/Desktop/ADV Java LCA 2 project"

echo "Stopping Tomcat..."
"$TOMCAT_HOME/bin/shutdown.sh" 2>/dev/null

echo "Removing old deployment..."
rm -rf "$TOMCAT_HOME/webapps/InternSphere"
rm -f "$TOMCAT_HOME/webapps/InternSphere.war"

echo "Deploying exploded WAR..."
cp -r "$PROJECT_DIR/build" "$TOMCAT_HOME/webapps/InternSphere"

echo "Starting Tomcat..."
"$TOMCAT_HOME/bin/startup.sh"

echo ""
echo "✓ Deployed! Open: http://localhost:8080/InternSphere/"
