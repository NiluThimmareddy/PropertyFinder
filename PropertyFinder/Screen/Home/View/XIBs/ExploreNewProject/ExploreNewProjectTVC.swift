//
//  ExploreNewProjectTVC.swift
//  PropertyFinder
//
//  Created by Toqsoft on 03/12/26.
//

import UIKit

class ExploreNewProjectTVC: UITableViewCell {

    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var propertyImgView: UIImageView!
    @IBOutlet weak var isFeaturedView: UIView!
    @IBOutlet weak var isFeaturedLabel: UILabel!
    @IBOutlet weak var photoCountButton: UIButton!
    @IBOutlet weak var developerNameLabel: UILabel!
    @IBOutlet weak var projectNameLabel: UILabel!
    @IBOutlet weak var locationLabel: UILabel!
    @IBOutlet weak var startingPriceLabel: UILabel!
    @IBOutlet weak var unitTypesLabel: UILabel!
    @IBOutlet weak var deliveryDateLabel: UILabel!
    @IBOutlet weak var paymentPlanLabel: UILabel!
    @IBOutlet weak var viewPropertyDetailsButton: UIButton!
    @IBOutlet weak var inCompareButton: UIButton!
    @IBOutlet weak var favouriteButton: UIButton!
    
    var onCompareTapped: (() -> Void)?
    var onFavouriteTapped: (() -> Void)?
    
    var favouriteItem : FavouriteItem?
    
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
    
    @IBAction func viewPropertyDetailsButtonAction(_ sender: Any) {
    }
    
    @IBAction func inCompareButtonAction(_ sender: Any) {
        onCompareTapped?()
    }
    
    func configure(_with explore : ExploreProject) {
        favouriteItem = .ExploreProject(explore)
        propertyImgView.image = UIImage(named: explore.imageName)
        isFeaturedLabel.text = explore.statusBadge
        photoCountButton.setTitle("\(explore.photoCount)", for: .normal)
        developerNameLabel.text = explore.developerName
        projectNameLabel.text = explore.projectName
        locationLabel.text = explore.location
        unitTypesLabel.text = explore.unitTypes
        deliveryDateLabel.text = explore.deliveryDate
        paymentPlanLabel.text = explore.paymentPlan
        
        let startingText = "Starting from "
        let priceText = explore.startingPrice
        let noteText = " /\(explore.priceNote)"
        let fullText = startingText + priceText + noteText
        let attributedText = NSMutableAttributedString(string: fullText)
        // Starting from
        attributedText.addAttributes([
            .font: UIFont.systemFont(ofSize: 13, weight: .regular),
            .foregroundColor: UIColor(hex: "#64748B")
        ], range: (fullText as NSString).range(of: startingText))

        // Price
        attributedText.addAttributes([
            .font: UIFont.systemFont(ofSize: 22, weight: .heavy),
            .foregroundColor: UIColor(hex: "#1E3A5F")
        ], range: (fullText as NSString).range(of: priceText))

        // Price note
        attributedText.addAttributes([
            .font: UIFont.systemFont(ofSize: 13, weight: .regular),
            .foregroundColor: UIColor(hex: "#64748B")
        ], range: (fullText as NSString).range(of: noteText))
        startingPriceLabel.attributedText = attributedText
        
        let buttonFont = UIFont.systemFont(ofSize: 13, weight: .semibold)

        if explore.isInCompare {
            inCompareButton.setTitle("In Compare", for: .normal)
            inCompareButton.setTitleColor(.white, for: .normal)
            inCompareButton.backgroundColor = UIColor(hex: "#0F766E")
            inCompareButton.layer.borderWidth = 0

            let checkImage = UIImage(systemName: "checkmark")?
                .withConfiguration(UIImage.SymbolConfiguration(pointSize: 10, weight: .semibold))

            inCompareButton.setImage(checkImage, for: .normal)
            inCompareButton.tintColor = .white
        } else {
            inCompareButton.setTitle("Compare", for: .normal)
            inCompareButton.setTitleColor(UIColor(hex: "#022448"), for: .normal)
            inCompareButton.backgroundColor = .white
            inCompareButton.layer.borderWidth = 1
            inCompareButton.layer.borderColor = UIColor(hex: "#E5E7EB").cgColor

            let plusImage = UIImage(systemName: "plus")?
                .withConfiguration(UIImage.SymbolConfiguration(pointSize: 10, weight: .semibold))

            inCompareButton.setImage(plusImage, for: .normal)
            inCompareButton.tintColor = UIColor(hex: "#022448")
        }

        inCompareButton.titleLabel?.font = buttonFont
        inCompareButton.semanticContentAttribute = .forceLeftToRight
        inCompareButton.imageView?.contentMode = .scaleAspectFit
        inCompareButton.imageEdgeInsets = UIEdgeInsets(top: 0, left: -3, bottom: 0, right: 3)
        
        if let badgeText = explore.statusBadge {
            isFeaturedView.isHidden = false
            isFeaturedLabel.text = badgeText
            
            switch badgeText {
            case "Available":
                isFeaturedView.backgroundColor = UIColor(hex: "#0F766E")
            case "Under Construction":
                isFeaturedView.backgroundColor = UIColor(hex: "#D97706")
            case "Off - Plan":
                isFeaturedView.backgroundColor = UIColor(hex: "#1E3A5F")
            default:
                isFeaturedView.backgroundColor = UIColor.darkGray
            }
        } else {
            isFeaturedView.isHidden = true
        }
        
        let isFavourite = FavouritesManager.shared.isFavourite(.ExploreProject(explore))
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
