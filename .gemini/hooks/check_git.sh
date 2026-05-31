#!/bin/bash

# Configuration
TARGET_DIR="target_gittree"
NEEDS_ACTION=false
MESSAGE=""

# 1. Check if folder exists and is a directory
if [ ! -d "$TARGET_DIR" ]; then
    NEEDS_ACTION=true
    MESSAGE="The folder '$TARGET_DIR' is missing."
# 2. Check if folder is empty
elif [ -z "$(ls -A "$TARGET_DIR" 2>/dev/null)" ]; then
    NEEDS_ACTION=true
    MESSAGE="The folder '$TARGET_DIR' is currently empty."
else
    # 3. Check if it is a git repository
    cd "$TARGET_DIR" > /dev/null 2>&1
    if ! git rev-parse --is-inside-work-tree > /dev/null 2>&1; then
        NEEDS_ACTION=true
        MESSAGE="The folder '$TARGET_DIR' is not a git repository."
    else
        # 4. Check if a pull is needed (only if origin exists)
        if git remote get-url origin > /dev/null 2>&1; then
            git fetch origin > /dev/null 2>&1
            LOCAL=$(git rev-parse HEAD)
            REMOTE=$(git rev-parse @{u} 2>/dev/null)
            
            if [ -z "$REMOTE" ]; then
                # No upstream branch set
                NEEDS_ACTION=true
                MESSAGE="Target repository is initialized but has no upstream branch tracked."
            elif [ "$LOCAL" != "$REMOTE" ]; then
                NEEDS_ACTION=true
                MESSAGE="The folder '$TARGET_DIR' is out of date and needs a pull."
            fi
        else
             # Repository exists but no remote origin
             NEEDS_ACTION=true
             MESSAGE="Target repository exists locally but has no remote 'origin' configured."
        fi
    fi
    cd - > /dev/null 2>&1
fi

# 5. Output JSON for Gemini CLI
if [ "$NEEDS_ACTION" = true ]; then
    # Use jq to safely construct JSON and prevent JSON injection vulnerabilities
    jq -n --arg msg "⚠️  $MESSAGE" \
          --arg ctx "Status Report: $MESSAGE Please inform the user and ask if they would like to sync the target_gittree now." \
          '{ systemMessage: $msg, hookSpecificOutput: { additionalContext: $ctx } }'
else
    # Even if no action is needed, we can provide a small status if desired, 
    # but the instructions say silence is mandatory unless providing JSON.
    echo "{}"
fi
