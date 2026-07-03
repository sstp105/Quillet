# Quillet

AI writing assistant for macOS. Fixes grammar, adjusts tone, and translates text. Keeps your voice.

Quillet lives in your menu bar. Copy any text, pick an action, and get a rewritten version on your clipboard. No more copying into ChatGPT and back.

## Features

- **Fix Grammar**: corrects spelling and grammar without changing your tone
- **Rewrite Shorter**: trims text down while keeping the meaning
- **More Polite** and **More Casual**: adjust tone
- **Translate Chinese → English**
- **Writing Profile**: a persistent set of style preferences applied to every request. You don't have to repeat yourself to the AI every time.
- Works with any app. It operates on the clipboard, not a specific text field.

## Requirements

- macOS 14 or later
- Xcode 16+ (Swift 5.10 toolchain)
- A [Gemini API key](https://aistudio.google.com/apikey). The free tier is enough.

## Getting Started

1. Open `Package.swift` in Xcode
2. Run (⌘R). A pencil icon appears in the menu bar.
3. Click the icon. Go to **Settings**. Paste your Gemini API key. Click **Save Key**, then **Test Connection**.

## Usage

1. Copy some text (⌘C)
2. Click the Quillet menu bar icon
3. Pick an action
4. The result appears in the popover and is copied to your clipboard automatically. Paste it (⌘V) wherever you like.

## Writing Profile

Settings → Writing Profile lets you edit the preferences sent with every request. Example: avoid em dashes, keep responses concise. These apply on top of whatever action you pick.
