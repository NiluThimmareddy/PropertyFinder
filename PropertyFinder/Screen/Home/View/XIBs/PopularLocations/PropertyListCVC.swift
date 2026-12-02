//
//  PropertyListCVC.swift
//  PropertyFinder
//
//  Created by Toqsoft on 26/11/26.
//

import UIKit

class PropertyListCVC: UICollectionViewCell {

    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var propertyName: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }
    
    func configure(_with property : PropertyName) {
        propertyName.text = property.tags
    }

    func configure(_with feature: String) {
        propertyName.text = feature
    }
}
