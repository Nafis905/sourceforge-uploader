#!/usr/bin/env bash

BLUE='\033[0;34m'
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${BLUE}=== SOURCEFORGE File UPLOADER ===${NC}"

for CMD in rsync sshpass; do
    command -v "$CMD" >/dev/null || {
        echo -e "${RED}$CMD is not installed!${NC}"
        exit 1
    }
done

read -rp "ROM file path: " FILE
[[ -f "$FILE" ]] || { echo -e "${RED}File not found!${NC}"; exit 1; }

read -rp "Upload destination: " DEST
read -rp "SourceForge username: " SF_USER
read -rsp "Password: " PASSWORD
echo

[[ -n "$DEST" && -n "$SF_USER" && -n "$PASSWORD" ]] || {
    echo -e "${RED}All fields are required!${NC}"
    exit 1
}

echo
echo -e "${YELLOW}File:        $FILE"
echo -e "Destination: $DEST"
echo -e "Username:    $SF_USER${NC}"

read -rp "Start upload? [Y/n]: " CONFIRM
[[ "$CONFIRM" =~ ^[Nn]$ ]] && exit 0

echo -e "${GREEN}Starting upload...${NC}"

sshpass -p "$PASSWORD" rsync -avP --stats "$FILE" "${SF_USER}@frs.sourceforge.net:/home/frs/project/${DEST%/}/"
STATUS=$?

unset PASSWORD

if [[ $STATUS -eq 0 ]]; then
    echo -e "${GREEN}Upload successful!${NC}"
else
    echo -e "${RED}Upload failed! Exit code: $STATUS${NC}"
fi
