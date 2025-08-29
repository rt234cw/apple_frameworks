//
//  FrameworkDetailView.swift
//  apple-frameworks
//
//  Created by Chen on 2025/8/28.
//

import SwiftUI

struct FrameworkDetailView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.openURL) var openURL
    
     var framework : Framework
    @State private var isShowingWeb = false
    
    
    var body: some View {
        NavigationStack {
            VStack{
                Spacer()
                FrameworkTitleView(framework: framework)
                Text(framework.description)
                    .font(.body)
                    .padding()
                    
                Spacer()
                Link(destination: URL(string: framework.urlString)!) {
                    Label("Learn More", systemImage: "book.fill")
                       
                } .buttonStyle(.bordered)
                    .controlSize(.extraLarge)
                    .buttonBorderShape(.roundedRectangle(radius: 20))
                    .foregroundStyle(.white)
                    .tint(.orange)
//

            }
          
            
            .padding()
            .withCloseButton()
            
            
        }
        
    }
}

#Preview {
    FrameworkDetailView(
        framework: MockData.frameworks.first!,
        
    )
}
