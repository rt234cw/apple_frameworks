    //
    //  FrameworkGridView.swift
    //  apple-frameworks
    //
    //  Created by Chen on 2025/8/27.
    //

import SwiftUI

struct FrameworkGridView: View {
    
    @StateObject var viewModel = FrameworkDetailViewModel()
    
    
    
    var body : some View {
        NavigationView {
            
            LazyVGrid(columns:viewModel.columns) {
                ForEach(MockData.frameworks) { framework in
                    NavigationLink(
                        destination:FrameworkDetailView(framework:framework)
                    ) {
                        FrameworkTitleView(framework: framework)
                    }
                        
                }
            }
            .navigationTitle("Apple Frameworks")
           
            
            
        }
        
    }
}

#Preview {
    FrameworkGridView()
}

