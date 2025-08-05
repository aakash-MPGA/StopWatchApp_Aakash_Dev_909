//
//  StopwatchAppApp.swift
//  StopwatchApp
//
//  Created by Aakash Verma on 04/08/25.
//

import SwiftUI

@main
struct StopwatchAppApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(StopwatchManager())
        }
    }
}
