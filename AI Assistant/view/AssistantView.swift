//
//  AssistantView.swift
//  AI Assistant
//
//  Created by Amit Kumar on 09/12/25.
//

import SwiftUI

struct AssistantView: View {

    var body: some View {
        ZStack {
            Color.colorBG.ignoresSafeArea()

            //assistant image
            assistantImage
            
            //main containt
            VStack(spacing: 0) {

                // header view
                HeaderView()
                    .padding(.top, 8)
                    .padding(.horizontal)
                
                //expand button
                expandButton
               
                Spacer()
                // mic Button
                
                micButton
                    .padding(.bottom, 30)
                
                // disclaimer
                DisclaimerView()
            }
        }
        .navigationBarHidden(true)
    }
}

extension AssistantView {

    // MARK: - Assistant Image
    private var assistantImage: some View {
        Image(Constants.CustomImageConstants.assistant)
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(maxWidth: .infinity)
            .overlay(
                LinearGradient(
                    colors: [
                        .black.opacity(0.7),
                        .black.opacity(0)
                    ],
                    startPoint: .top,
                    endPoint: .center
                )
            , alignment: .top)
            .overlay(
                LinearGradient(
                    colors: [
                        .black.opacity(0),
                        .black.opacity(0.7)
                    ],
                    startPoint: .center,
                    endPoint: .bottom
                )
            , alignment: .bottom)
    }

    //expand icon
    private var expandButton: some View {
        HStack {
            Spacer()
            Button {} label: {
                Image(systemName: Constants.SystemIconConstants.expandArrowIcon)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.white)
            }
            .rotationEffect(.degrees(90))
        }
        .padding(.horizontal, 24)
        .padding(.top, 32)
    }

    //mic Button
    private var micButton: some View {
        Button(action: {}) {
            ZStack {
                Circle()
                    .fill(Color.black)
                    .frame(width: 72, height: 72)
                    .overlay(
                        Circle()
                            .stroke(Color.white.opacity(0.3), lineWidth: 1.5)
                    )
                    .shadow(color: Color.blue.opacity(0.7),
                            radius: 2, x: 0, y: 7)

                Image(systemName: Constants.SystemIconConstants.microphoneFill)
                    .font(.system(size: 28))
                    .foregroundColor(.white)
            }
        }
    }
}


#Preview {
    AssistantView()
}
