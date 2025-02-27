#!/bin/bash

# Set project-specific variables
PROJECT_NAME=$1 # Pass the project name as an argument
BUILD_DIR=$2
TEAM_DRIVE_ID="${SHARED_DRIVE_ID}"

if [[ -z "$PROJECT_NAME" || -z "$BUILD_DIR" ]]; then
  echo "Usage: $0 <PROJECT_NAME> <BUILD_DIR>"
  exit 1
fi

DRIVE_ROOT="gdrive:$PROJECT_NAME"

# Sprint configuration
FIRST_SPRINT_START="2025-01-27" # Adjust to base sprint start date, adjust only once.
BASE_SPRINT_NUMBER=20           # Adjust to base sprint, adjust only once.

FIRST_SPRINT_TIMESTAMP=$(date -d "$FIRST_SPRINT_START" +%s)
CURRENT_TIMESTAMP=$(date +%s)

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

# Upload all APK files
rclone copy "$BUILD_DIR" "$DEST_DIR" --drive-team-drive="$SHARED_DRIVE_ID" --progress --ignore-existing -vv
