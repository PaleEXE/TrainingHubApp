//
//  FilterRepresentable.swift
//  TrainingHubApp
//
//  Created by test on 20/07/2026.
//

import Foundation

protocol FilterRepresentable {
    var label: String { get }
    var key: String { get }
}

extension CaseIterable where Self: FilterRepresentable {
    static func generateFilterOptions(includeAll: Bool = true) -> [FilterOption] {
        var options: [FilterOption] = []

        if includeAll {
            options.append(FilterOption(label: "All", key: "all", isSelected: true))
        }

        let mappedOptions = self.allCases.map { caseInstance in
            FilterOption(label: caseInstance.label, key: caseInstance.key)
        }

        options.append(contentsOf: mappedOptions)
        return options
    }
}
