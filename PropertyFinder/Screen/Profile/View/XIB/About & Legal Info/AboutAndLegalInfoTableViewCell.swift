//
//  AboutAndLegalInfoTableViewCell.swift
//  PropertyFinder
//
//  Created by ToqSoft on 22/12/26.
//

import UIKit

class AboutAndLegalInfoTableViewCell: UITableViewCell {

    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var iconView: UIView!
    @IBOutlet weak var iconImage: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var navigateButton: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
       
    }
    
    func configureAboutAndLegalInfoCell(with model : AboutAndLegalInfoModel){
        iconImage.image = UIImage(systemName: model.icon)
        titleLabel.text = model.title
        descriptionLabel.text = model.description
        
    }

}
