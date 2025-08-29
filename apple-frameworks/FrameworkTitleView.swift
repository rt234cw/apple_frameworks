//
//  FrameworkTitleView.swift
//  apple-frameworks
//
//  Created by Chen on 2025/8/29.
//

import SwiftUI

struct FrameworkTitleView: View {
    
    let framework: Framework
    
    var body: some View {
        VStack {
            Image(framework.imageName)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 70, height: 70)
            Text(framework.name)
                .foregroundStyle(Color(.label))
                .font(.title2)
                .fontWeight(.semibold)
                .scaledToFit()
                .minimumScaleFactor(0.7)
        }
        
    }
}


#Preview {
    FrameworkTitleView(framework: MockData.frameworks.first!)
}
