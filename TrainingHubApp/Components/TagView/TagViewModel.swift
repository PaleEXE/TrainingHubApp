//
//  TagViewModel.swift
//  TrainingHubApp
//
//  Created by test on 19/07/2026.
//

import UIKit
import RxSwift
import RxCocoa

class TagViewModel {
    let label: BehaviorRelay<String>
    let color: BehaviorRelay<UIColor>

    init(with model: Tag) {
        label = BehaviorRelay(value: model.label)
        color = BehaviorRelay(value: model.color)
    }
}
