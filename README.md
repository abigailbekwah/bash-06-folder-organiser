# bash-Folder-organiser

Bash-folder-organiser built to structure mixed files into different categories and place them in their respective folders.

## Problem_Statement​

Look at your Downloads folder. Photos, PDFs, installers, ZIP files, CVs, all mixed together. Your mission: build organise.sh, a tool that tidies any folder in seconds by sorting files into sub-folders by type.

## 📌 Project Goals​

- Automated File Categorization

- Non-Destructive Execution

- On-Demand Folder Creation

- Data Loss Prevention

- Fault Tolerance & Resilience

- User Feedback & Logging

## Tech stack

- Bash
- ShellCheck
- Git & Github

## screenshot

![alt text](<Access/Image/Screenshot From 2026-12-27 18-24-00.png>)

## Features

- Support lowercase and uppercase file extensions

- Organises files based on their extension

- Skips directories and processes regular files only

- Collision Protection (No Overwriting) 

- Creates category folders only when needed

- Skips the organise script itself

File Categories

Category

Supported extensions

Images

jpg, jpeg, png, gif, webp

Documents

pdf, doc, docx, txt, xlsx, pptx

Audio

mp3, wav, m4a

Video

mp4, mkv, mov

Archives

zip, rar, tar, gz

Other

Files without extensions and unsupported extensions

## installation and setup

clone the repository

```bash
git clone https://github.com/abigailbekwah/bash-Folder-organiser.git
```
chmod +x organise.sh
./organise.sh

Example Output

Organising /home/user/Downloads...
 photo.JPG            → Images/photo.JPG
 report.pdf           → Documents/report.pdf
 music.mp3            → Audio/music.mp3
Done: 3 files moved

## Challenges faces

Heading linter errors
How yto understand the project requirements
Leanrning how to use the correct file paths in the terminal
Reading the question and interpret it into command in the VS code

## 📚 what i learnt

How to use Bash commands to organise files
How to test different file types
How to handle filanames containing spaces
Preventing files from being overwritten 

## Author​

Bekwah Abigail Becky

Junior bash developer

👨🏽‍💻 Email: <abigailbekwah@gmail.com>​

🌍 Based in Cameroon | Open to remote opportunities

