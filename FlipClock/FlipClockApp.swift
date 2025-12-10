//
//  FlipClockApp.swift
//  FlipClock
//
//  Created by adam li on 2025/12/10.
//

import SwiftUI

/**
 * 应用主入口
 * 使用 SwiftUI App 生命周期
 */
@main
struct FlipClockApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .frame(minWidth: 600, minHeight: 200)
        }
        .windowStyle(.hiddenTitleBar)
        .windowResizability(.contentSize)
    }
}

