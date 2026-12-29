//
//  OnboardViewController.swift
//  PropertyFinder
//
//  Created by ToqSoft on 25/11/26.
//

import UIKit

class OnboardViewController: UIViewController {

    @IBOutlet weak var onBoardCollectionView: UICollectionView!
    @IBOutlet weak var skipButton: UIButton!
    @IBOutlet weak var onBoardImage: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var bottomView: UIView!
    @IBOutlet weak var onboardPageController: UIPageControl!
    @IBOutlet weak var onBoardNextButton: UIButton!
    @IBOutlet weak var onBoardCornerImage: UIImageView!
    
    
    var onBoardData: [OnboardModel] = [

        OnboardModel(image: "im_Onboard1",title: "Find Your Dream Home",description: "Discover the best properties in your favorite locations."),

        OnboardModel(image: "im_Onboard2",title: "Explore Properties",description: "Search, filter and discover properties that suit your needs."),

        OnboardModel(image: "im_Onboard3",title: "Connect & Move Forward",description: "Get in touch with property owners and agents effortlessly.")
    ]

    var currentPage = 0

    override func viewDidLoad() {
        super.viewDidLoad()
        
        onBoardNextButton.layer.cornerRadius = 12
        skipButton.layer.cornerRadius = 6
        
        setUpPageController()
        setUpSwipeGestures()
        updateOnboardingUI()
    }

    func setUpPageController() {
        onboardPageController.numberOfPages = onBoardData.count
        onboardPageController.currentPage = currentPage
    }

    func updateOnboardingUI() {
        guard onBoardData.indices.contains(currentPage) else {
            return
        }

        let model = onBoardData[currentPage]
        onBoardImage.image = UIImage(named: model.image)
        titleLabel.text = model.title
        descriptionLabel.text = model.description
        onboardPageController.currentPage = currentPage
        let isLastPage = currentPage == onBoardData.count - 1
        onBoardNextButton.setTitle(
            isLastPage ? "Get Started" : "Next",
            for: .normal
        )
        skipButton.isHidden = isLastPage
    }


    func goToNextPage() {
        if currentPage < onBoardData.count - 1 {
            currentPage += 1
            updateOnboardingUI()
        } else {
            navigateToHomeScreen()
        }
    }


    func goToPreviousPage() {
        if currentPage > 0 {
            currentPage -= 1
            updateOnboardingUI()
        }
    }

    @IBAction func onBoardButtonNextButtonTapped(_ sender: UIButton) {
        goToNextPage()
    }

    @IBAction func skipButtonTapped(_ sender: UIButton) {
        navigateToHomeScreen()
    }


    func setUpSwipeGestures() {

        let swipeLeft = UISwipeGestureRecognizer(
            target: self,
            action: #selector(handleSwipe(_:))
        )

        swipeLeft.direction = .left
        view.addGestureRecognizer(swipeLeft)

        let swipeRight = UISwipeGestureRecognizer(
            target: self,
            action: #selector(handleSwipe(_:))
        )

        swipeRight.direction = .right
        view.addGestureRecognizer(swipeRight)
    }

    @objc func handleSwipe(_ gesture: UISwipeGestureRecognizer) {

        if gesture.direction == .left {

            // Swipe left only moves to the next onboarding page
            if currentPage < onBoardData.count - 1 {
                currentPage += 1
                updateOnboardingUI()
            }

        } else if gesture.direction == .right {

            // Swipe right moves to the previous onboarding page
            if currentPage > 0 {
                currentPage -= 1
                updateOnboardingUI()
            }
        }
    }

    func navigateToHomeScreen() {
        let storyboard = UIStoryboard(name: "CustomTabBar", bundle: nil)
        guard let homeVC = storyboard.instantiateViewController(withIdentifier: "CustomTabBarController"
        ) as? CustomTabBarController else {
            return
        }
        homeVC.modalPresentationStyle = .fullScreen
        present(homeVC, animated: true)
    }
}
