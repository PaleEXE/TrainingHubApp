//
//  Tag.swift
//  TrainingHubApp
//
//  Created by test on 19/07/2026.
//

import UIKit

enum Tag {
    case b2B
    case eReload
    case roaming

    var label: String {
        switch self {
        case .b2B: return "B2B"
        case .eReload: return "E-Reload"
        case .roaming: return "Roaming"
        }
    }

    var color: UIColor {
        switch self {
        case .b2B: return .appYellow
        case .eReload: return .appGreen
        case .roaming: return .appBlue
        }
    }
}
