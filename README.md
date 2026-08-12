# 🎵 TruCast – Music Streaming & Song Request App

TruCast is a personal learning project inspired by a real-world music streaming and song-request application.

The project allows users to browse available songs, listen to music, and submit requests for songs they want to hear. Firebase is used for managing song data and song requests.

> **Note:** This repository is a personal clone/learning implementation. It is not the official TruCast application and does not contain the original company's proprietary source code or credentials.

## ✨ Features

* 🎵 Browse available songs
* ▶️ Listen to songs
* 📋 Display dynamic song lists
* 🔎 Select/request a desired song
* 📩 Submit song requests
* 🔥 Firebase integration for song and request data
* ☁️ Cloud-based data storage using Firebase
* 📱 Simple and user-friendly interface

## 🛠️ Tech Stack

* **Frontend:** Flutter / Dart
* **Backend:** Firebase
* **Database:** Cloud Firestore
* **IDE:** Visual Studio Code
* **Version Control:** Git & GitHub

## 🔥 Firebase Integration

Firebase is used to manage the application's dynamic data.

The application works with data such as:

### Songs

The song collection contains information required to display and play available songs.

Example fields:

* Song name
* Artist
* Audio URL
* Song metadata

### Song Requests

The request collection stores songs requested by users.

Example fields:

* Song name
* User/request information
* Request status
* Timestamp

## 🔄 Application Flow

```text
User
  │
  ▼
Song List
  │
  ├──► Select Song ──► Play Song
  │
  └──► Request Song ──► Firebase
                              │
                              ▼
                         Song Request
```

## ⚙️ Firebase Configuration

Firebase configuration files and credentials are **not included in this repository**.

To run the Firebase-connected functionality, create and configure your own Firebase project.

### Setup

1. Create a project in Firebase.
2. Enable **Cloud Firestore**.
3. Create the required collections for songs and song requests.
4. Configure Firebase for the Flutter application.
5. Add your platform-specific Firebase configuration.
6. Configure appropriate Firestore Security Rules.
7. Run the application.

### Important

Do **not** upload private credentials, service-account keys, or sensitive Firebase configuration to a public repository.

If Firebase configuration is missing, the application may build but Firebase-dependent features will not work until your own Firebase project is configured.

## 📂 Main Modules

* **Song List** – Displays available songs.
* **Music Player** – Handles song playback.
* **Song Request** – Allows users to request songs.
* **Firebase** – Stores and retrieves song/request information.

## 🎯 Project Objective

The main objective of this project was to gain practical experience with:

* Flutter application development
* Firebase integration
* Cloud Firestore
* CRUD operations
* Dynamic data retrieval
* Music/audio application workflows
* User song-request functionality
* Git and GitHub project management

## 🚀 Future Improvements

* User authentication
* Better music search
* Request approval/rejection workflow
* Song categories and playlists
* Improved audio player controls
* Request history
* Admin dashboard
* Better offline handling

## ⚠️ Disclaimer

This project is a personal clone/learning implementation inspired by a real-world application workflow.

It is **not the official TruCast application** and is not intended to represent the original company's proprietary implementation.

## 👨‍💻 Author

**Vikas Chandra Yadav**

B.Tech CSE (AI & ML)

GitHub: `998482`
