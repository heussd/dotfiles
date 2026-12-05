#!/bin/sh

SetFile -a L "$HOME/Library/LaunchAgents"
sudo rm /Library/LaunchAgents/*
sudo SetFile -a L "/Library/LaunchAgents"
sudo rm /Library/LaunchDaemons/*
sudo SetFile -a L "/Library/LaunchDaemons"
