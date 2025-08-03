# iChat – Simple Group Chat App

A simple Flutter app for a single, public group chat page.  
Built with Firebase authentication and Firestore database.

## 🚀 Features
- 🔐 **Firebase Authentication** (Email & Password)
- 💬 **Single Public Chat** for all registered users
- ⚡ **Real-time messages** via Cloud Firestore
- 🎨 Clean, minimal UI design

## 🛠️ Technologies
- Flutter (Dart)
- Firebase Auth
- Cloud Firestore

## 📸 Screenshots

### Welcome Screen  
![Welcome Screen](screenshots/main.png)

## 📝 How it Works
- Users register/sign-in with email & password.
- After logging in, all users access the same chat room.
- All messages are stored in a single Firestore collection (`messages`).

## 🔧 Setup
Clone repo:
```bash
git clone https://github.com/<your-username>/ichat.git
cd ichat
flutter pub get
```

### Firebase setup:
- Enable Email/password Authentication in Firebase console.
- Create a Cloud Firestore database.
- Place your Firebase config files:
  - Android → `android/app/google-services.json`
  - iOS → `ios/Runner/GoogleService-Info.plist`

Run the app:
```bash
flutter run
```

## 📂 Firestore Structure
Collection: `messages`
```json
{
  "text": "message content",
  "sender": "user@example.com",
  "time": "<timestamp>"
}
```

## ⚠️ Note
Currently, **every registered Firebase user** can access and chat in the public chat room. No private chats or additional security features included yet.
