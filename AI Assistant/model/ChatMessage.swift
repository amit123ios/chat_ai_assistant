//
//  ChatMessage.swift
//  AI Assistant
//
//  Created by Amit Kumar on 09/12/25.
//

import Foundation

enum Sender {
    case me
    case ai
}

struct ChatMessage: Identifiable, Equatable {
    let id = UUID()
    let text: String
    let sender: Sender
    let date: Date
    var isSending: Bool = false
}
