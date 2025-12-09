//
//  ProgressPillView.swift
//  AI Assistant
//
//  Created by Amit Kumar on 09/12/25.
//

import SwiftUI

struct ProgressPillView: View {
    var percent: Int = 50
    var title: String = Constants.StringConstants.helpAIToCompleteYourChoices
    
    var body: some View {
        HStack(spacing: 2) {
            
            // Left Badge
            Text("\(percent)%")
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.yellow)
                .padding(.vertical, 6)
                .padding(.horizontal, 12)
                .background(
                    Capsule()
                        .fill(Color.yellow.opacity(0.15))
                )
            
            // Title
            Text(title)
                .font(.system(size: 14))
                .foregroundColor(.colorPrimaryText)
                .lineLimit(1)
                .padding(.leading, 12)
            
            // Arrow
            Image(systemName: Constants.SystemIconConstants.rightArrowIcon)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.yellow)
                .padding(.leading, 5)

            Spacer()
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 8)
        .background(
            Capsule()
                .fill(
                    LinearGradient(
                        colors: [
                            .colorGrayShade,
                            .colorDarkGrayShade
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                // White glossy highlight on left
                .overlay(
                    LinearGradient(
                        colors: [
                            Color.colorPrimaryText.opacity(0.28),
                            Color.colorPrimaryText.opacity(0.01)
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                    .mask(
                        Capsule()
                    )
                )
        )
        // White-border stroke with gradient tint
        .overlay(
            Capsule()
                .strokeBorder(
                    LinearGradient(
                        colors: [
                            Color.colorPrimaryText.opacity(0.6),
                            Color.colorPrimaryText.opacity(0.12)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
        )
        .shadow(color: Color.black.opacity(0.25), radius: 8, x: 0, y: 2)
        .padding(.horizontal)
    }
}



#Preview {
    ProgressPillView()
}
