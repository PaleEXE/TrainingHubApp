//
//  TrainingHubViewControllerModel.swift
//  TrainingHubApp
//
//  Created by test on 19/07/2026.
//

import UIKit
import RxSwift
import RxCocoa

class TrainingHubViewControllerModel {
    let materials = BehaviorRelay(value: [
        Material(image: UIImage(named: "grock")!, tag: .roaming, title: "Grock", description: "How to make enemy's MM delete game in 6 mins"),
        Material(image: UIImage(named: "karrie")!, tag: .b2B, title: "Karrie", description: "OH NO!"),
        Material(image: UIImage(named: "lance")!, tag: .eReload, title: "Lancelot", description: "Swing Swing and the Enemy Vanishes"),
    ])

    let searchedMaterial = BehaviorRelay<[Material]>(value: [])

    let searchQuery = BehaviorRelay(value: "")

    init() {
        searchedMaterial.accept(materials.value)
    }

    func search() {
        let query = searchQuery.value
    
        if query.isEmpty {
            searchedMaterial.accept(materials.value)
            return
        }

        let result = materials.value.filter {
            $0.contins(query)
        }
        searchedMaterial.accept(result)
    }
}
