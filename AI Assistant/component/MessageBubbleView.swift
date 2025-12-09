//
//  MessageBubbleView.swift
//  AI Assistant
//
//  Created by Amit Kumar on 09/12/25.
//

import SwiftUI

struct MessageBubble: View {
    let message: ChatMessage
    
    var body: some View {
        HStack(alignment: .bottom, spacing: 12) {
            if message.sender == .me {
                Spacer(minLength: 0)
            }
            
            VStack(alignment: message.sender == .me ? .trailing : .leading, spacing: 6) {
                // bubble
                Text(message.text)
                    .font(.system(size: 15, weight: .regular, design: .rounded))
                    .foregroundColor(.colorPrimaryText)
                    .padding(12)
                    .background(bubbleBackground)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(message.sender == .me ? .colorPrimaryText.opacity(0.08) : .colorButtonBorder, lineWidth: 1)
                    )
                    .cornerRadius(10)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: 280, alignment: message.sender == .me ? .trailing : .leading)
                
                HStack(spacing: 6) {
                    if message.isSending {
                        ProgressView()
                            .scaleEffect(0.6)
                            .tint(.colorSecondary)
                    }
                }
                .frame(maxWidth: 280, alignment: message.sender == .me ? .trailing : .leading)
            }
            
            if message.sender == .ai {
                Spacer(minLength: 0)
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 6)
        .transition(.move(edge: message.sender == .ai ? .leading : .trailing).combined(with: .opacity))
    }
    
    private var bubbleBackground: some View {
        Group {
            if message.sender == .me {
                Color.white.opacity(0.1)
            } else {
                Color(.clear)
                    .background(Color.black.opacity(0.0)) 
            }
        }
    }
}

#Preview {
    MessageBubble(message: ChatMessage(
                    text: "Hello sdfslfskfsf",
                    sender: .me,
                    date: Date()
                ),
            )
            .padding()
}
