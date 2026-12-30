//
//  RequestViewingVC.swift
//  PropertyFinder
//
//  Created by Toqsoft on 29/12/26.
//

import UIKit

class RequestViewingVC: UIViewController {

    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var insideScrollView: UIView!
    @IBOutlet weak var sheduleAnInPersonViewingLabel: UILabel!
    @IBOutlet weak var dismissButton: UIButton!
    @IBOutlet weak var preferredView: UIView!
    @IBOutlet weak var preferredDateLabel: UILabel!
    @IBOutlet weak var preferredDateTableView: UITableView!
    @IBOutlet weak var contactInformationLabel: UILabel!
    @IBOutlet weak var yourContactNameLabel: UILabel!
    @IBOutlet weak var contactPersonnameTF: UITextField!
    @IBOutlet weak var countryCodeButton: UIButton!
    @IBOutlet weak var phoneNumTF: UITextField!
    @IBOutlet weak var cancelbutton: UIButton!
    @IBOutlet weak var confirmRequestButton: UIButton!
    
    let preferredDates: [PreferredDate] = [
        PreferredDate(date: "Tomorrow", time: "10:00 AM"),
        PreferredDate(date: "Thu, Oct 24", time: "02:30 PM"),
        PreferredDate(date: "Fri, Oct 25", time: "11:00 AM")
    ]
    
    var selectedIndex: Int?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        preferredDateTableView.register(UINib(nibName: "RequestViewingTVC", bundle: nil), forCellReuseIdentifier: "RequestViewingTVC")
    }

    @IBAction func dismissButtonAction(_ sender: Any) {
        self.dismiss(animated: true)
    }
    
    @IBAction func cancelButtonAction(_ sender: Any) {
        self.dismiss(animated: true)
    }
    
    @IBAction func confirmRequestButtonAction(_ sender: Any) {
        let vc = storyboard?.instantiateViewController(withIdentifier: "RequestViewingConfirmVC") as! RequestViewingConfirmVC
        vc.modalPresentationStyle = .pageSheet
        if let sheet = vc.sheetPresentationController {
            sheet.detents = [
                .custom { context in
                    context.maximumDetentValue * 1
                }
            ]
            sheet.prefersGrabberVisible = true
            sheet.preferredCornerRadius = 25
        }
        present(vc, animated: true)
    }
    
}

extension RequestViewingVC : UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return preferredDates.count
    }
    
    func tableView(_ tableView: UITableView,cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "RequestViewingTVC",for: indexPath) as! RequestViewingTVC
        cell.selectionStyle = .none
        let preferredDate = preferredDates[indexPath.row]
        cell.configure(_with: preferredDate,isSelected: selectedIndex == indexPath.row)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 68
    }
    
    func tableView(_ tableView: UITableView,didSelectRowAt indexPath: IndexPath) {
        selectedIndex = indexPath.row
        tableView.reloadData()
    }
}
