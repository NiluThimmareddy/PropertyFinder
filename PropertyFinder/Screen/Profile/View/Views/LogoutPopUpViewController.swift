//
//  LogoutPopUpViewController.swift
//  PropertyFinder
//
//  Created by ToqSoft on 10/12/26.
//

import UIKit

class LogoutPopUpViewController: UIViewController {
    
    @IBOutlet var backView: UIView!
    @IBOutlet weak var popUpView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var stayLoginButton: UIButton!
    @IBOutlet weak var logoutButton: UIButton!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        stayLoginButton.addLightShadow()

        setUpPopupView()
    }
    
    func setUpPopupView() {
        
        backView.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        popUpView.layer.cornerRadius = 16
        popUpView.clipsToBounds = true
    }
    
    @IBAction func stayLoginButtonTapped(_ sender: UIButton) {

        dismiss(animated: true)
      
    }
    
    @IBAction func logoutButtonTapped(_ sender: UIButton) {
        
    }
    
}
