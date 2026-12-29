//
//  ChatViewController.swift
//  PropertyFinder
//
//  Created by ToqSoft on 14/12/26.
//

import UIKit

class ChatViewController: UIViewController {

    @IBOutlet weak var backButton: UIButton!
    @IBOutlet weak var chatStatusCollectionView: UICollectionView!
    @IBOutlet weak var chatConversationsTableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        registerChatStatusCollectionViewCell()
        registerChatConversationTableViewCell()
        
    }
    
    func registerChatStatusCollectionViewCell(){
        
        chatStatusCollectionView.register(UINib(nibName: "ChatStatusCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "ChatStatusCollectionViewCell")
        chatStatusCollectionView.delegate = self
        chatStatusCollectionView.dataSource = self
        
        if let layout = chatStatusCollectionView.collectionViewLayout as? UICollectionViewFlowLayout{
            
            layout.estimatedItemSize = .zero
        }
    }
    
    func registerChatConversationTableViewCell(){
        chatConversationsTableView.register(UINib(nibName: "ChatConversationsTableViewCell", bundle: nil), forCellReuseIdentifier: "ChatConversationsTableViewCell")
        chatConversationsTableView.delegate = self
        chatConversationsTableView.dataSource = self
    }
    
    @IBAction func backButtonTapped(_ sender: UIButton) {
        
        dismiss(animated: true)
    }
    

}

extension ChatViewController : UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 2
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cellData = collectionView.dequeueReusableCell(withReuseIdentifier: "ChatStatusCollectionViewCell", for: indexPath) as! ChatStatusCollectionViewCell
        return cellData
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
       
        return CGSize(width: collectionView.frame.width / 3, height: collectionView.frame.height)
    }
}

extension ChatViewController : UITableViewDelegate, UITableViewDataSource{
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 5
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cellData = tableView.dequeueReusableCell(withIdentifier: "ChatConversationsTableViewCell") as! ChatConversationsTableViewCell
        return cellData
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 175
    }
}
