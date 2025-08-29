//
//  FrameworkDetailViewModel.swift
//  apple-frameworks
//
//  Created by Chen on 2025/8/28.
//

import SwiftUI

final class FrameworkDetailViewModel : ObservableObject {
    @Published var selectedItem : Framework?
    
    let columns : [GridItem] = [GridItem(.flexible()),
                                GridItem(.flexible()),
                                GridItem(.flexible())
    ]
}
