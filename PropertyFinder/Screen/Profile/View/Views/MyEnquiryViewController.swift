//
//  MyEnquiryViewController.swift
//  PropertyFinder
//
//  Created by ToqSoft on 14/12/26.
//

import UIKit

class MyEnquiryViewController: UIViewController {

    @IBOutlet weak var backButton: UIButton!
    @IBOutlet weak var searchEnquiryTextField: UITextField!
    @IBOutlet weak var enquiresCountLabel: UILabel!
    @IBOutlet weak var enquiryStatusCollectionView: UICollectionView!
    @IBOutlet weak var sortByButton: UIButton!
    @IBOutlet weak var enquiryPropertyTableView: UITableView!
    @IBOutlet weak var enquiryPropertyTableViewHeight: NSLayoutConstraint!
    
    
    var enquiryStatusData : [EnquiryStatusModel] = [
        EnquiryStatusModel(title: "All"),
        EnquiryStatusModel(title: "Sent"),
        EnquiryStatusModel(title: "In Progress"),
        EnquiryStatusModel(title: "Responded"),
        EnquiryStatusModel(title: "Closed")
    ]
    
    var enquiryPropertyData : [EnquiryPropertyModel] = [
        EnquiryPropertyModel(image: "im_EnquiryApartment", type: "APARTMENT", status: "IN PROGRESS", referenceID: "REF #ENQ-9842", date: "Oct 24, 2024 · 14:15", title: "Luxury 3 Bedroom Panoramic Apartment", locationIcon: "ic_mapIcon", location: "Damascus, Downtown Central District (Abu Roummanieh & Malki)", priceTitle: "List Price", price: "$ 1,200,000,000", bed: 3, area: "220 m²", agentName: "Omar Al-Chami", agentInitial: "", agentImage: "", agenyName: "Broker #DAM-402 · Malki", agentRespond: "Assigned", agentMessage: "“Broker has reviewed your 2400 Sahm deed inquiry and requested official cadastral plan extracts.”", agentRespondDate: "Oct 24, 2024 · 14:15"),
        
        EnquiryPropertyModel(image: "im_EnquiryVilla", type: "STANDALONE VILLA", status: "RESPONDED", referenceID: "REF #ENQ-9831", date: "Oct 21, 2024 · 16:40", title: "Modern Diplomatic Villa with Landscaped Garden", locationIcon: "ic_mapIcon", location: "Damascus, Rawda Diplomatic Enclave", priceTitle: "List Price", price: "$ 3,400,000,000", bed: 5, area: "550 m²", agentName: "Kinan Al-Bitar", agentInitial: "", agentImage: "", agenyName: "Prestige Estates · Court Certified", agentRespond: "Docs Attached", agentMessage: "“Marhaba Shahul! I have uploaded the requested...”", agentRespondDate: "Dec 25, 2025 · 10:30"),
        
        EnquiryPropertyModel(image: "im_EnquiryCommercial", type: "COMMERCIAL · RENT", status: "IN PROGRESS", referenceID: "REF #ENQ-9788", date: "Oct 18, 2024 · 10:10", title: "Prime Commercial Office Space with Generator", locationIcon: "ic_mapIcon", location: "Damascus, Mezzeh High Street Commercial Zone", priceTitle: "Annual Rent", price: "$ 850,000,000 / yr", bed: 4, area: "410 m²", agentName: "Eng. Leila Hamdan", agentInitial: "", agentImage: "", agenyName: "Pending agent intake", agentRespond: "Schedule Set", agentMessage: "“Viewing schedule confirmed for Saturday Oct 26...”", agentRespondDate: "Jan 25, 2025 · 12:15"),
        
        EnquiryPropertyModel(image: "im_EnquiryResident", type: "HISTORIC RESIDENTIAL", status: "SENT", referenceID: "REF #ENQ-9650", date: "Oct 12, 2024 · 09:30", title: "Spacious Traditional Family Residence with Courtyard", locationIcon: "ic_mapIcon", location: "Damascus, Old City Historic Quarter (Bab Touma)", priceTitle: "List Price", price: "$ 1,600,000,000", bed: 5, area: "660 m²", agentName: "Old Damascus Heritage Realty", agentInitial: "", agentImage: "", agenyName: "Pending agent intake", agentRespond: "Queued", agentMessage: "“Your initial inquiry regarding restoration permits...”", agentRespondDate: "Mar 21, 2024 · 19:45")
    ]
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupTextFieldsLeftIcon(textField: searchEnquiryTextField, iconName: "magnifyingglass")
        
