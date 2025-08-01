//
//  LiveActivityManager.swift
//  LiveActivityWidget
//
//  Created by hb on 01/08/25.
//

import Foundation
import ActivityKit


class LiveActivityManager {
    
    // Properties
    static let shared = LiveActivityManager()
    private var activities: [String: Activity<WaitListAttributes>?] = [:]
    
    private init() {}
    
    // Start Live Activity
    func startActivity(id: String, waitlistName: String, position: Int, progress: Double){
        // Activity Request API to start the activity.
        
        // Check if activity is enable or supported by our device.
        if ActivityAuthorizationInfo().areActivitiesEnabled {
            // Define the state and attributes
            let attributes = WaitListAttributes(WaitlistName: "Dinner Queue")
            let initialState = WaitListAttributes.ContentState(position: position, progress: progress)
            
            // Start Live Activity
            do {
                let activity = try Activity<WaitListAttributes>.request(attributes: attributes, content: .init(state: initialState, staleDate: nil), pushType: nil)
                
                activities[id] = activity
                print("Live activity started: \(activity.id)")
            } catch {
                print("Failed to start live acitvity: \(error)")
            }
            
        }
    }
    
    // Update Live Activity
    func updateActivity(id: String, waitlistName: String, position: Int, progress: Double){
        guard let activity = activities[id] else {
            print("No live activity found for id: \(id)")
            return
        }
        
        let updatedContent = WaitListAttributes.ContentState(position: position, progress: progress)
        
        Task {
            await activity?.update(ActivityContent(state: updatedContent, staleDate: nil))
            print("Live activity updated")
        }
    }
    
    // End Live Activity
    func endActivity(id: String, position: Int, progress: Double) {
        guard let activity = activities[id] else {
            print("No live activity found for id: \(id)")
            return
        }
        
        let endContent = WaitListAttributes.ContentState(position: position, progress: progress)
        
        Task {
            await activity?.end(ActivityContent(state: endContent, staleDate: nil), dismissalPolicy: .immediate)
            print("Live activity removed for id: \(id)")
            activities.removeValue(forKey: id) // remove from dictionary
        }
    }
    
}


// Generic Activity Manager

class LiveActivityManagerGeneric<TAttributes: ActivityAttributes> {
    
    // Store activities keyed by your own string id
    var activities: [String: Activity<TAttributes>] = [:]
    
    
    // Start Live Activity
    func startActivity(
        id: String,
        attributes: TAttributes,
        initialContentState: TAttributes.ContentState,
        staleDate: Date? = nil
    ) {
        guard ActivityAuthorizationInfo().areActivitiesEnabled else { return }
        
        do {
            let activity = try Activity<TAttributes>.request(
                attributes: attributes,
                content: ActivityContent(state: initialContentState, staleDate: staleDate),
                pushType: nil
            )
            
            activities[id] = activity
            print("Live activity started: \(activity.id)")
        } catch {
            print("Failed to start live activity: \(error)")
        }
    }
    
    // Update Live Activity
    func updateActivity(
        id: String,
        updatedState: TAttributes.ContentState,
        staleDate: Date? = nil
    ) {
        guard let activity = activities[id] else {
            print("No live activity found for id: \(id)")
            return
        }
        
        Task {
            await activity.update(ActivityContent(state: updatedState, staleDate: staleDate))
            print("Live activity updated")
        }
    }
    
    // End Live Activity
    func endActivity(
        id: String,
        finalState: TAttributes.ContentState,
        staleDate: Date? = nil,
        dismissalPolicy: ActivityUIDismissalPolicy = .immediate
    ) {
        guard let activity = activities[id] else {
            print("No live activity found for id: \(id)")
            return
        }
        
        Task {
            await activity.end(ActivityContent(state: finalState, staleDate: staleDate), dismissalPolicy: dismissalPolicy)
            print("Live activity removed for id: \(id)")
            activities.removeValue(forKey: id)
        }
    }
    
    // Optional: Access all live activities for this attribute type
    func allActivities() -> [Activity<TAttributes>] {
        return Array(activities.values)
    }
    
    // Optional: Remove all activities
    func removeAllActivities() {
        for (id, activity) in activities {
            Task {
                await activity.end(dismissalPolicy: .immediate)
            }
            activities.removeValue(forKey: id)
        }
    }
}
