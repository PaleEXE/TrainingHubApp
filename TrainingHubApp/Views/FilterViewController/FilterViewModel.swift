//
//  FilterViewModel.swift
//  TrainingHubApp
//
//  Created by test on 20/07/2026.
//


//
//  FilterViewModel.swift
//  TicketsApp
//
//  Created by test on 02/07/2026.
//
import RxSwift
import RxCocoa

class FilterViewModel {
    let title: String
    let filterOptions: BehaviorRelay<[FilterOption]>

    let selectedOption = BehaviorRelay<FilterOption?>(value: nil)
    var selectedOptions = BehaviorRelay<[FilterOption]>(value: [])
    let disposeBag = DisposeBag()

    init(title: String, availableOptions: [FilterOption], alreadySelected: [FilterOption]) {
        self.title = title
        self.filterOptions = BehaviorRelay(value: availableOptions)

        selectedOptions
            .subscribe(onNext: { [weak self] opts in
                guard let self = self else { return }
                let options = self.filterOptions.value

                options.forEach { opt in
                    opt.isSelected = opts.contains(where: { $0 == opt })
                }

                if opts.isEmpty, let allIndex = options.firstIndex(where: { $0.key == "all" }) {
                    options[allIndex].isSelected = true
                }

                self.filterOptions.accept(options)
            })
            .disposed(by: disposeBag)

        selectedOptions.accept(alreadySelected)

        selectedOption
            .subscribe(onNext: { [weak self] tapped in
                guard let self = self, let tapped = tapped else { return }
                var selected = self.selectedOptions.value

                if tapped.key == "all" {
                    selected.removeAll()
                } else {
                    selected.removeAll(where: { $0.key == "all" })
                    let opt = self.filterOptions.value.first(where: { $0 == tapped })
                    opt?.isSelected.toggle()
                    if opt?.isSelected == true {
                        selected.append(opt!)
                    } else if opt?.isSelected == false {
                        selected.removeAll(where: { $0 == opt! })
                    }
                }

                self.selectedOptions.accept(selected)
            })
            .disposed(by: disposeBag)
    }

    func clearFilters() {
        self.selectedOptions.accept([])
    }
}
