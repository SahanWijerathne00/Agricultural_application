// Firebase configuration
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
firebase.initializeApp(firebaseConfig);

// Handle form submission
document
  .getElementById("loginForm")
  .addEventListener("submit", function (event) {
    event.preventDefault();

    const email = document.getElementById("email").value;
    const password = document.getElementById("password").value;

    // Firebase Authentication login
    firebase
      .auth()
      .signInWithEmailAndPassword(email, password)
      .then(() => {
        // Show success message after login
        document.getElementById("successMessage").style.display = "flex"; // Display success message
      })
      .catch((error) => {
        alert("Error: " + error.message); // Display error if login fails
      });
  });

// Redirect to dashboard after clicking OK on success message
document.getElementById("okButton").addEventListener("click", () => {
  window.location.href = "dashboard.html"; // Navigate to the dashboard page
});
