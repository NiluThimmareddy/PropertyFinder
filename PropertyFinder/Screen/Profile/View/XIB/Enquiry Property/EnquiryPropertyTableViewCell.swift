//
//  EnquiryPropertyTableViewCell.swift
//  PropertyFinder
//
//  Created by ToqSoft on 14/12/26.
//

import UIKit

class EnquiryPropertyTableViewCell: UITableViewCell {

    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var propertyImage: UIImageView!
    @IBOutlet weak var propertyTypeView: UIView!
    @IBOutlet weak var propertyTypeLabel: UILabel!
    @IBOutlet weak var propertyStatusView: UIView!
    @IBOutlet weak var statusView: UIView!
    @IBOutlet weak var propertyStatusLabel: UILabel!
    @IBOutlet weak var referenceNumberView: UIView!
    @IBOutlet weak var referenceNumberLabel: UILabel!
    @IBOutlet weak var enquiryDateLabel: UILabel!
    @IBOutlet weak var propertyTitleLabel: UILabel!
    @IBOutlet weak var locationIcon: UIImageView!
    @IBOutlet weak var locationNameLabel: UILabel!
    @IBOutlet weak var priceTitleLabel: UILabel!
    @IBOutlet weak var propertyPriceLabel: UILabel!
    @IBOutlet weak var bedCountLabel: UILabel!
    @IBOutlet weak var separatorView: UIView!
    @IBOutlet weak var propertySizeLabel: UILabel!
    @IBOutlet weak var agentDetailsView: UIView!
    @IBOutlet weak var agentProfileImage: UIImageView!
    @IBOutlet weak var agentInitialLabel: UILabel!
    @IBOutlet weak var agentNameLabel: UILabel!
    @IBOutlet weak var agencyLabel: UILabel!
    @IBOutlet weak var agentVerifiedImage: UIImageView!
    @IBOutlet weak var agentRespondView: UIView!
    @IBOutlet weak var agentRespondLabel: UILabel!
    @IBOutlet weak var chatView: UIView!
    @IBOutlet weak var chatStatusView: UIView!
    @IBOutlet weak var chatUpdateLabel: UILabel!
    @IBOutlet weak var hideShowMessageButton: UIButton!
    @IBOutlet weak var agentMessageLabel: UILabel!
    @IBOutlet weak var separatorView1: UIView!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var newUpdateLabel: UIButton!
    @IBOutlet weak var continueChatButton: UIButton!
    @IBOutlet weak var viewEnquiryButton: UIButton!
    @IBOutlet weak var viewPropertyBUtton: UIButton!
    

    override func awakeFromNib() {
        super.awakeFromNib()
       
    }
    
    func configureEnquiryPrpertyCell(with model : EnquiryPropertyModel){
        
        backView.addLightShadow()
        viewEnquiryButton.addLightShadow()
        viewPropertyBUtton.addLightShadow()
        propertyImage.image = UIImage(named: model.image)
        propertyImage.roundTopCorners()
        propertyTypeLabel.text = model.type
        propertyStatusLabel.text = model.status
        referenceNumberLabel.text = model.referenceID
        enquiryDateLabel.text = model.date
        propertyTitleLabel.text = model.title
        locationIcon.image = UIImage(named: model.locationIcon)
        locationNameLabel.text = model.location
        priceTitleLabel.text = model.priceTitle
        propertyPriceLabel.text = model.price
        bedCountLabel.text = "\(model.bed) Beds"
        propertySizeLabel.text = model.area
        agentNameLabel.text = model.agentName
        agencyLabel.text = model.agenyName
        agentRespondLabel.text = model.agentRespond
        agentMessageLabel.text = model.agentMessage
        dateLabel.text = model.agentRespondDate
       
        //Checking Properyt Status
        switch model.status{
        case "IN PROGRES":
            propertyStatusView.backgroundColor = UIColor(hex: "#FFDDB2")
            statusView.backgroundColor = UIColor(hex: "#291800")
            propertyStatusLabel.textColor = UIColor(hex: "#291800")
        case "RESPONDED" :
            propertyStatusView.backgroundColor = UIColor(hex: "#99EFE5")
            statusView.backgroundColor = UIColor(hex: "#006F67")
            propertyStatusLabel.textColor = UIColor(hex: "#006F67")
        case "SENT" :
            propertyStatusView.backgroundColor = UIColor(hex: "#D5E3FF")
            statusView.backgroundColor = UIColor(hex: "#001C3B")
            propertyStatusLabel.textColor = UIColor(hex: "#001C3B")
        default :
            break
        }
        
        //Checking Agent Respons
        switch model.agentRespond{
        case "Assigned" :
            agentRespondView.backgroundColor = UIColor(hex: "#99EFE5")
            agentRespondLabel.textColor = UIColor(hex: "#006A63")
        case "Docs Attached" :
            agentRespondView.backgroundColor = UIColor(hex: "#D5E3FF")
            agentRespondLabel.textColor = UIColor(hex: "#022448")
        case "Schedule Set" :
            agentRespondView.backgroundColor = UIColor(hex: "#99EFE5")
            agentRespondLabel.textColor = UIColor(hex: "#006A63")
        case "Queued" :
            agentRespondView.backgroundColor = UIColor(hex: "#E5EEFF")
            agentRespondLabel.textColor = UIColor(hex: "#43474E")
        default :
            break
        }
        agentProfileImage.image = UIImage(named: model.agentImage)
        agentInitialLabel.text = String(model.agentName.split(separator: " ")
            .prefix(2)
            .compactMap { $0.first }
            .map { String($0).uppercased() }
            .joined())
        
        
        
        
        
        
        
        
        
    }

    @IBAction func hideShowMessageButonTapped(_ sender: UIButton) {
    }
    
    @IBAction func continueChatButtonTapped(_ sender: UIButton) {
        
        
    }
    
    @IBAction func viewEnquiryButtonTapped(_ sender: UIButton) {
    }
    
    
    @IBAction func viewPropertyButtonTapped(_ sender: UIButton) {
        
        
    }
    
    
}
