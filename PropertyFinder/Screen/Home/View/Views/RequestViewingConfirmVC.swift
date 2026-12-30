//
//  RequestViewingConfirmVC.swift
//  PropertyFinder
//
//  Created by Toqsoft on 30/12/26.
//

import UIKit

class RequestViewingConfirmVC: UIViewController {

    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var insideScrollView: UIView!
    @IBOutlet weak var dismissButton: UIButton!
    @IBOutlet weak var listingAgentLabel: UILabel!
    @IBOutlet weak var propertyImgView: UIImageView!
    @IBOutlet weak var refIdLabel: UILabel!
    @IBOutlet weak var greenTabooLabel: UILabel!
    @IBOutlet weak var propertyNameLabel: UILabel!
    @IBOutlet weak var locationLabel: UILabel!
    @IBOutlet weak var propertyPriceLabel: UILabel!
    @IBOutlet weak var appointmentStatusView: UIView!
    @IBOutlet weak var dotView: UIView!
    @IBOutlet weak var statusLabel: UILabel!
    @IBOutlet weak var dateAndTimeLabel: UILabel!
    @IBOutlet weak var appointmentLocationLabel: UILabel!
    @IBOutlet weak var meetingLocationBuildingLabel: UILabel!
    @IBOutlet weak var meetingLocationLabel: UILabel!
    @IBOutlet weak var agentNameLabel: UILabel!
    @IBOutlet weak var agentIdLabel: UILabel!
    @IBOutlet weak var chatButton: UIButton!
    @IBOutlet weak var viewInMyAppointmentsButton: UIButton!
    @IBOutlet weak var backToPropertyDetailsButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    @IBAction func dismissButtonAction(_ sender: Any) {
        self.dismiss(animated: true)
    }
    
    @IBAction func chatButtonAction(_ sender: Any) {
    }
    
    @IBAction func viewInMyAppointmentsButtonAction(_ sender: Any) {
    }
    
    @IBAction func backToPropertyDetailsButtonAction(_ sender: Any) {
    }
    
}
