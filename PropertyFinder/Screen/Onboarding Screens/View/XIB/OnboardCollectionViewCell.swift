//
//  OnboardCollectionViewCell.swift
//  PropertyFinder
//
//  Created by ToqSoft on 25/11/26.
//

import UIKit

class OnboardCollectionViewCell: UICollectionViewCell {
    
    
    @IBOutlet weak var projectTitleLabel: UILabel!
    @IBOutlet weak var skipButton: UIButton!
    @IBOutlet weak var onBoardImage: UIImageView!
    @IBOutlet weak var bottomView: UIView!
    @IBOutlet weak var onBoardTitleLabel: UILabel!
    @IBOutlet weak var onBoardDescriptionLabel: UILabel!
    
    var onSkipButtonTapped : (() -> Void )?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func configure(with model : OnboardModel, isLastPage : Bool){
        onBoardImage.image = UIImage(named: model.image)
        onBoardTitleLabel.text = model.title
        onBoardDescriptionLabel.text = model.description
        skipButton.isHidden = isLastPage
    }

    @IBAction func skipButtonTapped(_ sender: UIButton) {
        
        onSkipButtonTapped?()
        
    }
}
