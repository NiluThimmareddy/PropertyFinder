//
//  MyAppointmentTableViewCell.swift
//  PropertyFinder
//
//  Created by ToqSoft on 21/12/26.
//

import UIKit

class MyAppointmentTableViewCell: UITableViewCell {
    
    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var propertyImage: UIImageView!
    @IBOutlet weak var appointmentStatusView: UIView!
    @IBOutlet weak var statusIcon: UIImageView!
    @IBOutlet weak var appointmentStatusLabel: UILabel!
    @IBOutlet weak var favoriteButton: UIButton!
    @IBOutlet weak var propertyTypeLabel: UILabel!
    @IBOutlet weak var referenceIdLabel: UILabel!
    @IBOutlet weak var propertyTitleLabel: UILabel!
    @IBOutlet weak var locatationIcon: UIImageView!
    @IBOutlet weak var locationNameLabel: UILabel!
    @IBOutlet weak var propertyPriceLabel: UILabel!
    @IBOutlet weak var scheduledDateStackView: UIStackView!
    @IBOutlet weak var scheduledDateView: UIView!
    @IBOutlet weak var iconView: UIView!
    @IBOutlet weak var iconImage: UIImageView!
    @IBOutlet weak var scheduledDateAndTimeTitleLabel: UILabel!
    @IBOutlet weak var scheduledDateAndTimeLabel: UILabel!
    @IBOutlet weak var showHideButton: UIButton!
    @IBOutlet weak var confirmationView: UIView!
    @IBOutlet weak var confirmationMessageLabel: UILabel!
    @IBOutlet weak var viewAppointmentDetailsButton: UIButton!
    @IBOutlet weak var cancelAppointmentButton: UIButton!
    @IBOutlet weak var rescheduleButton: UIButton!
    

    override func awakeFromNib() {
        super.awakeFromNib()
        favoriteButton.isHidden = false
        appointmentStatusLabel.textColor = .white
        scheduledDateView.roundTopCorners()
        confirmationView.roundBottomCorners()
        scheduledDateStackView.layer.borderWidth = 1
        confirmationView.layer.borderWidth = 1
        confirmationMessageLabel.textColor = UIColor(hex: "#43474E")
        scheduledDateAndTimeLabel.textColor = UIColor(hex: "#0B1C30")
        
            }
    
    func configureAppointmentCell(with model: AppointmentsModel) {
        
        backView.addLightShadow()
        propertyImage.roundTopCorners()

        
        propertyImage.image = UIImage(named: model.image)
        appointmentStatusLabel.text = model.status
        propertyTypeLabel.text = model.type
        referenceIdLabel.text = model.referenceID
        propertyTitleLabel.text = model.title
        locatationIcon.image = UIImage(named: model.locationIcon)
        locationNameLabel.text = model.locationName
        propertyPriceLabel.text = model.price
        iconImage.image = UIImage(systemName: model.scheduledIcon)
        scheduledDateAndTimeTitleLabel.text = model.scheduledTitle
        scheduledDateAndTimeLabel.text = model.dateAndTime
        confirmationMessageLabel.text = model.message
        
        switch model.status{
            
            case "CONFIRMED" :
            scheduledDateStackView.layer.borderColor = UIColor(red: 0, green: 106/255, blue: 99/255, alpha: 0.3).cgColor
            confirmationView.layer.borderColor = UIColor(red: 0, green: 106/255, blue: 99/255, alpha: 0.3).cgColor
            favoriteButton.isHidden = true
            appointmentStatusView.backgroundColor = UIColor(hex: "#006A63")
            scheduledDateView.backgroundColor = UIColor(red: 153/255, green: 239/255, blue: 229/255, alpha: 0.3)
            confirmationView.backgroundColor = UIColor(red: 153/255, green: 239/255, blue: 229/255, alpha: 0.1)
            
            iconView.backgroundColor = UIColor(hex: "#006A63")
            iconImage.tintColor = .white
            scheduledDateAndTimeTitleLabel.textColor = UIColor(hex: "#006F67")
           
            showHideButton.tintColor = UIColor(hex: "#006A63")
            
        case "REQUESTED" :
            scheduledDateStackView.layer.borderColor = UIColor(red: 237/255, green: 191/255, blue: 127/255, alpha: 0.3).cgColor
            confirmationView.layer.borderColor = UIColor(red: 237/255, green: 191/255, blue: 127/255, alpha: 0.3).cgColor
            appointmentStatusView.backgroundColor = UIColor(hex: "#503300")
            scheduledDateView.backgroundColor = UIColor(red: 255/255, green: 221/255, blue: 178/255, alpha: 0.3)
            confirmationView.backgroundColor = UIColor(red: 255/255, green: 221/255, blue: 178/255, alpha: 0.1)
            iconView.backgroundColor = UIColor(hex: "#341F00")
            iconImage.tintColor = .white
            scheduledDateAndTimeTitleLabel.textColor = UIColor(hex: "#60410C")
            showHideButton.tintColor = UIColor(hex: "#60410C")
            
        case "CANCELLED" :
            scheduledDateStackView.layer.borderColor = UIColor(red: 186/255, green: 26/255, blue: 26/255, alpha: 0.3).cgColor
            confirmationView.layer.borderColor = UIColor(red: 186, green: 26/255, blue: 26/255, alpha: 0.3).cgColor
            appointmentStatusView.backgroundColor = UIColor(hex: "#BA1A1A")
            scheduledDateView.backgroundColor = UIColor(red: 255/255, green: 218/255, blue: 214/255, alpha: 0.3)
            confirmationView.backgroundColor = UIColor(red: 255/255, green: 218/255, blue: 214/255, alpha: 0.1)
            iconView.backgroundColor = UIColor(hex: "#BA1A1A")
            iconImage.tintColor = .white
            scheduledDateAndTimeTitleLabel.textColor = UIColor(hex: "#93000A")
            showHideButton.tintColor = UIColor(hex: "#BA1A1A")
            cancelAppointmentButton.setTitle("Appointment Cancelled", for: .normal)
            rescheduleButton.isHidden = true
            
        case "COMPLETED" :
            scheduledDateStackView.layer.borderColor = UIColor(red: 196/255, green: 198/255, blue: 207/255, alpha: 0.3).cgColor
            confirmationView.layer.borderColor = UIColor(red: 196/255, green: 198/255, blue: 207/255, alpha: 0.3).cgColor
            appointmentStatusView.backgroundColor = UIColor(hex: "#213145")
            scheduledDateView.backgroundColor =  UIColor(red: 229/255, green: 238/255, blue: 1, alpha: 0.3)
            confirmationView.backgroundColor = UIColor(red: 229/255, green: 238/255, blue: 1, alpha: 0.1)
            iconView.backgroundColor = UIColor(hex: "#DCE9FF")
            iconImage.tintColor = UIColor(hex: "#43474E")
            scheduledDateAndTimeTitleLabel.textColor = UIColor(hex: "#43474E")
            showHideButton.tintColor = UIColor(hex: "#43474E")
            cancelAppointmentButton.isHidden = true
            rescheduleButton.setTitle("Appointment Completed", for: .normal)
            rescheduleButton.backgroundColor = UIColor(hex: "#006A63")
        default:
            break
            
        }
        
        
    }

    
}
