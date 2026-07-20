//
//  MaterialType.swift
//  TrainingHubApp
//
//  Created by test on 19/07/2026.
//

import UIKit

enum MaterialType: CaseIterable, FilterRepresentable {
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

    var key: String {
        switch self {
        case .b2B: return "b2b"
        case .eReload: return "erd"
        case .roaming: return "rom"
        }
    }
}
