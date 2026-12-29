//
//  AboutAndLegalInfoViewController.swift
//  PropertyFinder
//
//  Created by ToqSoft on 22/12/26.
//

import UIKit

class AboutAndLegalInfoViewController: UIViewController {

    @IBOutlet weak var backButton: UIButton!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var aboutAndLegalInfoTableview: UITableView!
    

    var aboutAndLegalInfoData : [AboutAndLegalInfoModel] = [
        
        AboutAndLegalInfoModel(icon: "info.circle", title: "About Us", description: "Learn more about RealEstate, our platform, and our mission."),
        AboutAndLegalInfoModel(icon: "document", title: "Terms & Conditions", description: "Read the terms and conditions for using our platform."),
        AboutAndLegalInfoModel(icon: "checkmark.shield", title: "Privacy Policy", description: "Understand how we collect, use,and protect your personal information.")
    ]
    override func viewDidLoad() {
        super.viewDidLoad()
        
        registerAboutAndLegalInfoTableviewCell()
       
    }
    
    func registerAboutAndLegalInfoTableviewCell(){
        aboutAndLegalInfoTableview.register(UINib(nibName: "AboutAndLegalInfoTableViewCell", bundle: nil), forCellReuseIdentifier: "AboutAndLegalInfoTableViewCell")
        aboutAndLegalInfoTableview.delegate = self
        aboutAndLegalInfoTableview.dataSource = self
    }
 
    @IBAction func backButtonTapped(_ sender: UIButton) {
        
        dismiss(animated: true)
    }
    
}

extension AboutAndLegalInfoViewController : UITableViewDelegate, UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return aboutAndLegalInfoData.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cellData = tableView.dequeueReusableCell(withIdentifier: "AboutAndLegalInfoTableViewCell") as! AboutAndLegalInfoTableViewCell
        
        let aboutLegalData = aboutAndLegalInfoData[indexPath.row]
        cellData.configureAboutAndLegalInfoCell(with: aboutLegalData)
        return cellData
        
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100
    }
}
