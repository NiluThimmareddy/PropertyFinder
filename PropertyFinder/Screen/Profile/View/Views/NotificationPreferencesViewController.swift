//
//  NotificationPreferencesViewController.swift
//  PropertyFinder
//
//  Created by ToqSoft on 14/12/26.
//

import UIKit

class NotificationPreferencesViewController: UIViewController {

    @IBOutlet weak var backButton: UIButton!
    @IBOutlet weak var notificationPreferenceTableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        registerNotificationPreferenceTableViewCell()

    }
    
    func registerNotificationPreferenceTableViewCell() {
        notificationPreferenceTableView.register(UINib(nibName: "NotificationPreferenceTableViewCell", bundle: nil), forCellReuseIdentifier: "NotificationPreferenceTableViewCell")
        notificationPreferenceTableView.delegate = self
        notificationPreferenceTableView.dataSource = self
    }
    

    @IBAction func backButtonTapped(_ sender: UIButton) {
        dismiss(animated: true)
    }
    
}

extension NotificationPreferencesViewController : UITableViewDelegate, UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 7
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cellData = tableView.dequeueReusableCell(withIdentifier: "NotificationPreferenceTableViewCell") as! NotificationPreferenceTableViewCell
        return cellData
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100
    }
}
