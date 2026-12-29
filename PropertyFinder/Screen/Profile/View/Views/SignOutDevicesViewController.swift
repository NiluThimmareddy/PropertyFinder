//
//  SignOutDevicesViewController.swift
//  PropertyFinder
//
//  Created by ToqSoft on 29/12/26.
//

import UIKit

class SignOutDevicesViewController: UIViewController {

    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var closeButton: UIButton!
    
    
    @IBOutlet weak var currentActiveDeviceView: UIView!
    
    @IBOutlet weak var signOutDeviceTableView: UITableView!
    
    
    
    
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
       setupPopupView()
        currentActiveDeviceView.addLightShadow()
        registerSignOutDevicesCell()
       
    }
    
    func setupPopupView(){
        view.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        backView.backgroundColor = .white
        backView.cornerRadius = 24
        backView.clipsToBounds = true
    }
    
    func registerSignOutDevicesCell() {
        signOutDeviceTableView.register(UINib(nibName: "SignOutDevicesTableViewCell", bundle: nil), forCellReuseIdentifier: "SignOutDevicesTableViewCell")
        signOutDeviceTableView.delegate = self
        signOutDeviceTableView.dataSource = self
    }

    @IBAction func closeButtonTapped(_ sender: UIButton) {
        
        dismiss(animated: true)
    }
}
extension SignOutDevicesViewController : UITableViewDelegate, UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 6
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cellData = tableView.dequeueReusableCell(withIdentifier: "SignOutDevicesTableViewCell") as! SignOutDevicesTableViewCell
        return cellData
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 120
    }
}
