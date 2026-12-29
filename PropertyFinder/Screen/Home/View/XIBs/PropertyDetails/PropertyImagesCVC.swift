//
//  PropertyImagesCVC.swift
//  PropertyFinder
//
//  Created by Toqsoft on 22/12/26.
//

import UIKit

class PropertyImagesCVC: UICollectionViewCell {

    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var propertyImgView: UIImageView!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    func configure(_with propertyImg : PropertyImage) {
        propertyImgView.image = UIImage(named: propertyImg.image)
    }
    
}
