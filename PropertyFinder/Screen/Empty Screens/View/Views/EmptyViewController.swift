//
//  EmptyViewController.swift
//  PropertyFinder
//
//  Created by ToqSoft on 23/11/26.
//

import UIKit

class EmptyViewController: UIViewController {
    
    @IBOutlet weak var centerView: UIView!
    @IBOutlet weak var emptyimages: UIImageView!
    @IBOutlet weak var emptyTitleLabel: UILabel!
    @IBOutlet weak var emptyDescriptionLabel: UILabel!
    @IBOutlet weak var emptyActionButton: UIButton!
    @IBOutlet weak var backToSearchButton : UIButton!
    
    let emptyScreenData : [EmptyScreenModel] = [
        EmptyScreenModel(images: "im_emptyAppointments", title: "No Appointments Yet", description: "You haven't requested any property viewings yet. Find a property and schedule a visit.", buttonTitle: "Explore Properties", buttonIcon: "arrow.right"),
        EmptyScreenModel(images: "im_emptyNotifications", title: "You're All Caught Up!", description: "You don't have any notifications right now. Updates about new listings, price changes, enquiries, and viewings will appear here.", buttonTitle: "Explore Properties", buttonIcon: "ic_emptySearch"),
        EmptyScreenModel(images: "im_emptyProperties", title: "No Properties Found", description: "We couldn't find properties matching your current search. Try changing your location or adjusting your filters.", buttonTitle: "Clear Filters", buttonIcon: "ic_emptyFilter"),
        EmptyScreenModel(images: "im_emptyMessages", title: "No Messages Yet", description: "Your conversations with property listing representatives will appear here when you start a chat.", buttonTitle: "Find a Property", buttonIcon: "safari"),
        EmptyScreenModel(images: "im_emptyComparisons", title: "Compare Properties Side by Side", description: "Add at least two properties to evaluate their structural specs, price per sqft, and neighborhood indices together.", buttonTitle: "Explore Properties", buttonIcon: "safari"),
        EmptyScreenModel(images: "im_emptySavedSearchs", title: "No Saved Searches Yet", description: "Save your search criteria to quickly find matching properties and receive real-time new listing alerts.", buttonTitle: "Start Searching", buttonIcon: "safari"),
        EmptyScreenModel(images: "im_emptyEnquires", title: "No Enquiries Yet", description: "Have questions about a property? Send an enquiry to the listing representative and track your conversations here.", buttonTitle: "Browse Properties", buttonIcon: "safari"),
        EmptyScreenModel(images: "im_emptyFavourites", title: "No Favourite Properties Yet", description: "Save residences you love by tapping the heart icon to curate your personal collection.", buttonTitle: "Explore Properties", buttonIcon: "ic_emptySearch")
    ]
    
    var currentIndex = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        backToSearchButton.isHidden = true
        emptyActionButton.layer.cornerRadius = 12
        updateEmptyScreens()
    }
    
    func updateEmptyScreens(){
        let model = emptyScreenData[currentIndex]
        emptyimages.image = UIImage(named: model.images)
        emptyTitleLabel.text = model.title
        emptyDescriptionLabel.text = model.description
        emptyActionButton.setTitle(model.buttonTitle, for: .normal)
        
        //Add Assert and System Icons, Icon size with Padding
        if let systemIcon = UIImage(systemName: model.buttonIcon){
            
            let iconConfig = UIImage.SymbolConfiguration(scale: .medium)
            emptyActionButton.setImage(systemIcon.withConfiguration(iconConfig), for: .normal)
        }else{
            emptyActionButton.setImage(UIImage(named: model.buttonIcon), for: .normal)
        }
        emptyActionButton.configuration?.imagePadding = 8
        backToSearchButton.configuration?.imagePadding = 8
       
        //Icon Placement
        emptyActionButton.configuration?.imagePlacement = (model.title == "No Appointments Yet" ? .trailing : .leading)
       
        backToSearchButton.isHidden = (model.title == "No Properties Found" ? false : true)
       
    }
    
    @IBAction func emptyActionButtonTapped(_ sender: UIButton) {
        
//        currentIndex = currentIndex + 1
//        
//        if currentIndex < emptyScreenData.count{
//            updateEmptyScreens()
//            
//        }else{
//            currentIndex = 0
//            updateEmptyScreens()
//        }
        
//        switch currentIndex {
//       
//        case 2:
//            // search page
//        default :
//            
//            // present Properties page
//            
//            break
//        }
    }
    
    @IBAction func backToSearchButtonTapped(_ sender: UIButton) {
        dismiss(animated: true)
        
    }
}
