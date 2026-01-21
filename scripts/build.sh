#!/bin/bash
set -e

cd ./modules/lambda/function/

DIST_DIR="dist"
REQ_FILE="requirements.txt"

echo "🧹 Cleaning up old builds..."
rm -rf $DIST_DIR
mkdir $DIST_DIR

echo "📦 Installing dependencies from $REQ_FILE..."
# We use --no-cache-dir to keep the build folder clean
pip install -r $REQ_FILE -t $DIST_DIR --no-cache-dir

echo "📄 Copying application code..."
cp app.py $DIST_DIR/

echo "✨ Build complete!"