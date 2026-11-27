//
//  CustomTabBarController.swift
//  PropertyFinder
//
//  Created by Toqsoft on 23/11/26.
//


import UIKit

class CustomTabBarController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()
        setupTabBar()
    }

    private func setupTabBar() {

        // Home
        let homeSB = UIStoryboard(name: "Home", bundle: nil)
        let homeVC = homeSB.instantiateInitialViewController()!

        homeVC.tabBarItem = UITabBarItem(
            title: "Home",
            image: UIImage(systemName: "house"),
            selectedImage: UIImage(systemName: "house.fill")
        )

        // Profile
        let profileSB = UIStoryboard(name: "Profile", bundle: nil)
        let profileVC = profileSB.instantiateInitialViewController()!

        profileVC.tabBarItem = UITabBarItem(
            title: "Profile",
            image: UIImage(systemName: "person.crop.circle"),
            selectedImage: UIImage(systemName: "person.crop.circle.fill")
        )

        // Favorites
        // let favoritesSB = UIStoryboard(name: "Favorites", bundle: nil)
        // let favoritesVC = favoritesSB.instantiateInitialViewController()!

        // Appointments
        // let appointmentsSB = UIStoryboard(name: "Appointments", bundle: nil)
        // let appointmentsVC = appointmentsSB.instantiateInitialViewController()!

        viewControllers = [
            homeVC,
            profileVC
        ]

        // Tab bar colors
        tabBar.tintColor = UIColor.label
        tabBar.unselectedItemTintColor = UIColor.label
    }
}
