//
//  PropertyDetailsVC.swift
//  PropertyFinder
//
//  Created by Toqsoft on 22/12/26.
//

import UIKit

class PropertyDetailsVC: UIViewController {

    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var insideScrollView: UIView!
    @IBOutlet weak var backTopView: UIView!
    @IBOutlet weak var backButton: UIButton!
    @IBOutlet weak var propertyDetailsTitleLabel: UILabel!
    @IBOutlet weak var shareButton: UIButton!
    @IBOutlet weak var favouriteButton: UIButton!
    @IBOutlet weak var moreOptionsButton: UIButton!
    @IBOutlet weak var imagesView: UIView!
    @IBOutlet weak var propertyimagesCollectionView: UICollectionView!
    @IBOutlet weak var verifiedView: UIView!
    @IBOutlet weak var verifiedLabel: UILabel!
    @IBOutlet weak var playVideoTourButton: UIButton!
    @IBOutlet weak var photosCountButton: UIButton!
    @IBOutlet weak var propertyGalleryView: UIView!
    @IBOutlet weak var propertyGalleryOneImgView: UIImageView!
    @IBOutlet weak var propertyGallaryOneNameLabel: UILabel!
    @IBOutlet weak var propertyGalleryOneButton: UIButton!
    @IBOutlet weak var propertyGalleryTwoImgView: UIImageView!
    @IBOutlet weak var propertyGallaryTwoNameLabel: UILabel!
    @IBOutlet weak var propertyGalleryTowButton: UIButton!
    @IBOutlet weak var propertyGalleryThreeImgView: UIImageView!
    @IBOutlet weak var propertyGalleryThreeNameLabel: UILabel!
    @IBOutlet weak var propertyGalleryThreebutton: UIButton!
    @IBOutlet weak var propertyGalleryFourImgView: UIImageView!
    @IBOutlet weak var propertyGalleryFourNameLabel: UILabel!
    @IBOutlet weak var propertyGalleryFourButton: UIButton!
    @IBOutlet weak var agentView: UIView!
    @IBOutlet weak var insideAgentView: UIView!
    @IBOutlet weak var agentTooltipView: AgentTooltipView!
    @IBOutlet weak var agentImgBackView: UIView!
    @IBOutlet weak var agentImgView: UIImageView!
    @IBOutlet weak var closeAgentButton: UIButton!
    
    let property: [PropertyImage] = [
        PropertyImage(image: "ic_detailsImg1"),
        PropertyImage(image: "ic_detailsImg2"),
        PropertyImage(image: "ic_detailsImg3"),
        PropertyImage(image: "ic_detailsImg4")
    ]
    
    var featuredProperty: FeaturedProperty?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        [propertyGallaryOneNameLabel,propertyGallaryTwoNameLabel,propertyGalleryThreeNameLabel,propertyGalleryFourNameLabel].forEach { corners in
            corners.layer.cornerRadius = 10
            corners.layer.maskedCorners = [
                .layerMinXMaxYCorner,
                .layerMaxXMaxYCorner
            ]
            corners.clipsToBounds = true
        }
        propertyGalleryView.addLightShadow()
        propertyimagesCollectionView.register(UINib(nibName: "PropertyImagesCVC", bundle: nil), forCellWithReuseIdentifier: "PropertyImagesCVC")
        if let layouts = propertyimagesCollectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layouts.estimatedItemSize = .zero
        }
        
        guard let featured = featuredProperty else { return }
    }

    @IBAction func backButtonAction(_ sender: Any) {
        self.dismiss(animated: true)
    }
    
    @IBAction func shareButtonAction(_ sender: Any) {
    }
    
    @IBAction func favouriteButtonAction(_ sender: Any) {
    }
    
    @IBAction func moreOptionsbuttonaction(_ sender: Any) {
    }
    
    @IBAction func playVideoTourButtonAction(_ sender: Any) {
    }
    
    @IBAction func propertyGalleryOneButtonAction(_ sender: Any) {
    }
    
    @IBAction func propertyGalleryTwoButtonAction(_ sender: Any) {
    }
    
    @IBAction func propertyGalleryThreeButtonAction(_ sender: Any) {
    }
    
    @IBAction func propertyGalleryFourButtonAction(_ sender: Any) {
    }
    
    @IBAction func closeAgentButtonTapped(_ sender: Any) {
        agentView.isHidden = true
    }
    
    @IBAction func agentButtonTapped(_ sender: Any) {
        agentView.isHidden = true
        view.layoutIfNeeded()
        let bottomOffset = CGPoint(
            x: 0,
            y: max(
                -scrollView.adjustedContentInset.top,
                scrollView.contentSize.height
                    - scrollView.bounds.height
                    + scrollView.adjustedContentInset.bottom
            )
        )
        scrollView.setContentOffset(
            bottomOffset,
            animated: true
        )
    }
    
    @IBAction func requestViewingButtonAction(_ sender: Any) {
        let vc = storyboard?.instantiateViewController(withIdentifier: "RequestViewingVC") as! RequestViewingVC
        vc.modalPresentationStyle = .pageSheet
        if let sheet = vc.sheetPresentationController {
            sheet.detents = [
                .custom { context in
                    context.maximumDetentValue * 0.80
                }
            ]
            sheet.prefersGrabberVisible = true
            sheet.preferredCornerRadius = 25
        }
        present(vc, animated: true)
    }
}


extension PropertyDetailsVC : UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return property.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "PropertyImagesCVC", for: indexPath) as! PropertyImagesCVC
        let propertyImg = property[indexPath.row]
        cell.configure(_with: propertyImg)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSizeMake(collectionView.frame.width, collectionView.frame.height)
    }
}
