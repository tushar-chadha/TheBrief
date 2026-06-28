//
//  the_briefApp.swift
//  the_brief
//
//  Created by tushar on 22/06/26.
//

import FirebaseCore
import SwiftData
import SwiftUI

class AppDelegate: NSObject, UIApplicationDelegate {
//    func application(
//        _ application: UIApplication,
//        didFinishLaunchingWithOptions launchOptions: [UIApplication
//            .LaunchOptionsKey: Any]? = nil
//    ) -> Bool {
//        FirebaseApp.configure()
//        return true
//    }

}
@main
struct the_briefApp: App {

    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    @StateObject private var env = AppEnvironment()
    var body: some Scene {

        WindowGroup {
            RootView().environmentObject(env)
        }

    }
}
