//
//  SwiftCartTabBarController.swift
//  SwiftCart
//
//  Created by Sandeep on 19/08/25.
//

import UIKit

class SwiftCartTabBarController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()
        setupTabBar()
        // Do any additional setup after loading the view.
    }
    
    private func setupTabBar() {
        let homeVC = UINavigationController(rootViewController: SwiftCartHomeViewController())
        homeVC.tabBarItem = UITabBarItem(title: "Home", image: UIImage(systemName: "house"), tag: 0)
        
              let cartVC = UINavigationController(rootViewController: SwiftCartViewController())
        cartVC.tabBarItem = UITabBarItem(title: "Cart", image: UIImage(systemName: "cart"), tag: 1)
        
        let profileVC = UINavigationController(rootViewController: SwiftCartProfileViewController())
        profileVC.tabBarItem = UITabBarItem(title: "Profile", image: UIImage(systemName: "person"), tag: 2)
        
        self.viewControllers = [homeVC, cartVC, profileVC]
        self.tabBar.unselectedItemTintColor = UIColor.gray
        self.tabBar.tintColor = .systemGreen
    }

}
