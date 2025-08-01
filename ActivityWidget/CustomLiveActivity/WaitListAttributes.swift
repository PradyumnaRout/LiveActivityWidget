//
//  WaitListAttributes.swift
//  LiveActivityDemoExtension
//
//  Created by hb on 31/07/25.
//

import Foundation
import ActivityKit


struct WaitListAttributes: ActivityAttributes {
    
    // Dynamic Data
    // Accessable by State
    public struct ContentState: Codable, Hashable {
        var position: Int
        var progress: Double
    }
    
    // Contant Data
    // Accessable by Attribute
    var WaitlistName: String
}
