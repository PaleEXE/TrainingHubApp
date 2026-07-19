//
//  TrainingHubViewController.swift
//  TrainingHubApp
//
//  Created by test on 19/07/2026.
//

import UIKit

class TrainingHubViewController: UIViewController {

    @IBOutlet weak var searchBar: RightLensSearchBar!
    @IBOutlet weak var FilterButton: UIButton!
    @IBOutlet weak var materialTableView: UITableView!

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Training Hub"
    }
}
