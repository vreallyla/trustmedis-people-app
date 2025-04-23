#!/bin/bash

# Set project-specific variables
PROJECT_NAME=$1 # Pass the project name as an argument
BUILD_DIR_DEV=$2
BUILD_DIR_PROD=$3
TEAM_DRIVE_ID="${SHARED_DRIVE_ID}"

if [[ -z "$PROJECT_NAME" || -z "$BUILD_DIR_DEV" ]]; then
  echo "Usage: $0 <PROJECT_NAME> <BUILD_DIR_DEV> <BUILD_DIR_PROD?>"
  exit 1
fi

DRIVE_ROOT="gdrive:$PROJECT_NAME"

# Sprint configuration
FIRST_SPRINT_START="2025-03-31" # Adjust to base sprint start date, adjust only once.
BASE_SPRINT_NUMBER=3           # Adjust to base sprint, adjust only once.

FIRST_SPRINT_TIMESTAMP=$(date -d "$FIRST_SPRINT_START" +%s)
CURRENT_TIMESTAMP=$(date +%s)

# Function to get working days between two dates
get_working_days() {
  local start="$1"
  local end="$2"
  local count=0
  local current_date="$start"

  while [[ "$current_date" -lt "$end" ]]; do
    day_of_week=$(date -d "@$current_date" +%u) # Get day of week (1=Monday, 7=Sunday)
    if [[ "$day_of_week" -lt 6 ]]; then         # Count only Monday-Friday
      ((count++))
    fi
    current_date=$((current_date + 86400)) # Move to next day
  done

  echo "$count"
}

# Get total working days from Sprint start
WORKING_DAYS=$(get_working_days "$FIRST_SPRINT_TIMESTAMP" "$CURRENT_TIMESTAMP")

# Calculate the current Sprint number (Each Sprint lasts for 15 working days)
SPRINT_NUMBER=$((BASE_SPRINT_NUMBER + (WORKING_DAYS / 15)))

# Format as Sprint_XX
NEXT_SPRINT="Sprint_$(printf "%02d" $SPRINT_NUMBER)"

echo "Current Sprint: $NEXT_SPRINT"

DEST_DIR="$DRIVE_ROOT/$NEXT_SPRINT"

# Create the sprint folder if it doesn't exist
rclone mkdir "$DEST_DIR"

# Function to check if directory contains APK files
contains_apk_files() {
  local dir="$1"
  if [[ -d "$dir" ]] && [[ $(find "$dir" -maxdepth 1 -name "*.apk" -type f | wc -l) -gt 0 ]]; then
    return 0  # Ada file APK
  else
    return 1  # Tidak ada file APK
  fi
}

echo "Uploading APKs to phase"

# Upload APKs jika ada di BUILD_DIR_DEV 1
echo "==============================="
echo "Current working directory: $(pwd)"
ls -al
echo "==============================="
echo "🔍 Checking APK Files in $BUILD_DIR_DEV"
# if contains_apk_files "$BUILD_DIR_DEV"; then
echo "🏗️ Uploading APKs from $BUILD_DIR_DEV to $DEST_DIR..."
rclone copy "$BUILD_DIR_DEV" "$DEST_DIR" --drive-team-drive="$SHARED_DRIVE_ID" --progress -vv
# else
#   echo "❌ Skipping upload: No APK files found in $BUILD_DIR_DEV"
# fi
echo "==============================="

# Upload APKs jika ada di BUILD_DIR_PROD 2
echo "🔍 Checking APK Files in $BUILD_DIR_PROD"
echo "=============================="
# if contains_apk_files "$BUILD_DIR_PROD"; then
  echo "🏗️ Uploading APKs from $BUILD_DIR_PROD to $DEST_DIR..."
  rclone copy "$BUILD_DIR_PROD" "$DEST_DIR" --drive-team-drive="$SHARED_DRIVE_ID" --progress -vv
# else
#   echo "❌ Skipping upload: No APK files found in $BUILD_DIR_PROD"
# fi
echo "==============================="
