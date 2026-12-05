#!/bin/sh

email=$(osascript -e 'tell application "Contacts" to get value of email 1 of my card')
phone=$(osascript -e 'tell application "Contacts" to get value of phone 1 of my card')
sudo defaults write /Library/Preferences/com.apple.loginwindow LoginwindowText "If you found this device, please contact $email / $phone"
#tccutil reset AddressBook
