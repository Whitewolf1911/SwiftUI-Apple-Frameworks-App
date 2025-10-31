//
//  AFButton.swift
//  Apple-Frameworks
//
//  Created by Ali Basoglu on 30.10.2025.
//

import SwiftUI

struct AFButton: View {
    let title: String
    let onTap: () -> Void

    var body: some View {
        Button {
            onTap()
        } label: {
            Text("Learn More").font(.title2)
                .fontWeight(.semibold)
                .frame(width: 280, height: 50)
                .background(Color.red)
                .foregroundColor(.white)
                .cornerRadius(10)
        }
    }
}
