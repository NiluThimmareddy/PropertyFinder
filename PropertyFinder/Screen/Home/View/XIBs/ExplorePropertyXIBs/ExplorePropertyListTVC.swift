//
//  ExplorePropertyListTVC.swift
//  PropertyFinder
//
//  Created by Toqsoft on 30/11/26.
//

import UIKit

class ExplorePropertyListTVC: UITableViewCell {

    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var propertyImgView: UIImageView!
    @IBOutlet weak var featuredLabel: UILabel!
    @IBOutlet weak var favouriteButton: UIButton!
    @IBOutlet weak var photosCountButton: UIButton!
    @IBOutlet weak var bottomView: UIView!
    @IBOutlet weak var categoryLabel: UILabel!
    @IBOutlet weak var referenceIdLabel: UILabel!
    @IBOutlet weak var propertyTitleLabel: UILabel!
    @IBOutlet weak var locationLabel: UILabel!
    @IBOutlet weak var pricingLabel: UILabel!
    @IBOutlet weak var originalPriceLabel: UILabel!
    @IBOutlet weak var paymentTermsLabel: UILabel!
    @IBOutlet weak var bedsButton: UIButton!
    @IBOutlet weak var bedsCountLabel: UILabel!
    @IBOutlet weak var bathsButton: UIButton!
    @IBOutlet weak var bathsCountLabel: UILabel!
    @IBOutlet weak var areaButton: UIButton!
    @IBOutlet weak var areaLabel: UILabel!
    @IBOutlet weak var levelButton: UIButton!
    @IBOutlet weak var levelLabel: UILabel!
    @IBOutlet weak var amenitiesCollectionView: UICollectionView!
    @IBOutlet weak var compareButton: UIButton!
    @IBOutlet weak var messageButton: UIButton!
    @IBOutlet weak var viewDetailsButton: UIButton!
    @IBOutlet weak var amenitiesCollectionViewHeightConstraint: NSLayoutConstraint!
    
    var features: [String] = []
    var onCompareTapped: (() -> Void)?
    var onFavouriteTapped: (() -> Void)?
    
    var favouriteItem : FavouriteItem?
    override func awakeFromNib() {
        super.awakeFromNib()
        backView.addLightShadow()
        propertyImgView.roundTopCorners()
        
        amenitiesCollectionView.register(UINib(nibName: "PropertyListCVC", bundle: nil), forCellWithReuseIdentifier: "PropertyListCVC")
        if let layout = amenitiesCollectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.estimatedItemSize = .zero
        }
        
//        favouriteButton.tintColor = .systemRed
    }

    @IBAction func favouriteButtonAction(_ sender: Any) {
        guard let item = favouriteItem else { return }
        FavouritesManager.shared.toggleFavourite(item)
        
        let isFavourite = FavouritesManager.shared.isFavourite(item)
        
        updateFavouriteButton(isFavourite: isFavourite)
        
        onFavouriteTapped?()
    }
    
    @IBAction func compareButtonAction(_ sender: Any) {
        onCompareTapped?()
    }
    
    @IBAction func messageButtonAction(_ sender: Any) {
    }
    
    @IBAction func viewDetailsButtonAction(_ sender: Any) {
    }
    
