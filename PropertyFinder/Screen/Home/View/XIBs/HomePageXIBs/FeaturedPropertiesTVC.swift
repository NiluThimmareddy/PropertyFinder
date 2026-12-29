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
    
    var onFavouriteTapped: (() -> Void)?
    var favouriteItem : FavouriteItem?
    var onPropertyDetailsTapped: ((FeaturedProperty) -> Void)?
    var featuredProperty: FeaturedProperty?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        backView.addLightShadow()
        propertyImgView.roundTopCorners()
        favouriteButton.tintColor = .systemRed
    }
    
    @IBAction func favouriteButtonAction(_ sender: Any) {
        guard let item = favouriteItem else { return }
        FavouritesManager.shared.toggleFavourite(item)
        
        let isFavourite = FavouritesManager.shared.isFavourite(item)
        
        updateFavouriteButton(isFavourite: isFavourite)
        
        onFavouriteTapped?()
    }
    
    @IBAction func propertyDetailsButtonAction(_ sender: Any) {
        guard let featured = featuredProperty else { return }
        onPropertyDetailsTapped?(featured)
    }
    
    func configure(_with featured : FeaturedProperty) {
        
        featuredProperty = featured
        favouriteItem = .featuredProperty(featured)
        favouriteItem = .featuredProperty(featured)
        propertyImgView.image = UIImage(named: featured.imageName)
        propertyImagesCountLabel.text = "\(featured.imageCount)"
        propertyPriceLabel.text = "$\(featured.price)"
        proprtyIDLabel.text = "ID:\(featured.referenceId)"
        propertyNameLabel.text = featured.title
        propertyAddressLabel.text = featured.location
        bedsCountLabel.text = "\(featured.beds) Beds"
        bathsCountLabel.text = "\(featured.baths) Baths"
        propertySQFTLabel.text = "\(featured.areaSqFt)sqft"
        
        let isFavourite = FavouritesManager.shared.isFavourite(.featuredProperty(featured))
        updateFavouriteButton(isFavourite: isFavourite)
    }
    
    private func updateFavouriteButton(isFavourite : Bool){
        let imageName = isFavourite ? "heart.fill" : "heart"
        
        let config = UIImage.SymbolConfiguration(scale: .small)
        
        let image = UIImage(systemName: imageName)?.applyingSymbolConfiguration(config)
        favouriteButton.setImage(image, for: .normal)
       
        favouriteButton.tintColor = .systemRed
    }
}
