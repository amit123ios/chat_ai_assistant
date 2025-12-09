//
//  AvatarView.swift
//  AI Assistant
//
//  Created by Amit Kumar on 09/12/25.
//

import SwiftUI

struct AvatarView: View {
    var imageName: String? = nil
    var size: CGFloat = 40
    var showGlow: Bool = false
    
    var body: some View {
        ZStack {
            if showGlow {
                Circle()
                    .fill(.white.opacity(0.16))
                    .frame(width: size, height: size)
            }
            
            if let name = imageName, !name.isEmpty, UIImage(named: name) != nil {
                Circle()
                    .fill(Color.black)
                    .frame(width: size+5, height: size+5)
                    .overlay(
                        Circle()
                            .stroke(Color.white.opacity(0.3), lineWidth: 1.5)
                    )
                    .shadow(color: Color.blue.opacity(0.8),
                            radius: 8, x: 0, y: 0)
                Image(name)
                    .resizable()
                    .scaledToFit()
                    .frame(width: size, height: size)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color.white.opacity(0.1), lineWidth: 1))
                
            } else {
                // placeholder avatar
                ZStack {
                    Circle()
                        .fill(Color.gray.opacity(0.2))
                        .frame(width: size, height: size)
                    Image(systemName: Constants.SystemIconConstants.personIcon)
                        .resizable()
                        .scaledToFit()
                        .frame(width: size * 0.55, height: size * 0.55)
                        .foregroundColor(.white)
                }
            }
        }
    }
}

#Preview {
    AvatarView()
}
