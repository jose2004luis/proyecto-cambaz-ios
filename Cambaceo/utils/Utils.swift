//
//  Utils.swift
//  Quikmart
//
//  Created by Kenny Huaman on 1/12/17.
//  Copyright © 2017 quiklab. All rights reserved.
//

import Foundation
import UIKit
//import Kingfisher

struct Utils {
    
    /*static func getFilename(_ filename: String) -> String {
        //print("FILENAME:", filename)
        let name = filename.split(separator: ".").map(String.init).first!
        //print("FILENAME-SPLIT:", name)
        return name
    }
    
    static func getImageContainer(repo:String, imageName:String) -> Resource? {
        //print("REPO", repo)
        //print("IMAGE_NAME", imageName)
        return Azure.getInstance().getBlobContainer(container: repo, filename: imageName)
    }*/
    
    static func validateEmailFormat(email:String) -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailTest = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        
        return emailTest.evaluate(with: email)
    }
    
    static func hexStringToUIColor (hex:String) -> UIColor {
        var cString:String = hex.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
        
        if (cString.hasPrefix("#")) {
            cString.remove(at: cString.startIndex)
        }
        
        if ((cString.count) != 6) {
            return UIColor.gray
        }
        
        var rgbValue:UInt32 = 0
        Scanner(string: cString).scanHexInt32(&rgbValue)
        
        return UIColor(
            red: CGFloat((rgbValue & 0xFF0000) >> 16) / 255.0,
            green: CGFloat((rgbValue & 0x00FF00) >> 8) / 255.0,
            blue: CGFloat(rgbValue & 0x0000FF) / 255.0,
            alpha: CGFloat(1.0)
        )
    }
    
}
