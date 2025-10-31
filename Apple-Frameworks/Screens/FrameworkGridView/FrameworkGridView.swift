//
//  Untitled.swift
//  Apple-Frameworks
//
//  Created by Ali Basoglu on 30.10.2025.
//

import SwiftUI

struct FrameworkGridView: View {

    @StateObject var viewModel = FrameworkGridViewModel()

    var body: some View {
        NavigationView {
            List {
                ForEach(
                    MockData.frameworks,
                    content: { framework in
                        NavigationLink(
                            destination: FrameworkDetailView(
                                framework: framework,
                                isShowingDetailView: $viewModel
                                    .isShowingDetailView
                            )
                        ) {
                            FrameworkItemView(framework: framework)
                        }
                    }
                )
            }.navigationTitle("Frameworks")
                .sheet(
                    isPresented: $viewModel.isShowingDetailView,
                    content: {
                        if viewModel.selectedFramework != nil {
                            FrameworkDetailView(
                                framework: viewModel.selectedFramework!,
                                isShowingDetailView: $viewModel
                                    .isShowingDetailView
                            )
                        }
                    }
                )
        }
    }
}

#Preview {
    FrameworkGridView()
}
