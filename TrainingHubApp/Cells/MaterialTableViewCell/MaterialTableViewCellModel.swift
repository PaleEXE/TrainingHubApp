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
    let tag: BehaviorRelay<Tag>
    let title: BehaviorRelay<String>
    let description: BehaviorRelay<String>

    init(with model: Material) {
        image = BehaviorRelay(value: model.image)
        title = BehaviorRelay(value: model.title)
        tag = BehaviorRelay(value: model.tag)
        description = BehaviorRelay(value: model.description)
    }
}
