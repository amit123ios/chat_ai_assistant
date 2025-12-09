//
//  TypingIndicatorView.swift
//  AI Assistant
//
//  Created by Amit Kumar on 09/12/25.
//

import SwiftUI

struct TypingIndicatorView: View {
    @State private var animate = false
    
    var body: some View {
        HStack(spacing: 6) {
            Circle().frame(width: 6, height: 6).opacity(animate ? 1 : 0.3)
            Circle().frame(width: 6, height: 6).opacity(animate ? 0.6 : 0.3)
            Circle().frame(width: 6, height: 6).opacity(animate ? 0.3 : 0.3)
        }
        .foregroundColor(.colorSecondary)
        .onAppear {
            withAnimation(.easeInOut(duration: 0.75).repeatForever(autoreverses: true)) {
                animate = true
            }
        }
        .padding(10)
        .background(.colorButtonBG)
        .cornerRadius(12)
    }
}

#Preview {
    TypingIndicatorView()
}
