//
//  AppDelegate.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 6/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import UIKit
import SwiftBackgroundLocation
import SharkORM
import IQKeyboardManagerSwift

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate,SRKDelegate {

    var window: UIWindow?
    var locationManager = TrackingHeadingLocationManager()
    var backgroundLocationManager = BackgroundLocationManager(regionConfig: RegionConfig(regionRadius: 100.0))

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplicationLaunchOptionsKey: Any]?) -> Bool {
        // Override point for customization after application launch.
        
        SharkORM.setDelegate(self)
        SharkORM.openDatabaseNamed("cambaceodb")
        

        
        let sessionRepository = SessionRepository()
        if sessionRepository.getSession() != nil {
            
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            let navigationController = storyboard.instantiateViewController(withIdentifier: "InitialNavigationController") as! UINavigationController
            
            let tabbarConroller = storyboard.instantiateViewController(withIdentifier: "maintabbar")
            
            /*let mainViewController = storyboard.instantiateViewController(withIdentifier: "RequestViewController")*/
            
            //tabbarConroller.addChildViewController(mainViewController)
            navigationController.setViewControllers([tabbarConroller], animated: true)
            
            self.window?.rootViewController = navigationController
            self.window?.makeKeyAndVisible()
            
        }
        
        /*if launchOptions?[UIApplicationLaunchOptionsKey.location] != nil {
            BackgroundDebug().write(string: "UIApplicationLaunchOptionsLocationKey")
            
            backgroundLocationManager.startBackground() { result in
                if case let .Success(location) = result {
                    LocationLogger().writeLocationToFile(location: location)
                }
            }
        }*/
        
        return true
    }

    func applicationWillResignActive(_ application: UIApplication) {
        // Sent when the application is about to move from active to inactive state. This can occur for certain types of temporary interruptions (such as an incoming phone call or SMS message) or when the user quits the application and it begins the transition to the background state.
        // Use this method to pause ongoing tasks, disable timers, and invalidate graphics rendering callbacks. Games should use this method to pause the game.
    }

    func applicationDidEnterBackground(_ application: UIApplication) {
        // Use this method to release shared resources, save user data, invalidate timers, and store enough application state information to restore your application to its current state in case it is terminated later.
        // If your application supports background execution, this method is called instead of applicationWillTerminate: when the user quits.
    }

    func applicationWillEnterForeground(_ application: UIApplication) {
        // Called as part of the transition from the background to the active state; here you can undo many of the changes made on entering the background.
    }

    func applicationDidBecomeActive(_ application: UIApplication) {
        // Restart any tasks that were paused (or not yet started) while the application was inactive. If the application was previously in the background, optionally refresh the user interface.
    }

    func applicationWillTerminate(_ application: UIApplication) {
        // Called when the application is about to terminate. Save data if appropriate. See also applicationDidEnterBackground:.
    }


}

