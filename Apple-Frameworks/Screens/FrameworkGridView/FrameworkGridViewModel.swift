//
//  FrameworkGridViewModel.swift
//  Apple-Frameworks
//
//  Created by Ali Basoglu on 31.10.2025.
//

import Combine
import SwiftUI

final class FrameworkGridViewModel: ObservableObject {
    @Published var selectedFramework: Framework? {
        didSet { isShowingDetailView = true }
    }
    
    @Published var isShowingDetailView = false
    
    let columns: [GridItem] = [
        GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible()),
    ]

}
