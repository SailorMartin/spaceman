//
//  AppDelegate.swift
//  Spaceman
//
//  Created by Sasindu Jayasinghe on 23/11/20.
//

import SwiftUI
import KeyboardShortcuts

final class AppDelegate: NSObject, NSApplicationDelegate {

    private let statusBar = StatusBar()
    private let spaceObserver = SpaceObserver()
    private let iconCreator = IconCreator()

    func applicationDidFinishLaunching(_ aNotification: Notification) {

        spaceObserver.delegate = self
        spaceObserver.updateSpaceInformation()
        NSApp.activate(ignoringOtherApps: true)
        KeyboardShortcuts.onKeyUp(for: .refresh) { [] in
            self.spaceObserver.updateSpaceInformation()
        }
    }

    func applicationWillTerminate(_ aNotification: Notification) {
        // Insert code here to tear down your application
    }
}

extension AppDelegate: SpaceObserverDelegate {
    func didUpdateSpaces(spaces: [Space]) {
        let style = SpacemanStyle(rawValue: UserDefaults.standard.integer(forKey: "displayStyle"))
        if style == .currentName {
            statusBar.updateStatusBar(withTitle: currentSpaceTitle(for: spaces))
            return
        }
        let icon = iconCreator.getIcon(for: spaces)
        statusBar.updateStatusBar(withIcon: icon)
    }

    /// "2 · Recht" for the active space of each display, numbered per display
    /// (desktops only; a full-screen app shows its name without a number).
    private func currentSpaceTitle(for spaces: [Space]) -> String {
        spaces.filter { $0.isCurrentSpace }.map { space in
            let name = space.spaceName == "N/A" ? "" : space.spaceName
            guard let number = space.desktopNumber else {
                return name
            }
            return name.isEmpty ? "\(number)" : "\(number) · \(name)"
        }.joined(separator: "     ")
    }
}

@main
struct SpacemanApp: App {

    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene {

        Settings {
            EmptyView()
        }

    }

}
