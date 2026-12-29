//
//  AccountSettingsViewController.swift
//  PropertyFinder
//
//  Created by ToqSoft on 14/12/26.
//

import UIKit

class AccountSettingsViewController: UIViewController {

    @IBOutlet weak var backButton: UIButton!
    @IBOutlet weak var accountSettingsTableView: UITableView!
    
    var accountSettingsData : [AccountSettingsModel] = [
        
        AccountSettingsModel(iconImage: "house", title: "Property Preferences"),
        AccountSettingsModel(iconImage: "doc.text", title: "About & Legal Information"),
        AccountSettingsModel(iconImage: "gearshape", title: "Account Management")
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        registerAccountSettingTableviewCell()

        
    }
    
    func registerAccountSettingTableviewCell(){
        
        accountSettingsTableView.register(UINib(nibName: "AccountSettingsTableViewCell", bundle: nil), forCellReuseIdentifier: "AccountSettingsTableViewCell")
        accountSettingsTableView.delegate = self
        accountSettingsTableView.dataSource = self
    }

    @IBAction func backButtonTapped(_ sender: UIButton) {
        dismiss(animated: true)
    }
    
}

extension AccountSettingsViewController : UITableViewDelegate, UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return accountSettingsData.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cellData = tableView.dequeueReusableCell(withIdentifier: "AccountSettingsTableViewCell") as! AccountSettingsTableViewCell
        let accountModel = accountSettingsData[indexPath.row]
        cellData.configureAccountSettingTablevieCell(with: accountModel)
        return cellData
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let accountModel = accountSettingsData[indexPath.row]
        
        switch accountModel.title{
        case "Property Preferences":
            let propertyPreferenceVC = storyboard?.instantiateViewController(withIdentifier: "PropertyPreferenceViewController") as! PropertyPreferenceViewController
            propertyPreferenceVC.modalPresentationStyle = .fullScreen
            present(propertyPreferenceVC, animated: true)
            
        case "About & Legal Information":
            let aboutAndLegalVC = storyboard?.instantiateViewController(withIdentifier: "AboutAndLegalInfoViewController") as! AboutAndLegalInfoViewController
            aboutAndLegalVC.modalPresentationStyle = .fullScreen
            present(aboutAndLegalVC, animated: true)
            
        case "Account Management":
            let accountMangementVC = storyboard?.instantiateViewController(withIdentifier: "AccountManagementViewController") as! AccountManagementViewController
            accountMangementVC.modalPresentationStyle = .fullScreen
            present(accountMangementVC, animated: true)
            
        default:
            break
        }
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 85
    }
}
