import UIKit
import Flutter
import GoogleMaps
import Firebase

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Initialize Firebase
    FirebaseConfiguration.shared.setLoggerLevel(.debug)
    FirebaseApp.configure()
    
    GMSServices.provideAPIKey("YOUR_GOOGLE_MAPS_API_KEY")

    // Call to super's method
    super.application(application, didFinishLaunchingWithOptions: launchOptions)
    return true
  }
}
