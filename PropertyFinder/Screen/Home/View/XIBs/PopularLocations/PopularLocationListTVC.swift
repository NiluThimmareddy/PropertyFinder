//
//  PopularLocationListTVC.swift
//  PropertyFinder
//
//  Created by Toqsoft on 26/11/26.
//

import UIKit

protocol PopularLocationListTVCDelegate: AnyObject {
    func didTapExploreProperties(for location: LocationDetail)
}

class PopularLocationListTVC: UITableViewCell {
    
    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var propertyImgView: UIImageView!
    @IBOutlet weak var badgeView: UIView!
    @IBOutlet weak var badgeTitleLabel: UILabel!
    @IBOutlet weak var propertyCountLabel: UILabel!
    @IBOutlet weak var bottomView: UIView!
    @IBOutlet weak var cityNameLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var propertyListCollectionView: UICollectionView!
    @IBOutlet weak var explorePropertiesButton: UIButton!
    
    weak var delegate: PopularLocationListTVCDelegate?
    private var currentLocation: LocationDetail?
    
    var tags: [PropertyName] = []

    override func awakeFromNib() {
        super.awakeFromNib()
        backView.addLightShadow()
        propertyImgView.roundTopCorners()
        propertyImgView.layer.masksToBounds = true
        propertyImgView.contentMode = .scaleAspectFill
        
        propertyListCollectionView.register(UINib(nibName: "PropertyListCVC", bundle: nil), forCellWithReuseIdentifier: "PropertyListCVC")
        if let layout = propertyListCollectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.estimatedItemSize = .zero
        }
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        propertyImgView.layoutIfNeeded()
        propertyImgView.applyOverviewGradient(color: UIColor(hex: "#022448"))
    }
    
    @IBAction func explorePropertiesButtonAction(_ sender: Any) {
        guard let location = currentLocation else { return }
        delegate?.didTapExploreProperties(for: location)
    }
    
    func configure(_with locationDetails : LocationDetail) {
        self.currentLocation = locationDetails
        propertyImgView.image = UIImage(named: locationDetails.imageName)
        badgeTitleLabel.text = locationDetails.badgeTitle
        propertyCountLabel.text = "\(locationDetails.propertyCount) Properties"
        cityNameLabel.text = locationDetails.cityName
        descriptionLabel.text = locationDetails.description
        
        self.tags = locationDetails.tags
        propertyListCollectionView.reloadData()
    }
}

extension PopularLocationListTVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return tags.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "PropertyListCVC", for: indexPath) as! PropertyListCVC
        let propertyTag = tags[indexPath.row]
        cell.configure(_with: propertyTag)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let text = tags[indexPath.row].tags
        let font = UIFont.systemFont(ofSize: 12, weight: .regular)
        let textSize = (text as NSString).size(withAttributes: [.font: font])
        
        return CGSize(width: ceil(textSize.width) + 32, height: 25)
    }
}
