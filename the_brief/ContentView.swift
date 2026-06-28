//
//  ContentView.swift
//  the_brief
//
//  Created by tushar on 22/06/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    var body: some View {
        VStack {
            Text("The Brief")
                .font(.displayLarge)
                .foregroundStyle(Color.economistRed)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.adaptiveBackground)
    }
}

#Preview {
    ContentView()
}
