//
//  SceneDelegate.swift
//  WeatherApp
//
//  Created by Emircan Özer on 17.03.2026.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    
    var window: UIWindow?
    var coordinator : AppCoordinator?
    
    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
       
        
        guard let windowScene = (scene as? UIWindowScene) else { return }

               let navigationController = UINavigationController()

               coordinator = AppCoordinator(navigationController: navigationController)
               coordinator?.start()

               window = UIWindow(windowScene: windowScene)
               window?.rootViewController = navigationController
               window?.makeKeyAndVisible()
    }
    
}
