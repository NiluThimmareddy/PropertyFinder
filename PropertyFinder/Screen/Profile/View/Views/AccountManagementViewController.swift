//
//  AccountManagementViewController.swift
//  PropertyFinder
//
//  Created by ToqSoft on 22/12/26.
//

import UIKit

class AccountManagementViewController: UIViewController {
    
    @IBOutlet weak var backButton: UIButton!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var accountManagementTableView: UITableView!
    @IBOutlet weak var signOutButton: UIButton!
    @IBOutlet weak var deleteAccountButton: UIButton!
    
    var accountMangaementData : [AccountManagementModel] = [
        
        AccountManagementModel(icon: "person", title: "Account Status", status: "Active & Compliant", data: ""),
        AccountManagementModel(icon: "calendar", title: "Registered Since", status: "", data: "12 Jan 2024")
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()

        registerAccountManagementTableviewCell()
       
    }
    
    func registerAccountManagementTableviewCell(){
        
        accountManagementTableView.register(UINib(nibName: "AccountManagementTableViewCell", bundle: nil),forCellReuseIdentifier: "AccountManagementTableViewCell")
        accountManagementTableView.delegate = self
        accountManagementTableView.dataSource = self
        
    }
    
    @IBAction func backButtonTapped(_ sender: UIButton) {
        
        dismiss(animated: true)
    }
    
    @IBAction func signOutButtonTapped(_ sender: UIButton) {
        
        let signOutVC = storyboard?.instantiateViewController(withIdentifier: "SignOutDevicesViewController") as! SignOutDevicesViewController
    
        if let sheet = signOutVC.sheetPresentationController{
            sheet.detents = [.custom(resolver: { context in
                return context.maximumDetentValue * 0.90
            })]
            sheet.prefersGrabberVisible = true
            sheet.preferredCornerRadius = 24
        }
        signOutVC.modalPresentationStyle = .pageSheet

        present(signOutVC, animated: true)
        
    }
    
    @IBAction func deleteAccountButtonTapped(_ sender: UIButton) {
        
        let deleteAccountVC = storyboard?.instantiateViewController(withIdentifier: "DeleteAccountViewController") as! DeleteAccountViewController
        deleteAccountVC.modalPresentationStyle = .fullScreen
        present(deleteAccountVC, animated: true)
    }
    
}
extension AccountManagementViewController : UITableViewDelegate, UITableViewDataSource{
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return accountMangaementData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cellData = tableView.dequeueReusableCell(withIdentifier: "AccountManagementTableViewCell") as! AccountManagementTableViewCell
        let accountData = accountMangaementData[indexPath.row]
        cellData.configureAccountManagementCell(with: accountData)
        return cellData
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100
    }
}
