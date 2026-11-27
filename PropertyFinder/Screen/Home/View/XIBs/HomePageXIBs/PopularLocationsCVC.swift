//
//  PopularLocationsCVC.swift
//  PropertyFinder
//
//  Created by Toqsoft on 24/11/26.
//

import UIKit

class PopularLocationsCVC: UICollectionViewCell {

    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var popularCityImageView: UIImageView!
    @IBOutlet weak var popularCityNameLabel: UILabel!
    @IBOutlet weak var totalPropertiesCountLabel: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        popularCityImageView.layer.masksToBounds = true
        popularCityImageView.contentMode = .scaleAspectFill
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        popularCityImageView.layoutIfNeeded()
        popularCityImageView.applyOverviewGradient(color: UIColor(hex: "#022448"))
    }

    func configure(_with location: PopularLocation) {
        popularCityImageView.image = UIImage(named: location.imageName)
        popularCityNameLabel.text = location.cityName
        totalPropertiesCountLabel.text = "\(location.propertyCount) Properties"
    }
}
