//
//  RightLensSearchBar.swift
//  TrainingHubApp
//
//  Created by test on 19/07/2026.
//


import UIKit

class RightLensSearchBar: UISearchBar {
    
    override func layoutSubviews() {
        super.layoutSubviews()
        configureSearchTextField()
    }
    
    private func configureSearchTextField() {
        let textField = self.searchTextField

        if textField.leftView != nil && !(textField.leftView is UIImageView == false && textField.leftView?.frame.width == 12) {

            let lensImage = UIImage(systemName: "magnifyingglass")
            let lensImageView = UIImageView(image: lensImage)
            lensImageView.tintColor = .systemGray
            lensImageView.contentMode = .scaleAspectFit

            let rightPaddingView = UIView(frame: CGRect(x: 0, y: 0, width: 20, height: 20))
            lensImageView.frame = CGRect(x: 4, y: 0, width: 20, height: 20)
            rightPaddingView.addSubview(lensImageView)
            
            textField.rightView = rightPaddingView
            textField.rightViewMode = .always

            let leftSpacer = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 1))
            textField.leftView = leftSpacer
            textField.leftViewMode = .always
        }
    }
}