        registerEnquireStatusCollectionViewCell()
        registerEnquirePropertyTableviewCell()
        
        reloadTableViewAndUpdateHeight(enquiryPropertyTableView, enquiryPropertyTableViewHeight)
        
    }
    
    func registerEnquireStatusCollectionViewCell(){
        
        enquiryStatusCollectionView.register(UINib(nibName: "EnquiryStatusCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "EnquiryStatusCollectionViewCell")
        
        enquiryStatusCollectionView.delegate = self
        enquiryStatusCollectionView.dataSource = self
        
        if let layout = enquiryStatusCollectionView.collectionViewLayout as? UICollectionViewFlowLayout{
            layout.estimatedItemSize = .zero
            layout.minimumLineSpacing = 0
            layout.minimumInteritemSpacing = 0
        }
    }
    
    func registerEnquirePropertyTableviewCell(){
        
        enquiryPropertyTableView.register(UINib(nibName: "EnquiryPropertyTableViewCell", bundle: nil), forCellReuseIdentifier: "EnquiryPropertyTableViewCell")
        enquiryPropertyTableView.delegate = self
        enquiryPropertyTableView.dataSource = self
        
        enquiryPropertyTableView.rowHeight = UITableView.automaticDimension
        enquiryPropertyTableView.estimatedRowHeight = 765
    }

    func setupTextFieldsLeftIcon(textField : UITextField, iconName : String){
        
        let iconContainterView = UIView(frame: CGRect(x: 0, y: 0, width: 50, height: 25))
        let iconImageView = UIImageView(image: UIImage(systemName: iconName))
        iconImageView.frame = CGRect(x: 15, y: 0, width: 20, height: 20)
        iconImageView.tintColor = UIColor(hex: "#94A3B8")
        iconImageView.contentMode = .scaleAspectFit
        
        iconContainterView.addSubview(iconImageView)
        textField.leftView = iconContainterView
        textField.leftViewMode = .always
       
    }
    
    @IBAction func backButtonTapped(_ sender: UIButton) {
        
        dismiss(animated: true)
    }
    
    
    @IBAction func sortByButtonTapped(_ sender: UIButton) {
        
        let viewEnquiryBottomVC = storyboard?.instantiateViewController(withIdentifier: "ViewEnquiryBottomSheetViewController") as! ViewEnquiryBottomSheetViewController
        viewEnquiryBottomVC.modalPresentationStyle = .pageSheet
        present(viewEnquiryBottomVC, animated: true)
    }
    
    
    
}
extension MyEnquiryViewController : UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return enquiryStatusData.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cellData = collectionView.dequeueReusableCell(withReuseIdentifier: "EnquiryStatusCollectionViewCell", for: indexPath) as! EnquiryStatusCollectionViewCell
        
        let model = enquiryStatusData[indexPath.item]
        cellData.configureEnquiryCell(with: model)
        return cellData
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let title = enquiryStatusData[indexPath.item].title
        let font = UIFont.systemFont(ofSize: 13, weight: .medium)
        let width = title.size(withAttributes: [.font : font]).width
        
        return CGSize(width: width + 50, height: collectionView.frame.height)
    }
}
extension MyEnquiryViewController : UITableViewDelegate, UITableViewDataSource{
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return enquiryPropertyData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cellData = tableView.dequeueReusableCell(withIdentifier: "EnquiryPropertyTableViewCell") as! EnquiryPropertyTableViewCell
        let enquiryData = enquiryPropertyData[indexPath.row]
        cellData.configureEnquiryPrpertyCell(with: enquiryData)
        return cellData
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 765
    }
}
