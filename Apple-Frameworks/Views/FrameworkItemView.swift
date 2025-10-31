//
//  FrameworkItemView.swift
//  Apple-Frameworks
//
//  Created by Ali Basoglu on 30.10.2025.
//

import SwiftUI

struct FrameworkItemView: View {
    let framework : Framework
  
    var body: some View {
        VStack {
            Image(framework.imageName)
                .resizable()
                .frame(width: 90,height: 90)
            Text(framework.name)
                .font(.title2)
                .fontWeight(.semibold)
                .scaledToFit()
                .minimumScaleFactor(0.5)
        }
        .padding()
    }
}
