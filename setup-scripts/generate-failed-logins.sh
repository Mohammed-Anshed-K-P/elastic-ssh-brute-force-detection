#!/bin/bash
# Simple script to generate failed SSH login attempts for testing

for i in {1..8}; do
  ssh fakeuser@localhost || true
done
