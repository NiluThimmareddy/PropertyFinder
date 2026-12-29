//
//  DeleteAccountViewController.swift
//  PropertyFinder
//
//  Created by ToqSoft on 28/12/26.
//

import UIKit

class DeleteAccountViewController: UIViewController {

    @IBOutlet weak var backButton: UIButton!
    @IBOutlet weak var deleteAccountTableview: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        registerDeleteAccountCell()
    }
    
func registerDeleteAccountCell() {
    deleteAccountTableview.register(UINib(nibName: "DeleteAccountTableViewCell", bundle: nil),forCellReuseIdentifier: "DeleteAccountTableViewCell")
    deleteAccountTableview.delegate = self
    deleteAccountTableview.dataSource = self
    }
    
    
    @IBAction func backButtonTapped(_ sender: UIButton) {
        
        dismiss(animated: true)
    }
    
}

extension DeleteAccountViewController : UITableViewDelegate, UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 4
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cellData = tableView.dequeueReusableCell(withIdentifier: "DeleteAccountTableViewCell") as! DeleteAccountTableViewCell
        return cellData
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 85
    }
}
