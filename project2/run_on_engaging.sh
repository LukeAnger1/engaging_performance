#!/usr/bin/env bash

# This is a script to quickly test hashes on engaging

# Request the resources to run faster yourself!!!! Will be set for like 2 hours
# srun --partition=mit_normal --cpus-per-task=16 --mem=32G --time=02:00:00 --pty bash

# Pull the changes before running
git pull

./scripts/correctness_hashes 100