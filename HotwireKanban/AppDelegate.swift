import HotwireNative
import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {

        Hotwire.loadPathConfiguration(from: [
            .file(Bundle.main.url(forResource: "path-configuration", withExtension: "json")!),
            .server(URL(string: "\(KanbanBoard.current.url)/configurations/ios_v1.json")!)
        ])

        // Set configuration options
        #if DEBUG
        Hotwire.config.debugLoggingEnabled = true
        #endif

        Hotwire.config.applicationUserAgentPrefix = "Kanban Boards;"

        // Register bridge components
        Hotwire.registerBridgeComponents([
            ButtonComponent.self,
            FormComponent.self
        ])

        return true
    }

    // MARK: UISceneSession Lifecycle

    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
    }
}
