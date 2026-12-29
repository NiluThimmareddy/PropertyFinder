//
//  ComparePropertyCVC.swift
//  PropertyFinder
//
//  Created by Toqsoft on 14/12/26.
//

import UIKit

class ComparePropertyCVC: UICollectionViewCell {

    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var badgetypeLabel: UILabel!
    @IBOutlet weak var dismissButton: UIButton!
    @IBOutlet weak var referenceIdLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var locationLabel: UILabel!
    @IBOutlet weak var priceValueLabel: UILabel!
    @IBOutlet weak var viewPropertyButton: UIButton!
    @IBOutlet weak var propertyImgView: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        backView.addLightShadow()
        propertyImgView.roundTopCorners()
    }
    
    @IBAction func viewPropertyButtonAction(_ sender: Any) {
    }
    
    func configure(_with compare : CompareProperty) {
        badgetypeLabel.text = compare.badgeType
        referenceIdLabel.text = compare.referenceId
        titleLabel.text = compare.title
        locationLabel.text = compare.location
        priceValueLabel.text = compare.priceValue
    }

}
