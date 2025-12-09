//
//  ChatScreenView.swift
//  AI Assistant
//
//  Created by Amit Kumar on 09/12/25.
//

import SwiftUI

struct ChatScreenView: View {
    @StateObject private var vm = ChatViewModel()
    @State private var navigateOnAssistant = false

    var body: some View {
        NavigationStack {
            ZStack {
                Color.colorBG.ignoresSafeArea()
                if vm.messages.isEmpty {
                    welcomeMessageView
                }
                VStack(spacing: 12) {
                    // Header
                    HeaderView(showAvatar: true) {
                        navigateOnAssistant.toggle()
                    }
                    .padding(.top, 8)
                    .padding(.horizontal)

                    ScrollViewReader { proxy in
                        ScrollView {
                            VStack(spacing: 4) {
                                // message list
                                ForEach(vm.messages) { msg in
                                    MessageBubble(message: msg)
                                    .id(msg.id)
                                }
                                
                                // typing indicator row
                                if vm.aiIsTyping {
                                    HStack {
                                        TypingIndicatorView()
                                        Spacer()
                                    }
                                    .padding(.leading, 14)
                                    .transition(.opacity)
                                }
                                                                
                                Spacer(minLength: 40)
                            }
                        }
                        .onChange(of: vm.messages.count) { _, _ in
                            // scroll to bottom when new message arrives
                            if let last = vm.messages.last {
                                withAnimation(.easeOut(duration: 0.25)) {
                                    proxy.scrollTo(last.id, anchor: .bottom)
                                }
                            }
                        }
                        
                        
                    }
                    // quick reply chips
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            ForEach(vm.quickReplies, id: \.self) { chip in
                                QuickReplyChipView(text: chip) {
                                    vm.tapQuickReply(chip)
                                }
                            }
                        }
                        .padding(.horizontal)
                        .padding(.top, 6)
                    }
                    
                    //progress pill view
                    ProgressPillView()
                    
                    // chat input
                    ChatInputBarView(vm: vm) {
                        navigateOnAssistant.toggle()
                    }
                    
                    //disclaimer view
                    DisclaimerView()
                }
            }
            .navigationTitle("")
            .navigationBarHidden(true)
            .navigationDestination(isPresented: $navigateOnAssistant) {
                AssistantView()
            }
        }
    }
}

extension ChatScreenView {
    //welcome message view
    private var welcomeMessageView: some View {
        VStack(spacing: 8) {
            Spacer()
            
            Text(Constants.StringConstants.helloUser)
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(.white)
            
            Text(Constants.StringConstants.needTipsOnMakeupStylistOrHairCare)
                .font(.system(size: 16))
                .foregroundColor(.white.opacity(0.9))
                .multilineTextAlignment(.center)

            Spacer()
            
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .multilineTextAlignment(.center)
        .padding(.horizontal)
        .padding(.bottom, 200)
        .background(Color.clear)
    }
}

#Preview {
    ChatScreenView()
}
