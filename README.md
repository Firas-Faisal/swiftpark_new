<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>SwiftPark</title>
</head>
<body>
  <h1>🚗 SwiftPark 🅿️</h1>
  <p><strong>Seamless Parking Made Easy</strong></p>

  <p>
    Car parks are a critical part of Malaysia's urban infrastructure, but they come with challenges: difficulty finding parking spots, outdated payment methods, and congestion.
  </p>

  <p>
    SwiftPark is here to solve these issues! 🚀
  </p>

  <p>
    This mobile app provides <strong>real-time parking availability</strong>, reduces search time, and improves traffic flow. SwiftPark ensures a hassle-free parking experience, targeting frequent mall visitors with its intuitive and efficient design.
  </p>

  <hr>

  <h2>🛠️ Features</h2>
  <ul>
    <li><strong>Navigate Parking Spot:</strong> View real-time parking availability using color-coded indicators—<strong>green for free</strong>, <strong>red for occupied</strong>—alongside helpful images.</li>
    <li><strong>Generate QR for Parking:</strong> Instantly create QR codes for parking entry, simplifying the entire process.</li>
    <li><strong>Online Payment Integration:</strong> Secure, fast, and smooth payments through <strong>ToyyibPay</strong> directly in the app.</li>
    <li><strong>Generate QR for Exit Parking:</strong> Effortlessly generate exit QR codes for a swift and user-friendly checkout.</li>
  </ul>

  <hr>

  <h2>🔧 Installation</h2>
  <h3>Prerequisites:</h3>
  <ul>
    <li>Flutter SDK installed on your machine.</li>
    <li>A device or emulator for testing the app.</li>
  </ul>

  <h3>Steps:</h3>
  <ol>
    <li>Clone this repository:
      <pre><code>git clone https://github.com/Firas-Faisal/swiftpark_new.git</code></pre>
    </li>
    <li>Navigate to the project directory:
      <pre><code>cd swiftpark_new</code></pre>
    </li>
    <li>Install dependencies:
      <pre><code>flutter pub get</code></pre>
    </li>
    <li>Run the app on your connected device or emulator:
      <pre><code>flutter run</code></pre>
    </li>
  </ol>

  <hr>

  <h2>📦 Dependencies</h2>
  <p>This project utilizes the following Flutter packages for enhanced functionality:</p>
  <table>
    <thead>
      <tr>
        <th>Package</th>
        <th>Purpose</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td><a href="https://pub.dev/packages/cupertino_icons">cupertino_icons</a></td>
        <td>iOS-styled icons</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/cached_network_image">cached_network_image</a></td>
        <td>Efficient image caching and loading</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/cloud_firestore">cloud_firestore</a></td>
        <td>Firebase Cloud Firestore database integration</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/connectivity_plus">connectivity_plus</a></td>
        <td>Monitoring network connectivity</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/easy_stepper">easy_stepper</a></td>
        <td>Step indicators for progress tracking</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/firebase_auth">firebase_auth</a></td>
        <td>Firebase authentication services</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/firebase_core">firebase_core</a></td>
        <td>Core Firebase services for the app</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/firebase_crashlytics">firebase_crashlytics</a></td>
        <td>Tracking and diagnosing application crashes</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/firebase_database">firebase_database</a></td>
        <td>Real-time database functionality with Firebase</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/firebase_storage">firebase_storage</a></td>
        <td>File storage in Firebase</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/flutter_native_splash">flutter_native_splash</a></td>
        <td>Customizing native splash screens</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/flutter_spinkit">flutter_spinkit</a></td>
        <td>Loading indicators and animations</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/get">get</a></td>
        <td>State management and navigation</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/get_storage">get_storage</a></td>
        <td>Local storage and persistence</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/google_fonts">google_fonts</a></td>
        <td>Custom Google Fonts</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/google_sign_in">google_sign_in</a></td>
        <td>Google account authentication</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/http">http</a></td>
        <td>Making network requests</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/iconsax">iconsax</a></td>
        <td>Modern icons</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/image_picker">image_picker</a></td>
        <td>Selecting and capturing images</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/intl">intl</a></td>
        <td>Internationalization and date formatting</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/logger">logger</a></td>
        <td>Logging and debugging</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/qr_flutter">qr_flutter</a></td>
        <td>Generating QR codes</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/shimmer">shimmer</a></td>
        <td>Shimmer loading effects</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/smooth_page_indicator">smooth_page_indicator</a></td>
        <td>Page indicators in carousels</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/url_launcher">url_launcher</a></td>
        <td>Opening URLs and external apps</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/flutter_launcher_icons">flutter_launcher_icons</a></td>
        <td>Customizing app icons</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/uni_links">uni_links</a></td>
        <td>Deep linking in the app</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/lottie">lottie</a></td>
        <td>Rendering beautiful animations</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/synchronized">synchronized</a></td>
        <td>Synchronizing asynchronous operations</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/rename_app">rename_app</a></td>
        <td>Renaming the app package easily</td>
      </tr>
      <tr>
        <td><a href="https://pub.dev/packages/firebase_analytics">firebase_analytics</a></td>
        <td>Tracking user engagement and analytics</td>
      </tr>
    </tbody>
  </table>

  <hr>

  <h2>📜 License</h2>
  <p>This project is licensed under the <a href="LICENSE">MIT License</a>.</p>

  <hr>

  <h2>📚 Resources</h2>
  <p>For more information on Flutter:</p>
  <ul>
    <li><a href="https://docs.flutter.dev/">Flutter Documentation</a></li>
    <li><a href="https://pub.dev/">Flutter Packages</a></li>
  </ul>
</body>
</html>
