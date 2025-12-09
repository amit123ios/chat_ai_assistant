//
//  ChatViewModel.swift
//  AI Assistant
//
//  Created by Amit Kumar on 09/12/25.
//

import Foundation
import SwiftUI

final class ChatViewModel: ObservableObject {
    @Published var messages: [ChatMessage] = []
    @Published var composingText: String = ""
    @Published var aiIsTyping: Bool = false
    @Published var quickReplies: [String] = [
        "Makeup Tips","Stylist Help","Hair Care", "Outfit Ideas", "Nail Art Ideas"
    ]
        
    /// Called when user taps send
    func sendMessage() {
        let text = composingText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return }
        
        // add outgoing (optimistic)
        let outgoing = ChatMessage(
            text: text,
            sender: .me,
            date: Date(),
            isSending: true
        )
        composingText = ""
        messages.append(outgoing)
        
        // fake network delay then mark sent
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            if let idx = self.messages.firstIndex(where: { $0.id == outgoing.id }) {
                self.messages[idx].isSending = false
            }
        }
        
        // simulate AI response with typing + response
        simulateAIResponse(for: text)
    }
    
    func tapQuickReply(_ text: String) {
        composingText = text
        // optionally auto-send:
         sendMessage()
    }
    
    private func simulateAIResponse(for userText: String) {
        aiIsTyping = true
        
        // pretend AI thinks for 1.2s - 2.0s depending on length
        let typingDelay = max(1.0, Double(userText.count) * 0.02)
        DispatchQueue.main.asyncAfter(deadline: .now() + typingDelay) { [weak self] in
            guard let self = self else { return }
            // create a response
            let response = createMockReply(for: userText)
            
            // push a message with small reveal animation (typing -> message)
            withAnimation(.easeInOut(duration: 0.28)) {
                self.messages.append(ChatMessage(text: response, sender: .ai, date: Date()))
            }
            self.aiIsTyping = false
        }
    }
    
    private func createMockReply(for text: String) -> String {
        // very simple placeholder logic - replace with real API call
        if text.lowercased().contains("makeup") {
            return """
            Start with a glowing base:
            • Hydrate → moisturiser + illuminating primer
            • Apply light foundation only where needed
            • Cream blush on high cheekbones
            • Lift eyes using soft brown liner
            • Finish with glossy nude lips
            This keeps your look fresh & natural.
            """
        } else if text.lowercased().contains("stylish") {
            return """
                Tell me the occasion & your body type.
                In general:
                • Rectangle → structured blazer + flared trousers
                • Pear → A-line skirts + fitted tops
                • Petite → high waist + monochrome
                Balance lines and highlight your silhouette.
                """
        } else if text.lowercased().contains("hair") {
            return """
                Wash only 2-3 times a week.
                Use sulphate-free shampoo + weekly hair mask.
                Apply serum on damp hair.
                Avoid heat > 180°C.
                Microfiber towel helps reduce frizz.
                """
        } else if text.lowercased().contains("outfit") {
            return """
                Glitter lids + graphic eyeliner + dewy base.
                Warm gold shimmer works for Indian skin tones.
                Pair with bold earrings & sleek ponytail.
                """
        } else if text.lowercased().contains("nail") {
            return """
                Trendy now:
                • Chrome finish
                • Milk bath flowers
                • Nude shimmer
                • Micro French tips
                """
        } else {
            return "Great question — here are some quick suggestions tailored for you. If you want, I can also book a stylist or show product picks."
        }
    }
}
