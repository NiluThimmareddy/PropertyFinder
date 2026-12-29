//
//  ProfileViewController.swift
//  PropertyFinder
//
//  Created by ToqSoft on 09/12/26.
//

import UIKit

class ProfileViewController: UIViewController {

    @IBOutlet weak var topView: UIView!
    @IBOutlet weak var profileImage: UIImageView!
    @IBOutlet weak var profileLetterLabel: UILabel!
    @IBOutlet weak var userNameLabel: UILabel!
    @IBOutlet weak var userEmailIdLabel: UILabel!
    @IBOutlet weak var userPhoneNumberLabel: UILabel!
    @IBOutlet weak var editProfileButton: UIButton!
    @IBOutlet weak var userVerifiedView: UIView!
    @IBOutlet weak var verifiedImage: UIImageView!
    @IBOutlet weak var verifiedLabel: UILabel!
    @IBOutlet weak var cameraView: UIView!
    @IBOutlet weak var uploadPhotoButton: UIButton!
    @IBOutlet weak var profileMenuTableView: UITableView!
    @IBOutlet weak var profileMenuTableViewHeight: NSLayoutConstraint!
    @IBOutlet weak var appVersionLabel: UILabel!
    
    
    var profileMenuData : [ProfileMenuModel] = [
        
        ProfileMenuModel(title: "Saved Searches", image: "bell"),
        ProfileMenuModel(title: "My Enquiries", image: "text.document"),
        ProfileMenuModel(title: "Appointments / Viewings", image: "calendar"),
        ProfileMenuModel(title: "Chat", image: "message"),
        ProfileMenuModel(title: "Notification Preferences", image: "bell"),
        ProfileMenuModel(title: "Account Settings", image: "gearshape"),
        ProfileMenuModel(title: "Logout", image: "rectangle.portrait.and.arrow.right")
    ]
    override func viewDidLoad() {
        super.viewDidLoad()

        registerProfileMenuTableViewCell()
        
      reloadTableViewAndUpdateHeight(profileMenuTableView, profileMenuTableViewHeight)
        
        topView.addLightShadow()
        profileImage.addLightShadow()
        cameraView.addLightShadow()
        
    }
    
    func registerProfileMenuTableViewCell() {
        
        profileMenuTableView.register(UINib(nibName: "ProfileMenuTableViewCell", bundle: nil), forCellReuseIdentifier: "ProfileMenuTableViewCell")
        profileMenuTableView.delegate = self
        profileMenuTableView.dataSource = self
        
        profileMenuTableView.rowHeight = UITableView.automaticDimension
        profileMenuTableView.estimatedRowHeight = 70
    }
    
    
    @IBAction func uploadPhotoButtonTapped(_ sender: UIButton) {
        
        
    }
    
    @IBAction func editProfileButtonTapped(_ sender: UIButton) {
        
        let editProfileVC = storyboard?.instantiateViewController(withIdentifier: "EditProfileViewController") as! EditProfileViewController
        editProfileVC.modalPresentationStyle = .fullScreen
        present(editProfileVC, animated: true)
        
    }
    
}
extension ProfileViewController : UITableViewDelegate, UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return profileMenuData.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cellData = tableView.dequeueReusableCell(withIdentifier: "ProfileMenuTableViewCell") as! ProfileMenuTableViewCell
      
        let profileModel = profileMenuData[indexPath.row]
        cellData.configureProfileMenuCell(with: profileModel)
        
        return cellData
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        let profileModel = profileMenuData[indexPath.row]
   
        switch profileModel.title{
            
        case "Saved Searches":
            let savedSearchVC = storyboard?.instantiateViewController(withIdentifier: "SavedSearchViewController") as! SavedSearchViewController
            savedSearchVC.modalPresentationStyle = .fullScreen
            present(savedSearchVC, animated: true)
            
        case "My Enquiries":
            let myEnquiryVC = storyboard?.instantiateViewController(withIdentifier: "MyEnquiryViewController") as! MyEnquiryViewController
            myEnquiryVC.modalPresentationStyle = .fullScreen
            present(myEnquiryVC, animated: true)
            
        case "Appointments / Viewings":
            let appointmentVC = storyboard?.instantiateViewController(withIdentifier: "AppointmentsViewController") as! AppointmentsViewController
            appointmentVC.modalPresentationStyle = .fullScreen
            present(appointmentVC, animated: true)
            
        case "Chat":
            let chatVC = storyboard?.instantiateViewController(withIdentifier: "ChatViewController") as! ChatViewController
            chatVC.modalPresentationStyle = .fullScreen
            present(chatVC, animated: true)
            
        case "Notification Preferences":
            let notificationVC = storyboard?.instantiateViewController(identifier: "NotificationPreferencesViewController") as! NotificationPreferencesViewController
            notificationVC.modalPresentationStyle = .fullScreen
            present(notificationVC, animated: true)
            
        case "Account Settings":
            let accountSettingVC = storyboard?.instantiateViewController(withIdentifier: "AccountSettingsViewController") as! AccountSettingsViewController
            accountSettingVC.modalPresentationStyle = .fullScreen
            present(accountSettingVC, animated: true)
            
        case "Logout":
            let logoutPopUpVC = storyboard?.instantiateViewController(withIdentifier: "LogoutPopUpViewController") as! LogoutPopUpViewController
            logoutPopUpVC.modalPresentationStyle = .overFullScreen
            logoutPopUpVC.modalTransitionStyle = .crossDissolve
            present(logoutPopUpVC, animated: true)
            
        default:
          break
        }
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 70
    }
}


