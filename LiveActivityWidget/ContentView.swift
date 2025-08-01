//
//  ContentView.swift
//  LiveActivityWidget
//
//  Created by hb on 01/08/25.
//

import SwiftUI

struct ContentView: View {
    
    @State private var waitlistName: String = ""
    @State private var position: Int = 0
    @State private var progress: Double = 0.0
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Live Activity Demo")
                .font(.title)
                .padding(.top, 40)
            
            TextField("Enter Waitlist Name", text: $waitlistName)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal, 20)
            
            TextField("Enter Position", value: $position, formatter: NumberFormatter())
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal, 20)
                .keyboardType(.numberPad)
            
            TextField("Enter Progress", value: $progress, formatter: NumberFormatter())
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal, 20)
                .keyboardType(.decimalPad)
            
            // Start Activity Button
            Button {
//                LiveActivityManager.shared.startActivity(id: "act 1", waitlistName: waitlistName, position: position, progress: progress)
                
                LiveActivityManager.shared.startActivity(id: "act 1", waitlistName: "Dinner", position: 7, progress: 0.2)
                
                LiveActivityManager.shared.startActivity(id: "act 2", waitlistName: "Lunch", position: 8, progress: 0.4)
            } label: {
                Text("Start Activity")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(.blue)
                    .cornerRadius(10)
            }
            
            // Update Activity Button
            Button {
//                LiveActivityManager.shared.updateActivity(id: "act 1", waitlistName: waitlistName, position: position, progress: progress)
                
                LiveActivityManager.shared.updateActivity(id: "act 1", waitlistName: "Dinner", position: 3, progress: 0.8)
                
                LiveActivityManager.shared.updateActivity(id: "act 2", waitlistName: "Lunch", position: 2, progress: 0.7)
            } label: {
                Text("Update Activity")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(.orange)
                    .cornerRadius(10)
            }
            
            // End Activity Button
            Button {
//                LiveActivityManager.shared.endActivity(id: "act 1", position: position, progress: progress)
                
                LiveActivityManager.shared.endActivity(id: "act 1", position: 1, progress: 1)
                
                LiveActivityManager.shared.endActivity(id: "act 2", position: 1, progress: 1)
            } label: {
                Text("End Activity")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(.red)
                    .cornerRadius(10)
            }
            
            Spacer()

        }
        .padding()
    }
}

#Preview {
    ContentView()
}
