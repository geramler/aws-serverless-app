#!/usr/bin/env bash
set -euo pipefail

BUCKET=$(terraform output -raw s3_bucket)
echo "Uploading JSON samples to $BUCKET ..."

for f in sample*.json; do
    aws s3 cp "$f" "s3://$BUCKET/"
done

echo "✅ Upload complete!"