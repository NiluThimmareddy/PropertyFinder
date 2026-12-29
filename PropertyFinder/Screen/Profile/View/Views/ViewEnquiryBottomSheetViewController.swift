//
//  ViewEnquiryBottomSheetViewController.swift
//  PropertyFinder
//
//  Created by ToqSoft on 15/12/26.
//

import UIKit

class ViewEnquiryBottomSheetViewController: UIViewController {

    @IBOutlet weak var closeButton: UIButton!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        
    }
    

    @IBAction func closeButtonTapped(_ sender: UIButton) {
        
        dismiss(animated: true)
    }
    
}
