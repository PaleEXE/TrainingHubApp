//
//  FilterRowView.swift
//  TrainingHubApp
//
//  Created by test on 20/07/2026.
//

import UIKit
import RxSwift
import RxCocoa

class FilterRowView: UIView, UICollectionViewDelegateFlowLayout {

    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var filterCollectionView: UICollectionView!

    var disposeBag = DisposeBag()
    private var vm: FilterViewModel?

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
        let nib = UINib(nibName: "FilterRowView", bundle: bundle)
        guard let view = nib.instantiate(withOwner: self, options: nil).first as? UIView else { return }
        
        view.translatesAutoresizingMaskIntoConstraints = true
        view.frame = self.bounds
        view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        addSubview(view)
        
        setupCollectionViewLayout()
    }

    private func setupCollectionViewLayout() {
        guard let layout = filterCollectionView.collectionViewLayout as? UICollectionViewFlowLayout else { return }
        layout.scrollDirection = .horizontal
        layout.minimumInteritemSpacing = 8
        layout.minimumLineSpacing = 8
        filterCollectionView.showsHorizontalScrollIndicator = false
        
        filterCollectionView.register(
            UINib(nibName: "FilterCollectionViewCell", bundle: nil),
            forCellWithReuseIdentifier: "FilterCollectionViewCell"
        )
    }

    func bind(title: String, to vm: FilterViewModel) {
        self.disposeBag = DisposeBag()
        self.vm = vm
        self.titleLabel.text = title

        filterCollectionView.rx
            .setDelegate(self)
            .disposed(by: disposeBag)

        vm.filterOptions
            .bind(to: filterCollectionView.rx.items(
                cellIdentifier: "FilterCollectionViewCell",
                cellType: FilterCollectionViewCell.self
            )) { _, opt, cell in
                let cellVM = FilterCollectionViewCellModel(model: opt)
                cell.bind(to: cellVM)
            }
            .disposed(by: disposeBag)

        filterCollectionView.rx
            .modelSelected(FilterOption.self)
            .subscribe(onNext: { [weak self] tappedFilter in
                self?.vm?.selectedOption.accept(tappedFilter)
            })
            .disposed(by: disposeBag)

        vm.filterOptions
            .asDriver()
            .drive(onNext: { [weak self] _ in
                self?.filterCollectionView.collectionViewLayout.invalidateLayout()
            })
            .disposed(by: disposeBag)
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        guard let options = vm?.filterOptions.value, indexPath.row < options.count else { return .zero }

        let text = options[indexPath.row].label
        let font = UIFont.systemFont(ofSize: 17)
        let textAttributes = [NSAttributedString.Key.font: font]
        let maxExpectedSize = CGSize(width: CGFloat.greatestFiniteMagnitude, height: collectionView.bounds.height)

        let textWidth = text.boundingRect(
            with: maxExpectedSize,
            options: [.usesLineFragmentOrigin],
            attributes: textAttributes,
            context: nil
        ).width

        let leftRightEdgePadding: CGFloat = 24
        let imageWidth: CGFloat = 20.33
        let stackSpacing: CGFloat = 6

        let totalComputedWidth = ceil(textWidth + leftRightEdgePadding + imageWidth + stackSpacing)
        return CGSize(width: totalComputedWidth, height: collectionView.bounds.height)
    }
}
