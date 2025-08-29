//
//  AFButton.swift
//  apple-frameworks
//
//  Created by Chen on 2025/8/28.
//

import SwiftUI

struct AFButton: View {
    var title : String
    var body: some View {
        Text(title)
            .font(.title2)
            .padding()
            .frame(maxWidth:.infinity)
            .fontWeight(.semibold)
            .foregroundStyle(.white)
            .background(.blue)
            .clipShape(.buttonBorder)
    }
}

#Preview {
    AFButton(title: "Sample Button")
}
