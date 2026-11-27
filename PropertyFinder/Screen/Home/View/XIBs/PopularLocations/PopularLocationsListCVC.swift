//
//  PopularLocationsListCVC.swift
//  PropertyFinder
//
//  Created by Toqsoft on 26/11/26.
//

import UIKit

class PopularLocationsListCVC: UICollectionViewCell {

    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var locationLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        backView.addLightShadow()
    }
    
    func configure(_with text: String, isSelected: Bool) {
        locationLabel.text = text
        
        if isSelected {
            // Selected State
            backView.backgroundColor = UIColor(hex: "#022448")
            locationLabel.textColor = .white
        } else {
            // Unselected State
            backView.backgroundColor = .white
            locationLabel.textColor = UIColor(hex: "#43474E")
        }
    }

}
