//
//  WaitTimeLiveActivityWidget.swift
//  LiveActivityDemoExtension
//
//  Created by hb on 31/07/25.
//

import Foundation
import SwiftUI
import ActivityKit
import WidgetKit

/// Widget to show in the lock screen and Dynamic Island

struct WaitTimeLiveActivityWidget: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: WaitListAttributes.self) { context in
            // Lock screen/banner UI goes here
            LiveActivityContent(
                progress: context.state.progress,
                position: context.state.position,
                waitlistName: context.attributes.WaitlistName
            )

        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded UI goes here.  Compose the expanded UI through
                // various regions, like leading/trailing/center/bottom
                DynamicIslandExpandedRegion(.leading) {
                    AppLogo(size: 48)
                }
                DynamicIslandExpandedRegion(.trailing) {
                    MinimalProgressBar(
                        progress: context.state.progress,
                        position: context.state.position,
                        size: 48
                    )
                }
                DynamicIslandExpandedRegion(.bottom) {
                    Text("Find details in app")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(.primary)
                }
                DynamicIslandExpandedRegion(.center) {
                    Text("Your position in queue")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(.primary)
                }
            } compactLeading: {
                AppLogo(size: 24)
            } compactTrailing: {
                MinimalProgressBar(
                    progress: context.state.progress,
                    position: context.state.position,
                    size: 24
                )
            } minimal: {
                MinimalProgressBar(
                    progress: context.state.progress,
                    position: context.state.position,
                    size: 24
                )
            }
            .keylineTint(Color.red)
        }
    }
}


#Preview("Activity Preview", as: .content, using: WaitListAttributes.init(WaitlistName: "Dinner Queue"), widget: {
    WaitTimeLiveActivityWidget()
}, contentStates: {
    WaitListAttributes.ContentState(position: 10, progress: 0.1)
    WaitListAttributes.ContentState(position: 5, progress: 0.5)
})

