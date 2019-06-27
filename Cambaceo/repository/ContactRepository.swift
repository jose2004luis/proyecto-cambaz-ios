//
//  ContactRepository.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 12/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import RxSwift

struct ContactRepository {
    
    func create(contact:Contact) {
        
        let contactDao = ContactDao()
        contactDao.phone = contact.phone!
        contactDao.email = contact.email!
        
        if let latitude = contact.latitude, let longitude = contact.longitude {
            contactDao.latitude = latitude
            contactDao.longitude = longitude
        }
        
        contactDao.sent = Contact.NOT_SENT
        print("modelo en base de datos: \(contactDao.commit())")
        
    }
    
    func update(contactDao:ContactDao) -> Bool{
        return contactDao.commit()
    }
    
    func delete(contactDao:ContactDao) -> Bool {
        return contactDao.remove()
    }
    
    func getNotSentContactList() -> [ContactDao] {
        
        var contacts = [ContactDao]()
        
        for result in ContactDao.query().where(withFormat: "sent == %@", withParameters: [Contact.NOT_SENT]).fetch() {
            let contactDao = result as! ContactDao
            contacts.append(contactDao)
        }
        
        return contacts
    }
    
}
