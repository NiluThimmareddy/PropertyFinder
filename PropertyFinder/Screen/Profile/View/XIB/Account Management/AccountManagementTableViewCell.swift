//
//  AccountManagementTableViewCell.swift
//  PropertyFinder
//
//  Created by ToqSoft on 23/12/26.
//

import UIKit

class AccountManagementTableViewCell: UITableViewCell {
    
    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var iconView: UIView!
    @IBOutlet weak var iconImage: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var accountStatusView: UIView!
    @IBOutlet weak var accountStatusImage: UIImageView!
    @IBOutlet weak var accountStatusLabel: UILabel!
    @IBOutlet weak var dateLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        accountStatusView.isHidden = false
      
    }

  func configureAccountManagementCell(with model: AccountManagementModel) {
        
      iconImage.image = UIImage(systemName: model.icon)
      titleLabel.text = model.title
      accountStatusLabel.text = model.status
      dateLabel.text = model.data
      
      switch model.title{
          
        case "Account Status" :
          accountStatusView.isHidden = false
         
        case "Registered Since":
          accountStatusView.isHidden = true
        default:
          break
      }
    }
    
}
