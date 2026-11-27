//
//  FeaturedPropertiesTVC.swift
//  PropertyFinder
//
//  Created by Toqsoft on 25/11/26.
//

import UIKit

class FeaturedPropertiesTVC: UITableViewCell {

    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var propertyImgView: UIImageView!
    @IBOutlet weak var featuredLabel: UILabel!
    @IBOutlet weak var favouriteButton: UIButton!
    @IBOutlet weak var propertyImagesCountLabel: UILabel!
    @IBOutlet weak var bottomView: UIView!
    @IBOutlet weak var propertyPriceLabel: UILabel!
    @IBOutlet weak var proprtyIDLabel: UILabel!
    @IBOutlet weak var propertyNameLabel: UILabel!
    @IBOutlet weak var propertyAddressLabel: UILabel!
    @IBOutlet weak var bedsCountLabel: UILabel!
    @IBOutlet weak var bathsCountLabel: UILabel!
    @IBOutlet weak var propertySQFTLabel: UILabel!
    @IBOutlet weak var propertyDetailsButton: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        backView.addLightShadow()
        propertyImgView.roundTopCorners()
    }
    
    @IBAction func favouriteButtonAction(_ sender: Any) {
    }
    
    @IBAction func propertyDetailsButtonAction(_ sender: Any) {
    }
    
    func configure(_with featured : FeaturedProperty) {
        propertyImgView.image = UIImage(named: featured.imageName)
        propertyImagesCountLabel.text = "\(featured.imageCount)"
        propertyPriceLabel.text = "$\(featured.price)"
        proprtyIDLabel.text = "ID:\(featured.referenceId)"
        propertyNameLabel.text = featured.title
        propertyAddressLabel.text = featured.location
        bedsCountLabel.text = "\(featured.beds) Beds"
        bathsCountLabel.text = "\(featured.baths) Baths"
        propertySQFTLabel.text = "\(featured.areaSqFt)sqft"
    }
}
