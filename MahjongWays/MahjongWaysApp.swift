//
//  MahjongWaysApp.swift
//  MahjongWays
//
//  Created by Alvindo Tri Jatmiko on 13/09/25.
//

import SwiftUI

@main
struct MahjongWaysApp: App {
    @State private var state = AppState()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(state)
        }
    }
}
