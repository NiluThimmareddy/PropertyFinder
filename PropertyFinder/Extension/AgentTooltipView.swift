//
//  AgentTooltipView.swift
//  PropertyFinder
//
//  Created by Toqsoft on 28/12/26.
//

import UIKit

class AgentTooltipView: UIView {

    private let bubbleLayer = CAShapeLayer()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }

    private func setupView() {

        backgroundColor = .clear
        clipsToBounds = false

        bubbleLayer.fillColor = UIColor.white.cgColor

        bubbleLayer.shadowColor = UIColor.black.cgColor
        bubbleLayer.shadowOpacity = 0.15
        bubbleLayer.shadowRadius = 6
        bubbleLayer.shadowOffset = CGSize(width: 0, height: 3)

        layer.insertSublayer(bubbleLayer, at: 0)
    }

    override func layoutSubviews() {
        super.layoutSubviews()

        let arrowWidth: CGFloat = 24
        let arrowHeight: CGFloat = 12
        let cornerRadius: CGFloat = 20

        let w = bounds.width
        let h = bounds.height - arrowHeight
        let centerX = w - 35

        let path = UIBezierPath()

        path.move(to: CGPoint(x: cornerRadius, y: 0))

        // Top right corner
        path.addLine(to: CGPoint(x: w - cornerRadius, y: 0))
        path.addQuadCurve(
            to: CGPoint(x: w, y: cornerRadius),
            controlPoint: CGPoint(x: w, y: 0)
        )

        // Bottom right corner
        path.addLine(to: CGPoint(x: w, y: h - cornerRadius))
        path.addQuadCurve(
            to: CGPoint(x: w - cornerRadius, y: h),
            controlPoint: CGPoint(x: w, y: h)
        )

        // Down arrow
        path.addLine(to: CGPoint(x: centerX + arrowWidth / 2, y: h))

        path.addLine(to: CGPoint(x: centerX, y: h + arrowHeight))

        path.addLine(to: CGPoint(x: centerX - arrowWidth / 2, y: h))

        // Bottom left corner
        path.addLine(to: CGPoint(x: cornerRadius, y: h))
        path.addQuadCurve(
            to: CGPoint(x: 0, y: h - cornerRadius),
            controlPoint: CGPoint(x: 0, y: h)
        )

        // Top left corner
        path.addLine(to: CGPoint(x: 0, y: cornerRadius))
        path.addQuadCurve(
            to: CGPoint(x: cornerRadius, y: 0),
            controlPoint: CGPoint(x: 0, y: 0)
        )

        path.close()

        bubbleLayer.frame = bounds
        bubbleLayer.path = path.cgPath
        bubbleLayer.shadowPath = path.cgPath
    }
}
