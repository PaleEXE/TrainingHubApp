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
    @IBOutlet weak var FilterButton: UIButton!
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
        materialTableView.estimatedRowHeight = 100

        materialTableView.register(
            UINib(nibName: "MaterialTableViewCell", bundle: nil),
            forCellReuseIdentifier: "MaterialTableViewCell"
        )
    }

    func setupBindings() {
        bindMaterialTableView()
        bindSearchTextField()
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
}
