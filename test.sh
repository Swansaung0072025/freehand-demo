#!/bin/bash
echo "Hello from Freehand test!"
date
echo "Current directory: $(pwd)"
echo "Freehand version: $(freehand --version 2>/dev/null || echo 'Run inside WSL')"
