// Import required functions from Firebase modular SDK
import { initializeApp } from "firebase/app";
import { getAuth, createUserWithEmailAndPassword } from "firebase/auth";
import { getFirestore, doc, setDoc, serverTimestamp } from "firebase/firestore";

// Your Firebase configuration
const firebaseConfig = {
  apiKey: "AIzaSyCzjGITFDJLAe2Vt1-L1HSPZI7rJvwwp9U",
  authDomain: "weather-643eb.firebaseapp.com",
  databaseURL: "https://weather-643eb-default-rtdb.firebaseio.com",
  projectId: "weather-643eb",
  storageBucket: "weather-643eb.firebasestorage.app",
  messagingSenderId: "544839862887",
  appId: "1:544839862887:web:5eef032d044d1a641322c2",
  measurementId: "G-56JX7SP6TC",
};

// Initialize Firebase
const app = initializeApp(firebaseConfig);

// Initialize Authentication and Firestore
const auth = getAuth(app);
const db = getFirestore(app);

// Handle form submission
document
  .getElementById("signupForm")
  .addEventListener("submit", function (event) {
    event.preventDefault();

    // Get user inputs
    const name = document.getElementById("name").value;
    const role = document.getElementById("role").value;
    const email = document.getElementById("email").value;
    const password = document.getElementById("password").value;

    // Form validation
    if (!name || !role || !email || !password) {
      alert("Please fill in all fields.");
      return;
    }

    if (password.length < 6) {
      alert("Password must be at least 6 characters long.");
      return;
    }

    // Create user in Firebase Authentication
    createUserWithEmailAndPassword(auth, email, password)
      .then((userCredential) => {
        const user = userCredential.user;

        // Store user data in Firestore
        setDoc(doc(db, "users", user.uid), {
          name: name,
          role: role,
          email: email,
          timestamp: serverTimestamp(),
        })
          .then(() => {
            alert("User created successfully!");
            window.location.href = "login.html"; // Redirect to login page after successful sign-up
          })
          .catch((error) => {
            console.error("Error writing document: ", error);
          });
      })
      .catch((error) => {
        alert("Error: " + error.message);
      });
  });
