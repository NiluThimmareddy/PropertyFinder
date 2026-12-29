//
//  Extension+UIView.swift
//  PropertyFinder
//
//  Created by Toqsoft on 23/11/26.
//

import Foundation
import UIKit

extension UIView {
    
    @IBInspectable var borderWidth: CGFloat {
        get { return layer.borderWidth }
        set { layer.borderWidth = newValue }
    }
    
    @IBInspectable var borderColor: UIColor {
        get { return UIColor(cgColor: layer.borderColor ?? UIColor.clear.cgColor) }
        set { layer.borderColor = newValue.cgColor }
    }
    
    @IBInspectable var cornerRadius: CGFloat {
        get { return layer.cornerRadius }
        set {
            layer.cornerRadius = newValue
        }
    }
    
    func addLightShadow() {
        self.layer.shadowColor = UIColor.black.cgColor
        self.layer.shadowOpacity = 0.10
        self.layer.shadowOffset = CGSize(width: 0, height: 2)
        self.layer.shadowRadius = 4
        self.layer.masksToBounds = false
    }
    
    func roundTopCorners(radius: CGFloat = 10) {
        layer.cornerRadius = radius
        layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        clipsToBounds = true
    }
    
    
    func roundBottomCorners(radius: CGFloat = 10) {
        layer.cornerRadius = radius
        layer.maskedCorners = [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]
        clipsToBounds = true
    }
    
    func applyOverviewGradient(color: UIColor) {

        let gradient: CAGradientLayer

        if let existingGradient = layer.sublayers?.first(
            where: { $0.name == "overviewGradient" }
        ) as? CAGradientLayer {

            gradient = existingGradient

        } else {

            gradient = CAGradientLayer()
            gradient.name = "overviewGradient"
            layer.addSublayer(gradient)
        }

        gradient.frame = bounds

        gradient.colors = [
            color.withAlphaComponent(0.9).cgColor,
            color.withAlphaComponent(0.3).cgColor,
            color.withAlphaComponent(0.0).cgColor
        ]

        gradient.locations = [0.0, 0.5, 1.0]

        gradient.startPoint = CGPoint(x: 0.5, y: 1.0)
        gradient.endPoint = CGPoint(x: 0.5, y: 0.0)

        gradient.cornerRadius = layer.cornerRadius
    }
}


func reloadTableViewAndUpdateHeight(_ tableView: UITableView, _ heightConstraint: NSLayoutConstraint) {
    
    tableView.reloadData()

    DispatchQueue.main.async {
        tableView.layoutIfNeeded()
        heightConstraint.constant = tableView.contentSize.height
    }
}


extension UIColor {
    
    convenience init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)

        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)

        let r = CGFloat((int >> 16) & 0xFF) / 255.0
        let g = CGFloat((int >> 8) & 0xFF) / 255.0
        let b = CGFloat(int & 0xFF) / 255.0

        self.init(red: r, green: g, blue: b, alpha: 1.0)
    }
}




extension UIViewController {

    func enableSwipeToGoBack() {

        let edgePan = UIScreenEdgePanGestureRecognizer(
            target: self,
            action: #selector(handleSwipeToGoBack(_:))
        )

        edgePan.edges = .left
        view.addGestureRecognizer(edgePan)
    }

    @objc private func handleSwipeToGoBack(
        _ gesture: UIScreenEdgePanGestureRecognizer
    ) {

        let translation = gesture.translation(in: view)

        if gesture.state == .ended {

            if translation.x > 100 {
                if presentingViewController != nil {
                    dismiss(animated: true)
                } else {
                    navigationController?.popViewController(
                        animated: true
                    )
                }
            }
        }
    }
}



extension UIViewController {

    func showSwipeBackHintIfNeeded() {

        let key = "hasShownSwipeBackHint"

        // Show only once per installation
        guard !UserDefaults.standard.bool(forKey: key) else {
            return
        }

//        UserDefaults.standard.set(true, forKey: key)

        let hintView = UIView()
        hintView.backgroundColor = UIColor.black.withAlphaComponent(0.75)
        hintView.layer.cornerRadius = 12
        hintView.translatesAutoresizingMaskIntoConstraints = false

        let arrow = UIImageView(
            image: UIImage(systemName: "arrow.right")
        )
        arrow.tintColor = .white
        arrow.contentMode = .scaleAspectFit
        arrow.translatesAutoresizingMaskIntoConstraints = false

        let messageLabel = UILabel()
        messageLabel.text = "Swipe right to go back"
        messageLabel.textColor = .white
        messageLabel.font = .systemFont(ofSize: 14, weight: .medium)
        messageLabel.translatesAutoresizingMaskIntoConstraints = false

        let stackView = UIStackView(
            arrangedSubviews: [arrow, messageLabel]
        )
        stackView.axis = .horizontal
        stackView.spacing = 10
        stackView.alignment = .center
        stackView.translatesAutoresizingMaskIntoConstraints = false

        hintView.addSubview(stackView)
        view.addSubview(hintView)

        NSLayoutConstraint.activate([

            hintView.centerXAnchor.constraint(
                equalTo: view.centerXAnchor
            ),

            hintView.centerYAnchor.constraint(
                equalTo: view.centerYAnchor
            ),

            stackView.topAnchor.constraint(
                equalTo: hintView.topAnchor,
                constant: 14
            ),

            stackView.bottomAnchor.constraint(
                equalTo: hintView.bottomAnchor,
                constant: -14
            ),

            stackView.leadingAnchor.constraint(
                equalTo: hintView.leadingAnchor,
                constant: 16
            ),

            stackView.trailingAnchor.constraint(
                equalTo: hintView.trailingAnchor,
                constant: -16
            ),

            arrow.widthAnchor.constraint(equalToConstant: 22),
            arrow.heightAnchor.constraint(equalToConstant: 22)
        ])

        // Animate arrow
        UIView.animate(
            withDuration: 0.5,
            delay: 0,
            options: [.autoreverse, .repeat, .allowUserInteraction],
            animations: {
                arrow.transform = CGAffineTransform(
                    translationX: 15,
                    y: 0
                )
            }
        )

        // Hide after 3 seconds
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {

            UIView.animate(withDuration: 0.3, animations: {
                hintView.alpha = 0
            }, completion: { _ in
                hintView.removeFromSuperview()
            })
        }
    }
}
