//
//  GpsRepository.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 23/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import RxSwift
import CoreLocation

struct GpsRepository {
    
    func saveLocationData(location:CLLocation) {
        let defaults = UserDefaults.standard
        defaults.set(location.coordinate.latitude, forKey: Constants.GPS.KEY_LATITUDE)
        defaults.set(location.coordinate.longitude, forKey: Constants.GPS.KEY_LONGITUDE)
    }
    
    func getLocationdata() -> CLLocationCoordinate2D? {
    
        var coordinate: CLLocationCoordinate2D?
        
        let defaults = UserDefaults.standard
        
        if let latitude = defaults.string(forKey: Constants.GPS.KEY_LATITUDE),
            let longitude = defaults.string(forKey: Constants.GPS.KEY_LONGITUDE) {
            
            if let _latitude = Double(latitude),
                let _longitude = Double(longitude) {
                
                coordinate = CLLocationCoordinate2D()
                
                coordinate?.latitude = _latitude
                coordinate?.longitude = _longitude
                
            }
            
        }
        
        return coordinate
    }
    
    func sendLocation(location:CLLocation) {
        ApiUtils.getProvider().request(.sendUserLocation(latitude: location.coordinate.latitude, longitude: location.coordinate.longitude), completion: {
            result in
            
            switch result {
            case .success:
                print("success")
            
            case let .failure(error):
                print(error)
            }
            
        })
    }
    
}
