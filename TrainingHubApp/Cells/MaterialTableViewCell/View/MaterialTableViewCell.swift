//
//  MaterialTableViewCell.swift
//  TrainingHubApp
//
//  Created by test on 19/07/2026.
//

import UIKit
import RxSwift
import RxCocoa

class MaterialTableViewCell: UITableViewCell {

    @IBOutlet weak var materialImageView: UIImageView!
    @IBOutlet weak var materialTypeView: MaterialTypeView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!

    var disposeBag = DisposeBag()
    var vm: MaterialTableViewCellModel? = nil

    override func awakeFromNib() {
        super.awakeFromNib()
        self.selectionStyle = .none
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        disposeBag = DisposeBag()
        materialImageView.image = nil
        materialTypeView.pillLabel.text = nil
        titleLabel.text = nil
        descriptionLabel.text = nil
    }

    func bind(to vm: MaterialTableViewCellModel) {
        self.vm = vm
        guard let mainVM = self.vm else { return }

        mainVM.image
            .asDriver(onErrorJustReturn: UIImage())
            .drive(materialImageView.rx.image)
            .disposed(by: disposeBag)

        let typeVM = MaterialTypeViewModel(with: mainVM.type.value)
        materialTypeView.bind(to: typeVM)

        mainVM.title
            .asDriver(onErrorJustReturn: "ERR")
            .drive(titleLabel.rx.text)
            .disposed(by: disposeBag)

        mainVM.description
            .asDriver(onErrorJustReturn: "ERR")
            .drive(descriptionLabel.rx.text)
            .disposed(by: disposeBag)
    }
}
