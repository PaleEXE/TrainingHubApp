//
//  Material.swift
//  TrainingHubApp
//
//  Created by test on 19/07/2026.
//

import UIKit

class Material {
    let image: UIImage
    let type: MaterialType
    let title: String
    let description: String

    init(image: UIImage, type: MaterialType, title: String, description: String) {
        self.image = image
        self.type = type
        self.title = title
        self.description = description
    }

    func contins(_ query: String) -> Bool{
        return self.description.contains(query) ||
        self.title.contains(query) ||
        self.type.label.contains(query)
    }
}
