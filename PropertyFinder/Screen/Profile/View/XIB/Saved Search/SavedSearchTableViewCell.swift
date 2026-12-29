//
//  SavedSearchTableViewCell.swift
//  PropertyFinder
//
//  Created by ToqSoft on 11/12/26.
//

import UIKit

class SavedSearchTableViewCell: UITableViewCell {
    
    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var alertSwitch: UISwitch!
    @IBOutlet weak var switchTitleLabel: UILabel!
    @IBOutlet weak var propertyNameLabel: UILabel!
    @IBOutlet weak var propertyTypeLabel: UILabel!
    @IBOutlet weak var locationImage: UIImageView!
    @IBOutlet weak var locationNameLabel: UILabel!
    @IBOutlet weak var separatorView1: UIView!
    @IBOutlet weak var propertyImage: UIImageView!
    @IBOutlet weak var pricePerMonthLabel: UILabel!
    @IBOutlet weak var bedroomsLabel: UILabel!
    @IBOutlet weak var separatorLabel: UILabel!
    @IBOutlet weak var bathroomsLabel: UILabel!
    @IBOutlet weak var scaleImage: UIImageView!
    @IBOutlet weak var propertySizeLabel: UILabel!
    @IBOutlet weak var separatorView2: UIView!
    @IBOutlet weak var newListingView: UIView!
    @IBOutlet weak var newListingIconImage: UIImageView!
    @IBOutlet weak var newListingCountLabel: UILabel!
    @IBOutlet weak var priceDropView: UIView!
    @IBOutlet weak var priceDropIconImage: UIImageView!
    @IBOutlet weak var priceDropCountLabel: UILabel!
    @IBOutlet weak var updateIconImage: UIImageView!
    @IBOutlet weak var updatedTimeLabel: UILabel!
    @IBOutlet weak var separatorView3: UIView!
    @IBOutlet weak var editButton: UIButton!
    @IBOutlet weak var deleteButton: UIButton!
    @IBOutlet weak var viewResultsButton: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        backView.addLightShadow()
        
    }

    func configureSavedSearchCell(with model : SavedSearchModel, isSwitchOn : Bool){
        
        propertyNameLabel.text = model.title
        propertyTypeLabel.text = model.type
        alertSwitch.isOn = model.isSwitchOn
        locationImage.image = UIImage(named: model.locationIcon)
        locationNameLabel.text = model.location
        propertyImage.image = UIImage(named: model.image)
        pricePerMonthLabel.text = model.price
        bedroomsLabel.text = "\(model.bedroom) Beds"
        bathroomsLabel.text = "\(model.bathroom) Baths"
        propertySizeLabel.text = model.area
        newListingCountLabel.text = "\(model.newListing) New Listings"
        priceDropCountLabel.text = "\(model.priceDrop) Price drops this week"
        updatedTimeLabel.text = model.updatedTime
        
        updateCellUI(isSwitchOn: isSwitchOn)
        
    }
    
    func updateCellUI(isSwitchOn : Bool){
        
        if isSwitchOn{
            alertSwitch.onTintColor = UIColor(hex: "#CBD5E1")
            switchTitleLabel.text = "Alerts On"
            alertSwitch.onTintColor = UIColor(hex: "#0F766E")
            switchTitleLabel.text = "Alerts On"
            switchTitleLabel.textColor = UIColor(hex: "#0F766E")
            locationImage.tintColor = UIColor(hex: "#0F766E")
            viewResultsButton.backgroundColor = UIColor(hex: "#1E3A5F")
            viewResultsButton.tintColor = .white
            newListingView.backgroundColor = UIColor(hex: "#CCFBF1")
            newListingView.layer.borderWidth = 0
            newListingIconImage.tintColor = UIColor(hex: "#0D5E57")
            newListingCountLabel.textColor = UIColor(hex: "#0D5E57")
            
        }else{
            alertSwitch.onTintColor = UIColor(hex: "#CBD5E1")
            switchTitleLabel.text = "Alerts Off"
            switchTitleLabel.textColor = UIColor(hex: "#CBD5E1")
            locationImage.tintColor = UIColor(hex: "#64748B")
            viewResultsButton.backgroundColor = UIColor(hex: "#F1F5F9")
            viewResultsButton.tintColor = UIColor(hex: "#1E3A5F")
            newListingView.backgroundColor = UIColor(hex: "#F1F5F9")
            newListingIconImage.tintColor = UIColor(hex: "#64748B")
            newListingView.layer.borderColor = UIColor(hex: "#E2E8F0").cgColor
            newListingView.layer.borderWidth = 1
            newListingCountLabel.textColor = UIColor(hex: "#64748B")
        }
    }

    @IBAction func switchDidChange(_ sender: UISwitch) {
        
        
        updateCellUI(isSwitchOn: sender.isOn)

    }
    
    @IBAction func editButtonTapped(_ sender: UIButton) {
        

    }
    
    
    @IBAction func deleteButtonTapped(_ sender: UIButton) {
        
    }
    
    @IBAction func viewResultsButtonTapped(_ sender: UIButton) {
        
    }
}
