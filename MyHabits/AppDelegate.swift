//
//  AppDelegate.swift
//  MyHabits
//
//  Created by MAXIM GORNOSTAEV on 29.08.2025.
//

import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil
    ) -> Bool {
        
        window = UIWindow(frame: UIScreen.main.bounds)

        // Привычки
        let habitsVC = UINavigationController(rootViewController: HabitsViewController())
        habitsVC.tabBarItem = UITabBarItem(
            title: "Привычки",
            image: UIImage(systemName: "list.bullet"),
            tag: 0
        )

        // Инфо
        let infoVC = UINavigationController(rootViewController: InfoViewController())
        infoVC.tabBarItem = UITabBarItem(
            title: "Инфо",
            image: UIImage(systemName: "info.circle"),
            tag: 1
        )

        // TabBarController
        let tabBarController = UITabBarController()
        tabBarController.viewControllers = [habitsVC, infoVC]

        window?.rootViewController = tabBarController
        window?.makeKeyAndVisible()
        
        return true
    }
}
