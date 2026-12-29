//
//  EditProfileViewController.swift
//  PropertyFinder
//
//  Created by ToqSoft on 10/12/26.
//

import UIKit

class EditProfileViewController: UIViewController {

    @IBOutlet weak var backButton: UIButton!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var profileImage: UIImageView!
    @IBOutlet weak var cameraView: UIView!
    @IBOutlet weak var uploadPhotoButton: UIButton!
    @IBOutlet weak var changePhotoLabel: UILabel!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var emailLabel: UILabel!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var phoneNumberLabel: UILabel!
    @IBOutlet weak var phoneNumberTextField: UITextField!
    @IBOutlet weak var saveChangeButton: UIButton!
    @IBOutlet weak var cancelButton: UIButton!
  
    override func viewDidLoad() {
        super.viewDidLoad()
        
        profileImage.addLightShadow()
        cameraView.addLightShadow()
        
        setupTextFieldsLeftIcon(textField: nameTextField, iconName: "person")
        setupTextFieldsLeftIcon(textField: emailTextField, iconName: "envelope")
        setupTextFieldsLeftIcon(textField: phoneNumberTextField, iconName: "phone")
      
    }
    
    func setupTextFieldsLeftIcon(textField : UITextField, iconName : String){
        
        let iconContainterView = UIView(frame: CGRect(x: 0, y: 0, width: 50, height: 25))
        let iconImageView = UIImageView(image: UIImage(systemName: iconName))
        iconImageView.frame = CGRect(x: 15, y: 0, width: 20, height: 20)
        iconImageView.tintColor = UIColor(hex: "#94A3B8")
        iconImageView.contentMode = .scaleAspectFit
        
        iconContainterView.addSubview(iconImageView)
        textField.leftView = iconContainterView
        textField.leftViewMode = .always
       
    }

    @IBAction func backButtonTapped(_ sender: UIButton) {
        
        dismiss(animated: true)
    }
    
    @IBAction func saveChangeButtonTapped(_ sender: UIButton) {
      
        
    }
    
    @IBAction func cancelButtonTapped(_ sender: UIButton) {
        
        dismiss(animated: true)
    }
    
}
