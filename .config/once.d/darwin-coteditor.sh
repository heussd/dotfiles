#!/bin/sh

defaults write com.coteditor.CotEditor showNavigationBar 0
defaults write com.coteditor.CotEditor lineHeight 1.1
defaults write com.coteditor.CotEditor fontName SauceCodePowerline-Regular
defaults write com.coteditor.CotEditor fontSize 13
defaults write com.coteditor.CotEditor highlightCurrentLine 1
defaults write com.coteditor.CotEditor enablesAutosaveInPlace 0
defaults write com.coteditor.CotEditor documentConflictOption 1
#ln -vfs /Applications/CotEditor.app/Contents/SharedSupport/bin/cot /usr/local/bin/cot
