#!/bin/bash
set -e

# Aller directement à la racine de la collection
cd $(dirname "$0")/../../../../..

ansible-galaxy collection build --force --output-path ./build/
