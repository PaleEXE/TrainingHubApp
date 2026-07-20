//
//  TrainingHubViewController.swift
//  TrainingHubApp
//
//  Created by test on 19/07/2026.
//

import UIKit
import RxSwift
import RxCocoa

class TrainingHubViewController: UIViewController {
    @IBOutlet weak var searchTextField: UITextField!
    @IBOutlet weak var filterButton: UIButton!
    @IBOutlet weak var filterCollectionView: UICollectionView!
    @IBOutlet weak var materialTableView: UITableView!

    let disposeBag = DisposeBag()
    let vm = TrainingHubViewControllerModel()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Training Hub"

        setupUI()
    }

    func setupUI() {
        setupMaterialTableView()
        setupBindings()
    }

    func setupMaterialTableView() {
        materialTableView.backgroundColor = .clear
        materialTableView.separatorStyle = .none
        materialTableView.rowHeight = UITableView.automaticDimension

        materialTableView.register(
            UINib(nibName: "MaterialTableViewCell", bundle: nil),
            forCellReuseIdentifier: "MaterialTableViewCell"
        )
    }

    func setupBindings() {
        bindMaterialTableView()
        bindSearchTextField()
        bindFilterButton()
    }

    func bindMaterialTableView() {
        vm.searchedMaterial
            .asDriver(onErrorJustReturn: [])
            .drive(materialTableView.rx.items(
                cellIdentifier: "MaterialTableViewCell",
                cellType: MaterialTableViewCell.self
            )) { _, material, cell in
                let materialVM = MaterialTableViewCellModel(with: material)
                cell.bind(to: materialVM)

            }
            .disposed(by: disposeBag)
    }

    func bindSearchTextField() {
        searchTextField.rx.text
            .orEmpty
            .bind(to: vm.searchQuery)
            .disposed(by: disposeBag)

        searchTextField.rx.controlEvent(.editingDidEndOnExit)
            .subscribe(onNext: { [weak self] in
                self?.vm.search()
                self?.searchTextField.resignFirstResponder()
            })
            .disposed(by: disposeBag)
    }

    func bindFilterButton() {
        filterButton.rx.tap
            .subscribe(onNext: { [weak self] in
                guard let self = self else { return }
                let filterVC = FilterViewController(groups: self.vm.filterGroups.value)

                filterVC.applyTapped
                    .subscribe(onNext: { [weak self] selectedOptionsPerGroup in
                        guard let self = self else { return }

                        var updatedGroups = self.vm.filterGroups.value

                        for (index, options) in selectedOptionsPerGroup.enumerated() {
                            if updatedGroups.indices.contains(index) {
                                updatedGroups[index].selectedOptions = options
                            }
                        }

                        self.vm.filterGroups.accept(updatedGroups)
                    })
                    .disposed(by: filterVC.disposeBag)

                if let sheet = filterVC.sheetPresentationController {
                    sheet.detents = [
                        .custom { context in
                            filterVC.loadViewIfNeeded()
                            let targetSize = CGSize(width: context.maximumDetentValue, height: UIView.layoutFittingCompressedSize.height)
                            let stackSize = filterVC.masterStackView.systemLayoutSizeFitting(
                                targetSize,
                                withHorizontalFittingPriority: .required,
                                verticalFittingPriority: .fittingSizeLevel
                            )
                            let totalRequiredHeight = stackSize.height + 21 + 50
                            return min(totalRequiredHeight, context.maximumDetentValue)
                        }
                    ]
                    sheet.prefersGrabberVisible = true
                    sheet.preferredCornerRadius = 26
                }

                self.present(filterVC, animated: true)
            })
            .disposed(by: disposeBag)
    }
}
