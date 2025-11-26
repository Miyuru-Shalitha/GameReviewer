//
//  SceneDelegate.swift
//  GameReviewer
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }
        
        window = UIWindow(windowScene: windowScene)
        
        // Check if user is authenticated
        let isAuthenticated = AuthService.shared.isUserLoggedIn()
        
        let rootViewController: UIViewController
        if isAuthenticated {
            // Show main app
            rootViewController = createMainTabBarController()
        } else {
            // Show login
            rootViewController = createAuthNavigationController()
        }
        
        window?.rootViewController = rootViewController
        window?.makeKeyAndVisible()
    }
    
    // MARK: - Navigation Setup
    
    private func createAuthNavigationController() -> UINavigationController {
        let loginVC = LoginViewController()
        let navController = UINavigationController(rootViewController: loginVC)
        navController.navigationBar.prefersLargeTitles = false
        return navController
    }
    
    private func createMainTabBarController() -> UINavigationController {
        let homeVC = HomeViewController()
        let navController = UINavigationController(rootViewController: homeVC)
        navController.navigationBar.prefersLargeTitles = false
        return navController
    }
    
    // MARK: - Public Methods
    
    func switchToMainInterface() {
        let mainVC = createMainTabBarController()
        window?.rootViewController = mainVC
        
        // Animate transition
        UIView.transition(with: window!, duration: 0.3, options: .transitionCrossDissolve, animations: nil, completion: nil)
    }
    
    func switchToAuthInterface() {
        let authVC = createAuthNavigationController()
        window?.rootViewController = authVC
        
        // Animate transition
        UIView.transition(with: window!, duration: 0.3, options: .transitionCrossDissolve, animations: nil, completion: nil)
    }

    func sceneDidDisconnect(_ scene: UIScene) {
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
    }

    func sceneWillResignActive(_ scene: UIScene) {
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
    }
}
