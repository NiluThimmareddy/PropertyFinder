//
//  ComparedPropertiesListVC.swift
//  PropertyFinder
//
//  Created by Toqsoft on 07/12/26.
//

import UIKit

class ComparedPropertiesListVC: UIViewController {

    
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var insideScrollView: UIView!
    @IBOutlet weak var backButton: UIButton!
    @IBOutlet weak var topView: UIView!
    @IBOutlet weak var compareTitleLabel: UILabel!
    @IBOutlet weak var comparePropertiesCountLabel: UILabel!
    @IBOutlet weak var clearAllButton: UIButton!
    @IBOutlet weak var propertiesListCollectionView: UICollectionView!
    @IBOutlet weak var metricComparisonLabel: UILabel!
    @IBOutlet weak var propALabel: UILabel!
    @IBOutlet weak var propBLabel: UILabel!
    @IBOutlet weak var priceAndAreaView: UIView!
    @IBOutlet weak var priceAndAreaLabel: UILabel!
    @IBOutlet weak var askingAmountLabel: UILabel!
    @IBOutlet weak var property1AskingAmountLabel: UILabel!
    @IBOutlet weak var perMonthLabel: UILabel!
    @IBOutlet weak var property2AskingAmountLabel: UILabel!
    @IBOutlet weak var totalPurchaseLabel: UILabel!
    @IBOutlet weak var priceAreUnitLabel: UILabel!
    @IBOutlet weak var property1PricePerUnitAreaLabel: UILabel!
    @IBOutlet weak var sqftPerMonthLabel: UILabel!
    @IBOutlet weak var property2PricePerUnitAreaLabel: UILabel!
    @IBOutlet weak var sqftAssetLabel: UILabel!
    @IBOutlet weak var spaceAndPropertyView: UIView!
    @IBOutlet weak var spaceAndPropertyDetailsLabel: UILabel!
    @IBOutlet weak var usableFloorAreaLabel: UILabel!
    @IBOutlet weak var property1UsableFloorAreaSQFTLabel: UILabel!
    @IBOutlet weak var property2UsableFloorAreaSQFTLabel: UILabel!
    @IBOutlet weak var bedsAndBathsLabel: UILabel!
    @IBOutlet weak var property1BedsCountLabel: UILabel!
    @IBOutlet weak var property1bathCountLabel: UILabel!
    @IBOutlet weak var property2BedsCountsLabel: UILabel!
    @IBOutlet weak var property2BathCountLabel: UILabel!
    @IBOutlet weak var keyAmenitiesView: UIView!
    @IBOutlet weak var keyAmenitiesLabel: UILabel!
    @IBOutlet weak var bolconyAndTerraceLabel: UILabel!
    @IBOutlet weak var property1BalconySQFTLabel: UILabel!
    @IBOutlet weak var property1BalconyTypeLabel: UILabel!
    @IBOutlet weak var property2TerraceLabel: UILabel!
    @IBOutlet weak var property2RoofTeraceLabel: UILabel!
    @IBOutlet weak var allocatedParkingLabel: UILabel!
    @IBOutlet weak var property1AllocatedParkingLabel: UILabel!
    @IBOutlet weak var property1ParkingTypeLabel: UILabel!
    @IBOutlet weak var property2AllocatedParkingLabel: UILabel!
    @IBOutlet weak var property2ParkingTypeLabel: UILabel!
    @IBOutlet weak var elevatorLabel: UILabel!
    @IBOutlet weak var property1ElevatorLabel: UILabel!
    @IBOutlet weak var property2ElevatorLabel: UILabel!
    @IBOutlet weak var centralACLabel: UILabel!
    @IBOutlet weak var property1CentralACLabel: UILabel!
    @IBOutlet weak var property2CentralACLabel: UILabel!
    @IBOutlet weak var furnishedStateLabel: UILabel!
    @IBOutlet weak var property1FurnishedStateLabel: UILabel!
    @IBOutlet weak var property2FurnishedStateLabel: UILabel!
    @IBOutlet weak var property1FurnishedAreaLabel: UILabel!
    @IBOutlet weak var property2FurnishedAreaLabel: UILabel!
    @IBOutlet weak var securityAndConciergeLabel: UILabel!
    @IBOutlet weak var property1SecurityConciergeLabel: UILabel!
    @IBOutlet weak var property2SecurityConciergeLabel: UILabel!
    @IBOutlet weak var videoInterComLabel: UILabel!
    @IBOutlet weak var gatedSecurityLabel: UILabel!
    @IBOutlet weak var locationProjectInformationlabel: UILabel!
    @IBOutlet weak var propertyLocationLabel: UILabel!
    @IBOutlet weak var property1Locationlabel: UILabel!
    @IBOutlet weak var property2Locationlabel: UILabel!
    @IBOutlet weak var property1EmbassysectorLabel: UILabel!
    @IBOutlet weak var diplomaticEnclaveLabel: UILabel!
    @IBOutlet weak var projectInformationlabel: UILabel!
    @IBOutlet weak var property1ProjectInformationlabel: UILabel!
    @IBOutlet weak var property2ProjectInformationLabel: UILabel!
    @IBOutlet weak var property1ProjectCompletedYearLabel: UILabel!
    @IBOutlet weak var property2ProjectCompletedYearLabel: UILabel!
    @IBOutlet weak var backToSearchButton: UIButton!
    
    let compareProperties: [CompareProperty] = [
        CompareProperty(imageName: "ic_compare_apartment",badgeType: "Rent",referenceId: "REF-DAM-1042",title: "Modern Apartment",location: "Abu Roumman, Damascus",priceValue: "1,450k",priceCurrency: "SYP",priceSuffix: "/mo"
        ),
        CompareProperty(imageName: "ic_compare_villa",badgeType: "Sale",referenceId: "REF-DAM-2089",title: "Diplomatic Villa",location: "Malki Diplomatic, Damascus",priceValue: "12.8M",priceCurrency: "SYP",
            priceSuffix: nil 
        )
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        propertiesListCollectionView.register(UINib(nibName: "ComparePropertyCVC", bundle: nil), forCellWithReuseIdentifier: "ComparePropertyCVC")
        if let layouts = propertiesListCollectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layouts.estimatedItemSize = .zero
        }

    }

    @IBAction func backButtonAction(_ sender: Any) {
        self.dismiss(animated: true)
    }
    
    @IBAction func clearAllButtonAction(_ sender: Any) {
    }
    
    @IBAction func backToSearchButtonAction(_ sender: Any) {
        let storyboard = storyboard?.instantiateViewController(withIdentifier: "HomeViewController") as! HomeViewController
        storyboard.modalPresentationStyle = .fullScreen
        present(storyboard, animated: true)
    }
}

extension ComparedPropertiesListVC : UICollectionViewDelegate, UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return compareProperties.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ComparePropertyCVC", for: indexPath) as! ComparePropertyCVC
        let compare = compareProperties[indexPath.row]
        cell.configure(_with: compare)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionView.frame.width / 2, height: collectionView.frame.height)
    }
}
