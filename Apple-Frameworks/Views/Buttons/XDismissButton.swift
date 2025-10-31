//
//  XDismissButton.swift
//  Apple-Frameworks
//
//  Created by Ali Basoglu on 31.10.2025.
//

import SwiftUI

struct XDismissButton: View {
    
    let onTap: () -> Void
    
    var body: some View {
        HStack {
            Spacer()
            Button {
                onTap()
            } label: {
                Image(systemName: "xmark")
                    .foregroundColor(Color(.label))
                    .imageScale(.large)
                    .frame(width: 44, height: 44)
            }
        }.padding()
    }
}
