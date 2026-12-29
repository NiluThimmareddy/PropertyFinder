//
//  RequestViewingTVC.swift
//  PropertyFinder
//
//  Created by Toqsoft on 29/12/26.
//

import UIKit

class RequestViewingTVC: UITableViewCell {

    @IBOutlet weak var backView: UIView!
    @IBOutlet weak var calendarView: UIView!
    @IBOutlet weak var calendarImgView: UIImageView!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var circleimgView: UIImageView!
    @IBOutlet weak var timeLabel: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    func configure(_with preferredDate: PreferredDate, isSelected: Bool) {
        dateLabel.text = preferredDate.date
        timeLabel.text = preferredDate.time
        backView.layer.borderWidth = 2
        if isSelected {
            backView.backgroundColor = UIColor(hex: "#F0F6FF")
            backView.layer.borderColor = UIColor(hex: "#1E3A5F").cgColor
            calendarView.backgroundColor = UIColor(hex: "#1E3A5F")
            calendarImgView.tintColor = .white

            dateLabel.textColor = UIColor(hex: "#1E3A5F")
            timeLabel.textColor = UIColor(hex: "#0F172A")

            circleimgView.image = UIImage(
                systemName: "checkmark.circle.fill"
            )
            circleimgView.tintColor = UIColor(hex: "#1E3A5F")

        } else {

            backView.backgroundColor = .white
            backView.layer.borderColor = UIColor(hex: "#E2E8F0").cgColor

            calendarView.backgroundColor = UIColor(hex: "#F1F5F9")
            calendarImgView.tintColor = UIColor(hex: "#475569")

            dateLabel.textColor = UIColor(hex: "#0F172A")
            timeLabel.textColor = UIColor(hex: "#64748B")

            circleimgView.image = UIImage(
                systemName: "circle"
            )
            circleimgView.tintColor = UIColor(hex: "#CBD5E1")
        }
    }
    
}
