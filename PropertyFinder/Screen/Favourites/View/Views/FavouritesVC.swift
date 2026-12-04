//
//  FavouritesVC.swift
//  PropertyFinder
//
//  Created by Toqsoft on 04/12/26.
//

import UIKit

class FavouritesVC: UIViewController {

    @IBOutlet weak var topView: UIView!
    @IBOutlet weak var favouriteLabel: UILabel!
    @IBOutlet weak var sortButton: UIButton!
    @IBOutlet weak var savedPropertiesLabel: UILabel!
    @IBOutlet weak var saveSearchAlertView: UIView!
    @IBOutlet weak var activeSearchInstantLabel: UILabel!
    @IBOutlet weak var viewButton: UIButton!
    @IBOutlet weak var filterButton: UIButton!
    @IBOutlet weak var favouritesTableView: UITableView!
    @IBOutlet weak var favouritesTableViewHeightConstraint: NSLayoutConstraint!
    
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction func viewButtonAction(_ sender: Any) {
    }
    
    @IBAction func filterButtonAction(_ sender: Any) {
    }
    
    
    
}
