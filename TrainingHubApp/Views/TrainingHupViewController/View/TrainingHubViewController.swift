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
            .asDriver()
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
                let filterVC = FilterViewController(groups: [
                    FilterGroup(
                        title: "Material Type",
                        availableOptions: Tag.generateFilterOptions(includeAll: true),
                        selectedOptions: []
                    ),
                    FilterGroup(
                        title: "Content Type",
                        availableOptions: [
                            FilterOption(label: "PDF", key: "pdf"),
                            FilterOption(label: "Video", key: "vid")
                        ],
                        selectedOptions: []
                    ),
                ])
                
                if let sheet = filterVC.sheetPresentationController {
                    sheet.detents = [.medium()]
                    sheet.prefersGrabberVisible = true
                }
                self?.present(filterVC, animated: true)
            })
            .disposed(by: disposeBag)
    }
}
