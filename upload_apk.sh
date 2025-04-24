#!/bin/bash

# ============================ #
#         CONFIGURATION       #
# ============================ #
PROJECT_NAME=$1 # Pass the project name as an argument
BUILD_DIR_DEV=$2
BUILD_DIR_PROD=$3
TEAM_DRIVE_ID="${SHARED_DRIVE_ID}"
FIRST_SPRINT_START="2025-01-27" # Adjust to base sprint start date, adjust only once.
BASE_SPRINT_NUMBER=20             # Starting sprint number

# ============================ #
#        DATE FUNCTIONS       #
# ============================ #
get_timestamp() {
  local date_str="$1"
  if [[ "$OSTYPE" == "darwin"* ]]; then
    date -jf "%Y-%m-%d" "$date_str" +%s
  else
    date -d "$date_str" +%s
  fi
}

# ============================ #
#        MAIN LOGIC START     #
# ============================ #

# Calculate timestamps
FIRST_SPRINT_TIMESTAMP=$(get_timestamp "$FIRST_SPRINT_START")
CURRENT_TIMESTAMP=$(date +%s)

# Calculate days passed since base sprint
DAYS_DIFF=$(( (CURRENT_TIMESTAMP - FIRST_SPRINT_TIMESTAMP) / 86400 ))
SPRINT_NUMBER=$((BASE_SPRINT_NUMBER + (DAYS_DIFF / 21)))
NEXT_SPRINT="Sprint_$(printf "%02d" "$SPRINT_NUMBER")"

echo "📦 Project       : $PROJECT_NAME"
echo "📅 Current Sprint: $NEXT_SPRINT"
echo "📁 Team Drive ID : $TEAM_DRIVE_ID"
echo "-------------------------------"

# Target directory on GDrive
DEST_DIR="gdrive:$PROJECT_NAME/$NEXT_SPRINT"

# Create sprint folder if it doesn't exist
echo "📂 Creating directory on GDrive: $DEST_DIR"
rclone mkdir "$DEST_DIR" --drive-team-drive="$TEAM_DRIVE_ID"

# ============================ #
#        UPLOAD FUNCTION      #
# ============================ #
upload_apk() {
  local apk_path="$1"
  local label="$2"

  if [[ -f "$apk_path" ]]; then
    echo "✅ Found $label at $apk_path"
    echo "⬆️ Uploading $label to $DEST_DIR..."
    rclone copy "$apk_path" "$DEST_DIR" \
      --drive-team-drive="$TEAM_DRIVE_ID" \
      --progress -vv
  else
    echo "❌ $label not found at $apk_path — skipping upload."
  fi
}

# ============================ #
#           UPLOAD            #
# ============================ #
upload_apk "$BUILD_DIR_DEV" "Development APK"
upload_apk "$BUILD_DIR_PROD" "Production APK"

echo "DEBUG: BUILD_DIR_DEV=$BUILD_DIR_DEV"
echo "DEBUG: BUILD_DIR_PROD=$BUILD_DIR_PROD"
echo "DEBUG: pwd=$(pwd)"
echo "DEBUG: ls -lah $(dirname "$BUILD_DIR_DEV")"

echo "DEBUG: BUILD_DIR_DEV=$BUILD_DIR_DEV"
echo "DEBUG: BUILD_DIR_PROD=$BUILD_DIR_PROD"
echo "DEBUG: pwd=$(pwd)"
echo "DEBUG: ls -lah $(dirname "$BUILD_DIR_DEV")"

echo "✅ All done. Files uploaded to: $DEST_DIR"
