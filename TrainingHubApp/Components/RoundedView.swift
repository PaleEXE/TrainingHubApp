//
//  RoundedView.swift
//  TrainingHubApp
//
//  Created by test on 19/07/2026.
//

import UIKit

@IBDesignable class RoundedView: UIView {

    @IBInspectable var masksToBounds: Bool = true {
        didSet { clipsToBounds = masksToBounds }
    }

    @IBInspectable var fullyRounded: Bool = true {
        didSet { setNeedsLayout() }
    }

    @IBInspectable var cornerRadius: CGFloat = 8 {
        didSet { setNeedsLayout() }
    }

    @IBInspectable var borderWidth: CGFloat = 0 {
        didSet { layer.borderWidth = borderWidth }
    }

    @IBInspectable var borderColor: UIColor = .white {
        didSet { layer.borderColor = borderColor.cgColor }
    }

    @IBInspectable var topLeft: Bool = true { didSet { setNeedsLayout() } }
    @IBInspectable var topRight: Bool = true { didSet { setNeedsLayout() } }
    @IBInspectable var bottomLeft: Bool = true { didSet { setNeedsLayout() } }
    @IBInspectable var bottomRight: Bool = true { didSet { setNeedsLayout() } }

    override init(frame: CGRect) {
        super.init(frame: frame)
        sharedInit()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        sharedInit()
    }

    override func prepareForInterfaceBuilder() {
        super.prepareForInterfaceBuilder()
        sharedInit()
    }

    private func sharedInit() {
        layer.borderWidth = borderWidth
        layer.borderColor = borderColor.cgColor
        clipsToBounds = masksToBounds
        layer.cornerCurve = .continuous
    }

    override func layoutSubviews() {
        super.layoutSubviews()

        layer.cornerRadius = fullyRounded ? bounds.height / 2 : cornerRadius

        var cornerMask = CACornerMask()
        if topLeft { cornerMask.insert(.layerMinXMinYCorner) }
        if topRight { cornerMask.insert(.layerMaxXMinYCorner) }
        if bottomLeft { cornerMask.insert(.layerMinXMaxYCorner) }
        if bottomRight { cornerMask.insert(.layerMaxXMaxYCorner) }

        layer.maskedCorners = cornerMask
    }
}
