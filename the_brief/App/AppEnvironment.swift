//
//  AppEnvironment.swift
//  the_brief
//
//  Created by tushar on 23/06/26.
//

import Foundation
import Combine
    // @MainActor means every property change in this class
    // automatically happens on the main thread
    // SwiftUI requires main thread for all UI updates
    // This annotation enforces that at compile time

@MainActor
final class AppEnvironment : ObservableObject {
 
    @Published var isAuthenticated: Bool = false
        // Called on launch to check if user already
        // has a valid session from previous launch
        // For now it does nothing — we wire Supabase later
    func restoreSession() async {
            // Supabase session check comes here in Phase 7
    }
}
