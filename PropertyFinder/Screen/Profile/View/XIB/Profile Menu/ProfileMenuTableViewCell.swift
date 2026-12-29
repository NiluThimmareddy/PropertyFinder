//
//  ProfileMenuTableViewCell.swift
//  PropertyFinder
//
//  Created by ToqSoft on 09/12/26.
//

import UIKit

class ProfileMenuTableViewCell: UITableViewCell {

    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var menuIconView: UIView!
    @IBOutlet weak var menuIconImage: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var navigateButton: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        
    }
    
    func configureProfileMenuCell(with model : ProfileMenuModel){
        
        menuIconImage.image = UIImage(systemName: model.image)
        titleLabel.text = model.title
        
        if model.title == "Logout"{
            titleLabel.textColor = UIColor(hex: "#93000A")
            menuIconView.backgroundColor = UIColor(hex: "#FCE9ED")
            menuIconImage.tintColor = UIColor(hex: "#93000A")
        }
        
    }
    
}
