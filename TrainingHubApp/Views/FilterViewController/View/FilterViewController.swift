//
//  FilterViewController.swift
//  TrainingHubApp
//
//  Created by test on 20/07/2026.
//

import UIKit
import RxSwift
import RxCocoa

class FilterViewController: UIViewController {

    @IBOutlet weak var masterStackView: UIStackView!
    @IBOutlet weak var applyButton: UIButton!
    @IBOutlet weak var clearFiltersButton: UIButton!

    let applyTappedSubject = PublishSubject<[[FilterOption]]>()
    var applyTapped: Observable<[[FilterOption]]> { applyTappedSubject.asObservable() }

    let disposeBag = DisposeBag()

    private var rowViewModels: [FilterViewModel] = []

    init(groups: [FilterGroup]) {
        super.init(nibName: "FilterViewController", bundle: nil)

        
        self.rowViewModels = groups.map { group in
            FilterViewModel(title: group.title, availableOptions: group.availableOptions, alreadySelected: group.selectedOptions)
        }
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        buildDynamicFilterRows()
        bindActionControls()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()

        view.layoutIfNeeded()

        let targetSize = CGSize(
            width: view.bounds.width,
            height: UIView.layoutFittingCompressedSize.height
        )

        let height = view.systemLayoutSizeFitting(
            targetSize,
            withHorizontalFittingPriority: .required,
            verticalFittingPriority: .fittingSizeLevel
        ).height

        preferredContentSize.height = height
    }

    private func buildDynamicFilterRows() {
        
        let insertIndex = masterStackView.arrangedSubviews.count - 2

        for (index, vm) in rowViewModels.enumerated() {
            let rowView = FilterRowView()

            rowView.bind(title: vm.title, to: vm)

            masterStackView.insertArrangedSubview(rowView, at: insertIndex + index)
        }
    }

    private func bindActionControls() {
        clearFiltersButton.rx.tap
            .subscribe(onNext: { [weak self] in
                guard let self = self else { return }
                self.rowViewModels.forEach { $0.clearFilters() }

                let emptyResults = self.rowViewModels.map { _ in [FilterOption]() }
                self.applyTappedSubject.onNext(emptyResults)
                self.dismiss(animated: true)
            })
            .disposed(by: disposeBag)

        
        applyButton.rx.tap
            .subscribe(onNext: { [weak self] in
                guard let self = self else { return }
                let finalSelections = self.rowViewModels.map { $0.selectedOptions.value }

                self.applyTappedSubject.onNext(finalSelections)
                self.dismiss(animated: true)
            })
            .disposed(by: disposeBag)
    }
}
