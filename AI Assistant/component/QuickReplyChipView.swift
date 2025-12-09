//
//  QuickReplyChipView.swift
//  AI Assistant
//
//  Created by Amit Kumar on 09/12/25.
//

import SwiftUI

struct QuickReplyChipView: View {
    let text: String
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(text)
                .font(.system(size: 13, weight: .medium))
                .padding(.vertical, 8)
                .padding(.horizontal, 14)
                .background(.colorButtonBG)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(.colorPrimaryText, lineWidth: 1)
                )
                .cornerRadius(20)
                .foregroundColor(.white)
        }
    }
}

#Preview {
    QuickReplyChipView(text: "Hair Style", action: {
        
    })
}
