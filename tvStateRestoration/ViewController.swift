//
//  ViewController.swift
//  tvStateRestoration
//
//  Created by Thomas Heß on 29.09.25.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet var label: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
        label.text = Date.now.description
    }
}

