# ServiceHub — Firebase Authentication & Cloud Firestore CRUD App

A responsive, dark-mode Flutter application built for **TMA3084 Software Engineering Lab (Lab 7)** demonstrating user authentication via **Firebase Authentication** and real-time **CRUD (Create, Read, Update, Delete)** operations via **Cloud Firestore**.

---

## Student Information
* **Name:** Fernandez Rugu
* **Matriculation ID:** 104184
* **Course:** TMA3084 Software Engineering Lab
* **Programme:** Bachelor of Software Engineering with Honours, Universiti Malaysia Sarawak (UNIMAS)

---

## Application Features

### 1. Startup / Home Screen (`StartupScreen`)
* Clean Material 3 dark-mode welcome interface with custom branding (`ServiceHub`).
* Direct navigation to **New User Account** and **Login** screens.
* Responsive centered layout (`ConstrainedBox`) adapting across mobile, tablet, and web viewports.

### 2. New User Registration (`RegisterScreen`)
* Client-side form validation for non-empty fields, email format (regex), minimum password length (6+ characters), and password confirmation matching.
* Creates user accounts via `FirebaseAuth.createUserWithEmailAndPassword()`.
* Translates Firebase error codes (`email-already-in-use`, `weak-password`, `invalid-email`) into clear user feedback via `SnackBar` and redirects to the Login screen upon success.

### 3. User Login (`LoginScreen`)
* Authenticates existing users via `FirebaseAuth.signInWithEmailAndPassword()`.
* Displays descriptive error feedback on invalid credentials.
* Clears navigation history (`pushAndRemoveUntil`) upon login so users cannot navigate back into the authentication flow unintentionally.

### 4. Service Management Dashboard (`ServiceScreen`)
* **Create:** Floating Action Button opens a reusable modal dialog (`ServiceFormDialog`) to add a service with a title, description, and selectable Material icon.
* **Read:** Real-time `StreamBuilder` listens to the authenticated user's Firestore collection (`users/{uid}/services`) ordered by creation timestamp.
* **Update:** Edit action pre-populates `ServiceFormDialog` with existing service details and updates the Firestore document in real time.
* **Delete:** Delete action prompts an `AlertDialog` confirmation before removing the document from Cloud Firestore.
* **Logout:** Signs the user out via `FirebaseAuth.signOut()` and returns to `StartupScreen`.

---

## Project Structure

```text
lib/
├── firebase_options.dart        # Auto-generated FlutterFire configuration
├── main.dart                    # App entry point, Material 3 theme & Firebase initialization
├── models/
│   └── service_item.dart        # ServiceItem data model & iconKey-to-IconData mapper
├── services/
│   ├── auth_service.dart        # Firebase Authentication wrapper & error handling
│   └── firestore_service.dart   # Cloud Firestore CRUD operations scoped per user
├── screens/
│   ├── startup_screen.dart      # Page 1: Welcome / Startup Screen
│   ├── register_screen.dart     # Page 2: New User Registration
│   ├── login_screen.dart        # Page 3: Existing User Login
│   └── service_screen.dart      # Page 4: Service Management (CRUD + Logout)
└── widgets/
    └── service_form_dialog.dart # Reusable modal dialog for Create & Update operations
