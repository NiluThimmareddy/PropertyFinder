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
    
    var currentIndex = 0
    
    let emptyScreenData : [EmptyScreenModel] = [
        EmptyScreenModel(images: "im_emptyAppointments", title: "No Appointments Yet", description: "You haven't requested any property viewings yet. Find a property and schedule a visit.", buttonTitle: "Explore Properties", buttonIcon: "arrow.right"),
        EmptyScreenModel(images: "im_emptyNotifications", title: "You're All Caught Up!", description: "You don't have any notifications right now. Updates about new listings, price changes, enquiries, and viewings will appear here.", buttonTitle: "Explore Properties", buttonIcon: "ic_emptySearch"),
        EmptyScreenModel(images: "im_emptyProperties", title: "No Properties Found", description: "We couldn't find properties matching your current search. Try changing your location or adjusting your filters.", buttonTitle: "Clear Filters", buttonIcon: "ic_emptyFilter"),
        EmptyScreenModel(images: "im_emptyMessages", title: "No Messages Yet", description: "Your conversations with property listing representatives will appear here when you start a chat.", buttonTitle: "Find a Property", buttonIcon: "safari"),
        EmptyScreenModel(images: "im_emptyComparisons", title: "Compare Properties Side by Side", description: "No properties added yet. Add at least two properties to compare their features, prices and locations side by side.", buttonTitle: "Explore Properties", buttonIcon: "safari"),
        EmptyScreenModel(images: "im_emptySavedSearchs", title: "No Saved Searches Yet", description: "Save your search criteria to quickly find matching properties and receive real-time new listing alerts.", buttonTitle: "Start Searching", buttonIcon: "safari"),
        EmptyScreenModel(images: "im_emptyEnquires", title: "No Enquiries Yet", description: "Have questions about a property? Send an enquiry to the listing representative and track your conversations here.", buttonTitle: "Browse Properties", buttonIcon: "safari"),
        EmptyScreenModel(images: "im_emptyFavourites", title: "No Favourite Properties Yet", description: "Save residences you love by tapping the heart icon to curate your personal collection.", buttonTitle: "Explore Properties", buttonIcon: "ic_emptySearch"),
        EmptyScreenModel(images: "ic_pageNotFound", title: "Page Not Found", description: "Sorry, the page you’re looking for doesn’t exist or has been moved.", buttonTitle: "Back to Home", buttonIcon: "house"),
        EmptyScreenModel(images: "ic_unableToConnect", title: "Unable to Connect", description: "Check your internet connection and try again. We couldn’t connect to the marketplace.", buttonTitle: "Try Again", buttonIcon: "arrow.clockwise")
        
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        
        backToSearchButton.isHidden = true
        backToSearchButton.setTitle("Back to Search", for: .normal)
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
       
        
        //Hide and show Button
        backToSearchButton.isHidden = (model.title == "No Properties Found" ||
                                       model.title == "Page Not Found" ||
                                       model.title == "Unable to Connect" ? false : true)
        //Change Button title
        switch model.title{
            
        case "No Properties Found":
            backToSearchButton.setTitle("Back to Search", for: .normal)
            
        case "Page Not Found":
            backToSearchButton.setTitle("Browse Properties", for: .normal)
            
        case "Unable to Connect":
            backToSearchButton.setTitle("Back to Home", for: .normal)
            
        default:
            break
        }
    }
    
    @IBAction func emptyActionButtonTapped(_ sender: UIButton) {
        
        currentIndex = currentIndex + 1
        
        if currentIndex < emptyScreenData.count{
            updateEmptyScreens()
            
        }else{
            currentIndex = 0
            updateEmptyScreens()
        }
    }
    
    @IBAction func backToSearchButtonTapped(_ sender: UIButton) {
        
        dismiss(animated: true)
        
    }
}
