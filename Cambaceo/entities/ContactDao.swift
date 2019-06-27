//
//  ContactDao.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 27/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import SharkORM

class ContactDao : SRKObject {
    
    @objc dynamic var phone = ""
    @objc dynamic var email = ""
    @objc dynamic var latitude = 0.0
    @objc dynamic var longitude = 0.0
    @objc dynamic var sent = Contact.NEW
    
    func toContact() -> Contact {
        
        var contact = Contact()
        contact.phone = self.phone
        contact.email = self.email
        contact.latitude = self.latitude
        contact.longitude = self.longitude
        contact.sent = self.sent
        
        return contact
    }
    
}
