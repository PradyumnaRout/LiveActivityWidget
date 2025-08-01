//
//  LiveActivityContent.swift
//  LiveActivityDemoExtension
//
//  Created by hb on 31/07/25.
//

import Foundation
import WidgetKit
import SwiftUI

// ref - https://www.youtube.com/watch?v=AtxuTtUa3NI&t=516s


struct LiveActivityContent: View {
    
    // Properties
    let progress: Double
    let position: Int
    let waitlistName: String
    
    var body: some View {
        VStack {
            HStack {
                Text(waitlistName)
                    .font(.system(size: 13))
                    .fontWeight(.medium)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                
                Spacer()
                
                AppLogo(size: 24)
                
            }
            
            HStack {
                VStack(alignment: .leading) {
                    QueuePosition(position: position)
                    
                    HorizontalProgressBar(progress: progress)
                }
                
                Spacer()
                QueueIllustration()
            }

        }
        .padding(16)
        .activityBackgroundTint(.cyan)
        .activitySystemActionForegroundColor(Color.black)
    }
}


struct QueueIllustration: View {
    
    
    var body: some View {
        Image(systemName: "figure.skiing.downhill.circle.fill")
            .resizable()
            .frame(width: 100, height: 100)
            .scaledToFit()
    }
}

// Horizontal Progress Bar
struct HorizontalProgressBar: View {
    
    var progress: Double
    
    var body: some View {
        GeometryReader { proxy in
            let frame = proxy.frame(in: .local)
            let boxWidth = frame.width * progress
            
            RoundedRectangle(cornerRadius: 20)
                .foregroundStyle(.black)
            
            RoundedRectangle(cornerRadius: 20)
                .frame(width: boxWidth)
                .foregroundStyle(.orange)
        }
    }
}

/// Queue Position
struct QueuePosition: View {
    
    let position: Int
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack(alignment: .firstTextBaseline) {
                Text("\(position)")
                    .font(.system(size: 36, weight: .semibold))
                    .lineSpacing(48)
                    .foregroundStyle(.primary)
                
                Text(" is your current")
                    .font(.system(size: 18, weight: .semibold))
                    .lineSpacing(26)
                    .foregroundStyle(.primary)
            }
            
            Text("Position in the queue")
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(.primary)
        }
    }
}


/// App Logo
struct AppLogo: View {
    
    var size: CGFloat
    
    var body: some View {
        Image(systemName: "figure.skiing.downhill.circle.fill")
            .resizable()
            .frame(width: size, height: size)
            .scaledToFit()
            .clipShape(.circle)
    }
}


struct MinimalProgressBar: View {
    
    let progress: Double
    let position: Int
    let size: CGFloat
    
    var body: some View {
        ProgressView(value: progress, total: 1) {
            Text("\(position)")
        }.frame(width: size, height: size)
            .progressViewStyle(.circular)
            .tint(.primary)
    }
}
