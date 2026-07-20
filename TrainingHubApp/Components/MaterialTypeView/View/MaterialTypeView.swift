//
//  MaterialTypeView.swift
//  TrainingHubApp
//
//  Created by test on 19/07/2026.
//

import UIKit
import RxSwift
import RxCocoa

class MaterialTypeView: UIView {

    @IBOutlet weak var roundedView: RoundedView!
    @IBOutlet weak var pillLabel: UILabel!

    let disposeBag = DisposeBag()
    var vm: MaterialTypeViewModel? = nil

    private let gradientLayer = CAGradientLayer()


    override var intrinsicContentSize: CGSize {
        let labelWidth = pillLabel?.intrinsicContentSize.width ?? 0
        return CGSize(width: labelWidth + 32, height: 26)
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        commonInit()
    }

    private func commonInit() {
        let bundle = Bundle(for: type(of: self))
        let nib = UINib(nibName: "MaterialTypeView", bundle: bundle)
        guard let view = nib.instantiate(withOwner: self, options: nil).first as? UIView else { return }

        view.translatesAutoresizingMaskIntoConstraints = true
        view.frame = self.bounds
        view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        addSubview(view)

        setupGradient()
    }

    private func setupGradient() {
        gradientLayer.startPoint = CGPoint(x: 0.0, y: 0.0)
        gradientLayer.endPoint = CGPoint(x: 0.0, y: 1.0)

        roundedView.layer.insertSublayer(gradientLayer, at: 0)
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        gradientLayer.frame = roundedView.bounds
        roundedView.layer.cornerRadius = roundedView.frame.height / 2
    }

    func bind(to vm: MaterialTypeViewModel) {
        self.vm = vm

        guard let _ = pillLabel, let roundedView = roundedView else {
            print("⚠️ Warning: bind called before outlets were initialized.")
            return
        }

        self.vm?.label
            .asDriver(onErrorJustReturn: "ERR")
            .drive(onNext: { [weak self] text in
                guard let self = self else { return }
                self.pillLabel.text = text

                self.invalidateIntrinsicContentSize()
                self.superview?.setNeedsLayout()
                self.superview?.layoutIfNeeded()
            })
            .disposed(by: disposeBag)

        self.invalidateIntrinsicContentSize()

        self.vm?.color
            .asDriver(onErrorJustReturn: .purple)
            .drive(onNext: { [weak self] baseColor in
                let secondaryColor = baseColor.darker(by: 50)
                self?.gradientLayer.colors = [baseColor.cgColor, secondaryColor.cgColor]

                roundedView.backgroundColor = .clear
            })
            .disposed(by: disposeBag)
    }
}
