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
        Material(image: UIImage(named: "grock")!, type: .roaming, title: "Grock", description: "How to make enemy's MM delete game in 6 mins"),
        Material(image: UIImage(named: "karrie")!, type: .b2B, title: "Karrie", description: "OH NO!"),
        Material(image: UIImage(named: "lance")!, type: .eReload, title: "Lancelot", description: "Swing Swing and the enemy vanishes"),
    ])

    let filterGroups = BehaviorRelay(value: [
        FilterGroup(title: "Material Type", availableOptions: MaterialType.generateFilterOptions(includeAll: true), selectedOptions: [])
    ])
    let searchedMaterial = BehaviorRelay<[Material]>(value: [])

    let searchQuery = BehaviorRelay(value: "")

    init() {
        searchedMaterial.accept(materials.value)

        filterGroups.subscribe(onNext: { [weak self] 

        })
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
