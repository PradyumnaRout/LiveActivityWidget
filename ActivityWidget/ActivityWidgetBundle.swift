//
//  ActivityWidgetBundle.swift
//  ActivityWidget
//
//  Created by hb on 01/08/25.
//

import WidgetKit
import SwiftUI

@main
struct ActivityWidgetBundle: WidgetBundle {
    var body: some Widget {
        // for Widget in screen
//        ActivityWidget()
        
        // For adding in control pannel
//        ActivityWidgetControl()
        
        // For Live activity
//        ActivityWidgetLiveActivity()
        WaitTimeLiveActivityWidget()
    }
}
