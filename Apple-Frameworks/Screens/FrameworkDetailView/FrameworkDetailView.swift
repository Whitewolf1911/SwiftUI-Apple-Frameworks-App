//
//  FrameworkDetailView.swift
//  Apple-Frameworks
//
//  Created by Ali Basoglu on 30.10.2025.
//

import SwiftUI

struct FrameworkDetailView: View {
    let framework: Framework
    @Binding var isShowingDetailView: Bool
    @State private var isShowingSafariView = false

    var body: some View {
        VStack {
            XDismissButton(onTap: {
                isShowingDetailView = false
            })

            Spacer()

            FrameworkItemView(framework: framework)

            Text(framework.description)
                .font(.body)
                .padding()

            Spacer()

            AFButton(
                title: "Learn More",
                onTap: {
                    isShowingSafariView = true
                }
            )
        }.sheet(
            isPresented: $isShowingSafariView,
            content: {
                SafariView(
                    url: URL(string: framework.urlString) ?? URL(
                        string: "ww.apple.com"
                    )!
                )
            }
        )
    }
}

#Preview {
    FrameworkDetailView(
        framework: MockData.sampleFramework,
        isShowingDetailView: Binding.constant(true)
    )
}
