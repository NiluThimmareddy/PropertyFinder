//
//  EnquiryStatusCollectionViewCell.swift
//  PropertyFinder
//
//  Created by ToqSoft on 14/12/26.
//

import UIKit

class EnquiryStatusCollectionViewCell: UICollectionViewCell {

    
    @IBOutlet weak var titleLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    func configureEnquiryCell(with model : EnquiryStatusModel){
        
        titleLabel.text = model.title
        
    }
}
