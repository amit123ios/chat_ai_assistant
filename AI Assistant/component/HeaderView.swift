//
//  HeaderView.swift
//  AI Assistant
//
//  Created by Amit Kumar on 09/12/25.
//

import SwiftUI

struct HeaderView: View {
    @Environment(\.dismiss) var dismiss
    var showAvatar: Bool = false
    var onTapAvatar: (() -> Void)?
    
    var body: some View {
        HStack(spacing: 12) {
            VStack {
                Button(action: {
                    dismiss()
                }) {
                    Image(systemName: Constants.SystemIconConstants.leftArrowIconFill)
                        .font(.system(size: 24, weight: .medium))
                        .foregroundColor(.white.opacity(0.4))
                }
                Text("")
            }
            
            VStack(alignment: .leading, spacing: 2) {
                HStack(spacing: 0) {
                    Text(Constants.StringConstants.aiAssistant)
                        .foregroundColor(.white)
                        .font(.system(size: 18, weight: .semibold))
                    Button(action: {}) {
                        Image(systemName: Constants.SystemIconConstants.pencilIcon)
                            .font(.system(size: 17, weight: .medium))
                            .foregroundColor(.white)
                            .padding(8)
                    }
                }
                Text(Constants.StringConstants.chatForStylingTips)
                    .foregroundColor(.colorSecondary)
                    .font(.system(size: 12))
            }
            
            if showAvatar {
                AvatarView(
                    imageName: Constants.CustomImageConstants.assistant,
                    size: 44,
                    showGlow: true
                )
                    .onTapGesture {
                        if let onTapAvatar = onTapAvatar {
                            onTapAvatar()
                        }
                    }
            }
            
            Spacer()
            Button(action: {}) {
                Image(systemName: Constants.SystemIconConstants.speakerFill)
                    .font(.system(size: 17, weight: .medium))
                    .foregroundColor(.white)
                    .padding(8)
            }
            Button(action: {}) {
                Image(systemName: Constants.SystemIconConstants.ellipsisIcon)
                    .rotationEffect(.degrees(90))
                    .font(.system(size: 17, weight: .medium))
                    .foregroundColor(.white)
                    .padding(8)
            }
            
        }
    }
}

#Preview {
    HeaderView(onTapAvatar: {})
}
