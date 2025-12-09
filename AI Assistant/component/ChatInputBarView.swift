//
//  ChatInputBarView.swift
//  AI Assistant
//
//  Created by Amit Kumar on 09/12/25.
//

import SwiftUI

struct ChatInputBarView: View {
    @ObservedObject var vm: ChatViewModel
    let onTapMic: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            
            HStack {
                TextField(
                    "",
                    text: $vm.composingText,
                    prompt: Text(Constants.StringConstants.chatWithAI)
                        .foregroundStyle(.gray.opacity(0.6))
                )
                .lineLimit(1...4)
                .foregroundColor(.white)
                .font(.system(size: 15))
                
                Button(action: {
                    onTapMic()
                }) {
                    Image(systemName: Constants.SystemIconConstants.microphoneFill)
                        .foregroundColor(Color.white)
                }
                .buttonStyle(PlainButtonStyle())
                
                Button(action: vm.sendMessage) {
                    Image(systemName: Constants.SystemIconConstants.sendFill)
                        .rotationEffect(.degrees(45))
                        .foregroundColor(Color.white)
                }
                .padding(.leading, 8)
            }
            .padding(15)
            .background(.colorChatInputBG)
            .overlay(RoundedRectangle(cornerRadius: 10)
                .stroke(Color.white, lineWidth: 1))
            .cornerRadius(10)
        }
        .padding(.horizontal)
        .padding(.vertical, 8)
    }
}


#Preview {
    ChatInputBarView(vm: ChatViewModel(), onTapMic: {})
}
