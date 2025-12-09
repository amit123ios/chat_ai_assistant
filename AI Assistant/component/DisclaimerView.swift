//
//  DisclaimerView.swift
//  AI Assistant
//
//  Created by Amit Kumar on 09/12/25.
//

import SwiftUI

struct DisclaimerView: View {
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: Constants.SystemIconConstants.infoCircleIcon)
                .font(.system(size: 14))
                .foregroundColor(.white.opacity(0.7))

            Text(Constants.StringConstants.allDataAreAIGeneratedAndMayNotBeAccurate)
                .font(.system(size: 13))
                .foregroundColor(.white.opacity(0.7))
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.horizontal)
        .padding(.bottom, 12)
    }
}


#Preview {
    DisclaimerView()
}
