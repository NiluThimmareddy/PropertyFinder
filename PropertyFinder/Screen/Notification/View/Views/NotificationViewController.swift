//
//  NotificationViewController.swift
//  PropertyFinder
//
//  Created by Toqsoft on 30/11/26.
//

import UIKit

class NotificationViewController: UIViewController {

    let notificationData : [NotificationModel] = []
    
    private var hasEmptyStatePresent : Bool = false
    override func viewDidLoad() {
        super.viewDidLoad()
        enableSwipeToGoBack()
        setUpUI()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        guard notificationData.isEmpty ,!hasEmptyStatePresent  else { return }
        showEmptyState()
        hasEmptyStatePresent = true
    }
}

extension NotificationViewController {
    
    func setUpUI(){
        
    }
    
    func showEmptyState(){
        if  notificationData.isEmpty {
            // call empty state page
           
                let storyboard = UIStoryboard(name: "Empty", bundle: nil)
            
            guard  let vc = storyboard.instantiateViewController(withIdentifier: "EmptyViewController") as? EmptyViewController else {
                return
            }
                vc.modalPresentationStyle = .overFullScreen
                vc.currentIndex = 1
            
            guard let presentingVC = self.presentingViewController else {
                return
            }
            
            self.dismiss(animated: true){
                presentingVC.present(vc, animated: true, completion: nil)
            }
            
        }else{
           // load tableview data
        }
    }
}
