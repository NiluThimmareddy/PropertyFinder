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
    
    override func awakeFromNib() {
        super.awakeFromNib()
        backView.addLightShadow()
        propertyImgView.roundTopCorners()
        
        amenitiesCollectionView.register(UINib(nibName: "PropertyListCVC", bundle: nil), forCellWithReuseIdentifier: "PropertyListCVC")
        if let layout = amenitiesCollectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.estimatedItemSize = .zero
        }
    }

    @IBAction func favouriteButtonAction(_ sender: Any) {
    }
    
    @IBAction func compareButtonAction(_ sender: Any) {
    }
    
    @IBAction func messageButtonAction(_ sender: Any) {
    }
    
    @IBAction func viewDetailsButtonAction(_ sender: Any) {
    }
    
    func configure(_with exploreProperty: ExploreProperty) {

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
