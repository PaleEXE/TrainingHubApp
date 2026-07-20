//
//  FilterGroup.swift
//  TrainingHubApp
//
//  Created by test on 20/07/2026.
//


class FilterGroup {
    let title: String
    let availableOptions: [FilterOption]
    var selectedOptions: [FilterOption]

    init(title: String, availableOptions: [FilterOption], selectedOptions: [FilterOption]) {
        self.title = title
        self.availableOptions = availableOptions
        self.selectedOptions = selectedOptions
    }
}
