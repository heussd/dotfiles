#!/bin/sh

tccutil reset Accessibility
tccutil reset AddressBook
tccutil reset AppleEvents
tccutil reset Calendar
killall SystemUIServer
killall Finder
killall Dock
