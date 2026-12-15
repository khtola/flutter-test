import Flutter
import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
  var window: UIWindow?

  func scene(
    _ scene: UIScene,
    willConnectTo session: UISceneSession,
    options connectionOptions: UIScene.ConnectionOptions
  ) {
    guard let windowScene = scene as? UIWindowScene else { return }

    if window == nil {
      let flutterViewController = FlutterViewController(project: nil, nibName: nil, bundle: nil)
      let newWindow = UIWindow(windowScene: windowScene)
      newWindow.rootViewController = flutterViewController
      window = newWindow
      newWindow.makeKeyAndVisible()
    }

    guard let controller = window?.rootViewController as? FlutterViewController else { return }
    (UIApplication.shared.delegate as? FlutterAppDelegate)?.window = window
    GeneratedPluginRegistrant.register(with: controller)
  }
}
