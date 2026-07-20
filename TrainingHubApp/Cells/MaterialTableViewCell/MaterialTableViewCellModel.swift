//
//  MaterialTableViewCellModel.swift
//  TrainingHubApp
//
//  Created by test on 19/07/2026.
//

import UIKit
import RxSwift
import RxCocoa

class MaterialTableViewCellModel {

    let image: BehaviorRelay<UIImage>
    let type: BehaviorRelay<MaterialType>
    let title: BehaviorRelay<String>
    let description: BehaviorRelay<String>

    init(with model: Material) {
        image = BehaviorRelay(value: model.image)
        title = BehaviorRelay(value: model.title)
        type = BehaviorRelay(value: model.type)
        description = BehaviorRelay(value: model.description)
    }
}
