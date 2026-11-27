//
//  ExploreNewProjectCVC.swift
//  PropertyFinder
//
//  Created by Toqsoft on 25/11/26.
//

import UIKit

class ExploreNewProjectCVC: UICollectionViewCell {

    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var propertyImgView: UIImageView!
    @IBOutlet weak var deliveryDateLabel: UILabel!
    @IBOutlet weak var developmentTeamLabel: UILabel!
    @IBOutlet weak var propertyNameLabel: UILabel!
    @IBOutlet weak var propertyLocationLabel: UILabel!
    @IBOutlet weak var propertyDetailsButton: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        backView.addLightShadow()
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        propertyImgView.roundTopCorners(radius: 15)
    }

    
    @IBAction func propertyDetailsButtonAction(_ sender: Any) {
    }
    
    func configure(_with newProject : ExploreNewProject) {
        propertyImgView.image = UIImage(named: newProject.imageName)
        deliveryDateLabel.text = newProject.deliveryDate
        developmentTeamLabel.text = newProject.developerName
        propertyNameLabel.text = newProject.projectName
        propertyLocationLabel.text = newProject.location
    }
}
