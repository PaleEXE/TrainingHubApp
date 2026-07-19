//
//  UIColorUtils.swift
//  TrainingHubApp
//
//  Created by test on 19/07/2026.
//

import UIKit

extension UIColor {
    func darker(by percentage: CGFloat = 15.0) -> UIColor {
        var hue: CGFloat = 0, saturation: CGFloat = 0, brightness: CGFloat = 0, alpha: CGFloat = 0
        if self.getHue(&hue, saturation: &saturation, brightness: &brightness, alpha: &alpha) {
            return UIColor(hue: hue, saturation: saturation, brightness: max(brightness - (percentage / 100.0), 0.0), alpha: alpha)
        }
        return self
    }
}
