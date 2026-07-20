//
//  MaterialTypeViewModel.swift
//  TrainingHubApp
//
//  Created by test on 19/07/2026.
//

import UIKit
import RxSwift
import RxCocoa

class MaterialTypeViewModel {
    let label: BehaviorRelay<String>
    let color: BehaviorRelay<UIColor>

    init(with model: MaterialType) {
        label = BehaviorRelay(value: model.label)
        color = BehaviorRelay(value: model.color)
    }
}
