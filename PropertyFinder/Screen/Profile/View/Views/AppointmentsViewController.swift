//
//  AppointmentsViewController.swift
//  PropertyFinder
//
//  Created by ToqSoft on 14/12/26.
//

import UIKit

class AppointmentsViewController: UIViewController {
    
    @IBOutlet weak var backButton: UIButton!
    @IBOutlet weak var appointmentTitleLabel: UILabel!
    @IBOutlet weak var myAppointmentTableView: UITableView!

    var appointmentsData : [AppointmentsModel] = [
        AppointmentsModel(image: "im_AppointmentApartment", status: "CONFIRMED", statusIcon: "checkmark.circle", type: "APARTMENT · BUY", referenceID: "REF #APT-7024", title: "Luxury 3 Bedroom Panoramic Apartment", locationIcon: "ic_mapIcon", locationName: "Damascus, Downtown Central District (Abu Roumaneh)", price: "$ 1,200,000,000", scheduledIcon: "calendar", scheduledTitle: "SCHEDULED DATE & TIME", dateAndTime: "Saturday, Oct 26, 2024 at 11:00 AM", message: "Your viewing has been confirmed. Broker Omar Al-Chami will meet you at the property lobby."),
        AppointmentsModel(image: "im_AppointmentVilla", status: "REQUESTED", statusIcon: "clock", type: "STANDALONE VILLA · BUY", referenceID: "REF #APT-6981", title: "Modern Diplomatic Villa with Landscaped Garden", locationIcon: "ic_mapIcon", locationName: "Damascus, Rawda Diplomatic Enclave", price: "$ 3,400,000,000", scheduledIcon: "clock", scheduledTitle: "REQUESTED DATE", dateAndTime: "Tuesday, Oct 29, 2024 · 03:30 PM", message: "Your viewing has been confirmed. Broker Omar Al-Chami will meet you at the property lobby."),
        
        AppointmentsModel(image: "im_AppointmentOffice", status: "CANCELLED", statusIcon: "xmark.circle", type: "COMMERCIAL OFFICE · RENT", referenceID: "REF #APT-6940", title: "Fitted Commercial Office in Mezzeh High Street", locationIcon: "ic_mapIcon", locationName: "Damascus, Mezzeh Commercial Hub", price: "$ 850,000 / yr", scheduledIcon: "info.circle", scheduledTitle: "VIEWING STATUS", dateAndTime: "Thursday, Oct 24, 2024 · 10:00 AM", message: "Your viewing has been confirmed. Broker Omar Al-Chami will meet you at the property lobby."),
        
        AppointmentsModel(image: "im_AppoitmentFamilyResidence", status: "COMPLETED", statusIcon: "checkmark", type: "RESIDENTIAL · BUY", referenceID: "REF #APT-6810", title: "Spacious Traditional Family Residence with Courtyard", locationIcon: "ic_mapIcon", locationName: "Damascus, Old City Historic Quarter (Bab Touma)", price: "$ 1,600,000,000", scheduledIcon: "checkmark.circle", scheduledTitle: "TOUR CONCLUDED", dateAndTime: "Completed on Oct 18, 2024 · 02:00 PM", message: "Your viewing has been confirmed. Broker Omar Al-Chami will meet you at the property lobby.")
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        registerAppointmentTableviewCell()
        
    }
    
    func registerAppointmentTableviewCell() {
        myAppointmentTableView.register(UINib(nibName: "MyAppointmentTableViewCell", bundle: nil), forCellReuseIdentifier: "MyAppointmentTableViewCell")
        myAppointmentTableView.delegate = self
        myAppointmentTableView.dataSource = self
    }
    
    @IBAction func backButtonTapped(_ sender: UIButton) {
        dismiss(animated: true)
    }
}

extension AppointmentsViewController : UITableViewDelegate, UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return appointmentsData.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cellData = tableView.dequeueReusableCell(withIdentifier: "MyAppointmentTableViewCell") as! MyAppointmentTableViewCell
        let appointments = appointmentsData[indexPath.row]
        cellData.configureAppointmentCell(with: appointments)
        return cellData
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 630
    }
}
