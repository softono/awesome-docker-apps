#!/bin/bash

if [ -z "$1" ] || [ "$1" = "." ]; then
    TARGET_DIR="$(pwd)"
    FOLDER="$(basename "$TARGET_DIR")"
else
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    REPO_ROOT="$(dirname "$SCRIPT_DIR")"
    FOLDER="$1"

    if [ -d "$PWD/$FOLDER" ]; then
        TARGET_DIR="$PWD/$FOLDER"
    elif [ -d "$REPO_ROOT/$FOLDER" ]; then
        TARGET_DIR="$REPO_ROOT/$FOLDER"
    else
        echo "Error: Folder '$FOLDER' does not exist."
        exit 1
    fi
fi

cd "$TARGET_DIR" || exit 1

if [ ! -f ".env.example" ]; then
    echo "No .env.example found in '$FOLDER'. Nothing to configure."
    exit 0
fi

if [ -f ".env" ]; then
    echo "Notice: .env already exists in '$FOLDER'. Skipping to prevent overwriting."
    exit 0
fi

# Function to generate random key of a given type (alnum, hex, or base64) and length
generate_random_key() {
    local type=$1
    local length=$2
    case "$type" in
        alnum)
            LC_ALL=C tr -dc 'A-Za-z0-9' < /dev/urandom | head -c "$length"
            ;;
        hex)
            LC_ALL=C tr -dc '0-9a-f' < /dev/urandom | head -c "$length"
            ;;
        base64)
            head -c "$length" /dev/urandom | base64 | tr -d '\r\n'
            ;;
        *)
            echo "Error: Unknown key type '$type' (expected 'alnum', 'hex', or 'base64')" >&2
            return 1
            ;;
    esac
}

rm -f .env

while IFS= read -r raw_line || [ -n "$raw_line" ]; do
    # Remove carriage return if present (Windows line endings)
    line="${raw_line%$'\r'}"

    # Check if line is a valid key=value pair and not a comment
    if [[ "$line" =~ ^[A-Za-z0-9_]+=(.*)$ ]] && [[ ! "$line" =~ ^# ]]; then
        key="${line%%=*}"
        val="${line#*=}"

        quote=""
        inner_val="$val"

        # Check for quotes
        if [[ "$val" =~ ^\"(.*)\"$ ]]; then
            quote="\""
            inner_val="${BASH_REMATCH[1]}"
        elif [[ "$val" =~ ^\'(.*)\'$ ]]; then
            quote="'"
            inner_val="${BASH_REMATCH[1]}"
        fi

        # Generate key if inner_val matches generate_random_key:<type>|<length>
        if [[ "$inner_val" =~ ^generate_random_key:(alnum|hex|base64)\|([0-9]+)$ ]]; then
            key_type="${BASH_REMATCH[1]}"
            key_length="${BASH_REMATCH[2]}"
            new_key=$(generate_random_key "$key_type" "$key_length")
            echo "${key}=${quote}${new_key}${quote}" >> .env
        else
            echo "$line" >> .env
        fi
    else
        echo "$line" >> .env
    fi
done < .env.example

echo "Setup Completed Successfully. Created .env in '$FOLDER' with newly generated random keys."
