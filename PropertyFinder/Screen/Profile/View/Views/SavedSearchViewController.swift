//
//  SavedSearchViewController.swift
//  PropertyFinder
//
//  Created by ToqSoft on 10/12/26.
//

import UIKit

class SavedSearchViewController: UIViewController {

    @IBOutlet weak var backButton: UIButton!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var searchCountView: UIView!
    @IBOutlet weak var searchCountLabel: UILabel!
    @IBOutlet weak var savedPropertyTableView: UITableView!
    @IBOutlet weak var savedPropertyTableViewHeight: NSLayoutConstraint!
    
    
    var savedSearchData : [SavedSearchModel] = [
        
        SavedSearchModel(title: "Abu Roumman & Malki Luxury", type: "Apartment • High Tier", locationIcon: "ic_mapIcon", location: "Abu Roumman & Malki, Damascus", image: "im_luxury", price: "$ 1.2M – 2.0M / mo", bedroom: 3, bathroom: 2, area: "180 – 240 m²", areaIcon: "righttriangle", newListing: 14, priceDrop: 2, updatedTime: "Updated 15 mins ago", isSwitchOn: false),
        
        SavedSearchModel(title: "Al-Rawda & Mezzeh Villas", type: "Private Villa • Freehold", locationIcon: "ic_mapIcon", location: "Al-Rawda & West Mezzeh", image: "im_villa", price: "$ 4.5M – 8.0M", bedroom: 4, bathroom: 3, area: "320 – 500 m²", areaIcon: "righttriangle", newListing: 6, priceDrop: 0, updatedTime: "Updated 4 hours ago", isSwitchOn: false),
        
        SavedSearchModel(title: "Diplomatic Quarter Duplexes", type: "Duplex • Secure Zone", locationIcon: "ic_mapIcon", location: "Diplomatic Enclave, Malki", image: "im_duplex", price: "$ 2.5M – 4.0M / mo", bedroom: 3, bathroom: 3, area: "210 – 300 m²", areaIcon: "righttriangle", newListing: 0, priceDrop: 0, updatedTime: "Updated yesterday", isSwitchOn: false)
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()

        registerTableViewCell()
        searchCountLabel.text = "\(savedSearchData.count) Saved Searches"
        
        reloadTableViewAndUpdateHeight(savedPropertyTableView, savedPropertyTableViewHeight)
    }
    
    func registerTableViewCell() {
        savedPropertyTableView.register(UINib(nibName: "SavedSearchTableViewCell", bundle: nil), forCellReuseIdentifier: "SavedSearchTableViewCell")
        savedPropertyTableView.delegate = self
        savedPropertyTableView.dataSource = self
        
        savedPropertyTableView.rowHeight = UITableView.automaticDimension
        savedPropertyTableView.estimatedRowHeight = 390
    }
    
    @IBAction func backButtonTapped(_ sender: UIButton) {
        
        dismiss(animated: true)
    }
    
}
extension SavedSearchViewController : UITableViewDelegate, UITableViewDataSource{
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return savedSearchData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cellData = tableView.dequeueReusableCell(withIdentifier: "SavedSearchTableViewCell") as! SavedSearchTableViewCell
        let savedDate = savedSearchData[indexPath.row]
        cellData.configureSavedSearchCell(with: savedDate, isSwitchOn: false)
        
        return cellData
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 390
    }
}
