//
//  talkakApp.swift
//  talkak
//
//  Created by 유민혁 on 5/9/26.
//

import SwiftUI

@main
struct talkakApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate
    @StateObject private var appState = AppState()

    var body: some Scene {
        MenuBarExtra("talkak", systemImage: "keyboard") {
            MenuBarView(appState: appState)
        }

        Settings {
            SettingsView(appState: appState)
        }
    }
}