//    func configure(_with exploreProperty: ExploreProperty) {
//
//        propertyImgView.image = UIImage(named: exploreProperty.imageName)
//
//        featuredLabel.isHidden = !exploreProperty.isFeatured
//
//        photosCountButton.setTitle("\(exploreProperty.photoCount)", for: .normal)
//
//        categoryLabel.text = exploreProperty.category
//        referenceIdLabel.text = exploreProperty.referenceId
//        propertyTitleLabel.text = exploreProperty.title
//        locationLabel.text = exploreProperty.location
//
//        pricingLabel.text = exploreProperty.pricing.displayPrice
//        originalPriceLabel.text = "\(exploreProperty.pricing.originalPrice ?? 0)"
//        paymentTermsLabel.text = exploreProperty.pricing.paymentTerms
//
//        bedsCountLabel.text = String(exploreProperty.specs.beds)
//        bathsCountLabel.text = String(exploreProperty.specs.baths)
//        areaLabel.text = exploreProperty.specs.area
//        levelLabel.text = exploreProperty.specs.level
//
//        // Amenities
//        features = exploreProperty.features
//
//        amenitiesCollectionView.delegate = self
//        amenitiesCollectionView.dataSource = self
//        amenitiesCollectionView.reloadData()
//    }
    func configure(_with exploreProperty: ExploreProperty, isInCompare: Bool) {
        favouriteItem = .ExploreProperty(exploreProperty)
        propertyImgView.image = UIImage(named: exploreProperty.imageName)
        featuredLabel.isHidden = !exploreProperty.isFeatured
        photosCountButton.setTitle("\(exploreProperty.photoCount)", for: .normal)

        categoryLabel.text = exploreProperty.category
        referenceIdLabel.text = exploreProperty.referenceId
        propertyTitleLabel.text = exploreProperty.title
        locationLabel.text = exploreProperty.location

        pricingLabel.text = exploreProperty.pricing.displayPrice
        originalPriceLabel.text = "\(exploreProperty.pricing.originalPrice ?? 0)"
        paymentTermsLabel.text = exploreProperty.pricing.paymentTerms

        bedsCountLabel.text = String(exploreProperty.specs.beds)
        bathsCountLabel.text = String(exploreProperty.specs.baths)
        areaLabel.text = exploreProperty.specs.area
        levelLabel.text = exploreProperty.specs.level

        // Amenities
        features = exploreProperty.features
        amenitiesCollectionView.delegate = self
        amenitiesCollectionView.dataSource = self
        amenitiesCollectionView.reloadData()

        // Compare button
        updateCompareButton(isInCompare: isInCompare)
        let isFavourite = FavouritesManager.shared.isFavourite(.ExploreProperty(exploreProperty))
        updateFavouriteButton(isFavourite: isFavourite)
    }
    
    private func updateFavouriteButton(isFavourite : Bool){
        let imageName = isFavourite ? "heart.fill" : "heart"
        
        let config = UIImage.SymbolConfiguration(scale: .small)
        
        let image = UIImage(systemName: imageName)?.applyingSymbolConfiguration(config)
        favouriteButton.setImage(UIImage(systemName: imageName), for: .normal)
        
        favouriteButton.tintColor = .systemRed
    }
    
    private func updateCompareButton(isInCompare: Bool) {
        let buttonFont = UIFont.systemFont(ofSize: 13, weight: .semibold)
        if isInCompare {
            compareButton.setTitle("In Compare", for: .normal)
            compareButton.setTitleColor(.white, for: .normal)
            compareButton.backgroundColor = UIColor(hex: "#0F766E")
            compareButton.layer.borderWidth = 0
            let checkImage = UIImage(systemName: "checkmark")?
                .withConfiguration(
                    UIImage.SymbolConfiguration(pointSize: 10, weight: .semibold)
                )
            compareButton.setImage(checkImage, for: .normal)
            compareButton.tintColor = .white
        } else {
            compareButton.setTitle("Compare", for: .normal)
            compareButton.setTitleColor(UIColor(hex: "#022448"), for: .normal)
            compareButton.backgroundColor = .white
            compareButton.layer.borderWidth = 1
            compareButton.layer.borderColor = UIColor(hex: "#E5E7EB").cgColor
            let plusImage = UIImage(systemName: "plus")?
                .withConfiguration(
                    UIImage.SymbolConfiguration(pointSize: 10, weight: .semibold)
                )
            compareButton.setImage(plusImage, for: .normal)
            compareButton.tintColor = UIColor(hex: "#022448")
        }
        compareButton.titleLabel?.font = buttonFont
        compareButton.semanticContentAttribute = .forceLeftToRight
        compareButton.imageView?.contentMode = .scaleAspectFit
        compareButton.imageEdgeInsets = UIEdgeInsets(
            top: 0,
            left: -3,
            bottom: 0,
            right: 3
        )
    }
}

extension ExplorePropertyListTVC: UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView,numberOfItemsInSection section: Int) -> Int {
        return features.count
    }

    func collectionView(_ collectionView: UICollectionView,cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "PropertyListCVC",for: indexPath
        ) as! PropertyListCVC
        let feature = features[indexPath.item]
        cell.configure(_with: feature)
        return cell
    }

    func collectionView(_ collectionView: UICollectionView,layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        let text = features[indexPath.item]
        let font = UIFont.systemFont(ofSize: 12, weight: .regular)
        let textSize = (text as NSString).size(withAttributes: [.font: font])
        return CGSize(width: ceil(textSize.width) + 32, height: 25)
    }
}
