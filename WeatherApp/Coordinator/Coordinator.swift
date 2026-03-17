//
//  AppCoordinator.swift
//  WeatherApp
//
//  Created by Emircan Özer on 17.03.2026.
//

import Foundation
import UIKit

protocol Coordinator {
    
    var navigationController: UINavigationController { get set }
    
    func start()
 
    
}
