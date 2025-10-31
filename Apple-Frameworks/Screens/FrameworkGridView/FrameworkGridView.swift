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
            ScrollView {
                LazyVGrid(
                    columns: viewModel.columns,
                    content: {
                        ForEach(
                            MockData.frameworks,
                            content: { framework in
                                FrameworkItemView(framework: framework)
                                    .onTapGesture {
                                        viewModel.selectedFramework = framework
                                    }
                            }
                        )
                    }
                )
            }.sheet(
                isPresented: $viewModel.isShowingDetailView,
                content: {
                    if viewModel.selectedFramework != nil {
                        FrameworkDetailView(
                            framework: viewModel.selectedFramework!,
                            isShowingDetailView: $viewModel.isShowingDetailView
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
