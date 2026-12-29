//
//  AccountSettingsTableViewCell.swift
//  PropertyFinder
//
//  Created by ToqSoft on 22/12/26.
//

import UIKit

class AccountSettingsTableViewCell: UITableViewCell {
    
    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var accountIconView: UIView!
    @IBOutlet weak var accountIconImage: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var navigateButton: UIButton!
    

    override func awakeFromNib() {
        super.awakeFromNib()
      
    }
    
    func configureAccountSettingTablevieCell(with model : AccountSettingsModel) {
        
        accountIconImage.image = UIImage(systemName: model.iconImage)
        titleLabel.text = model.title
    }
   
    
}
