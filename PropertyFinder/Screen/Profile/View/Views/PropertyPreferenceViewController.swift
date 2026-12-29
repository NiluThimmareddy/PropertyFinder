//
//  PropertyPreferenceViewController.swift
//  PropertyFinder
//
//  Created by ToqSoft on 22/12/26.
//

import UIKit

class PropertyPreferenceViewController: UIViewController {

    
    @IBOutlet weak var backButton: UIButton!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    

    @IBAction func backButtonTapped(_ sender: UIButton) {
        
        dismiss(animated: true)
    }
    
}
