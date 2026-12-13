//
//  PreferencesViewModel.swift
//  Spaceman
//
//  Created by Sasindu Jayasinghe on 6/12/20.
//

import Foundation
import SwiftUI

class PreferencesViewModel: ObservableObject {
    @AppStorage("autoRefreshSpaces") private var autoRefreshSpaces = false
    @Published var selectedSpace = 0 {
        didSet { loadSelectedName() }
    }
    @Published var spaceName = ""
    var spaceNamesDict: [String: SpaceNameInfo] = [:]
    var sortedSpaceNamesDict: [Dictionary<String, SpaceNameInfo>.Element] = []
    var timer: Timer?

    init() {
        if autoRefreshSpaces {
            startTimer()
        }
    }

    func loadData() {
        guard let data = UserDefaults.standard.value(forKey: "spaceNames") as? Data else {
            return
        }

        guard let decoded = try? PropertyListDecoder().decode([String: SpaceNameInfo].self, from: data) else {
            return
        }
        self.spaceNamesDict = decoded

        let sorted = spaceNamesDict.sorted { (first, second) -> Bool in
            return first.value.spaceNum < second.value.spaceNum
        }

        let previousKey = sortedSpaceNamesDict.indices.contains(selectedSpace)
            ? sortedSpaceNamesDict[selectedSpace].key : nil
        sortedSpaceNamesDict = sorted

        // Keep the chosen space selected and show its saved name.
        let index = sortedSpaceNamesDict.firstIndex { $0.key == previousKey } ?? 0
        if selectedSpace == index {
            loadSelectedName()
        } else {
            selectedSpace = index
        }
    }

    func loadSelectedName() {
        guard sortedSpaceNamesDict.indices.contains(selectedSpace) else {
            spaceName = ""
            return
        }
        let name = sortedSpaceNamesDict[selectedSpace].value.spaceName
        spaceName = name == "N/A" ? "" : name
    }

    func updateSpace() {
        guard sortedSpaceNamesDict.indices.contains(selectedSpace) else {
            return
        }
        let key = sortedSpaceNamesDict[selectedSpace].key
        let spaceNum = sortedSpaceNamesDict[selectedSpace].value.spaceNum
        spaceNamesDict[key] = SpaceNameInfo(spaceNum: spaceNum, spaceName: spaceName.isEmpty ? "N/A" : spaceName)
    }

    func startTimer() {
        timer = Timer.scheduledTimer(
            timeInterval: 5,
            target: self,
            selector: #selector(refreshSpaces),
            userInfo: nil,
            repeats: true
        )
    }

    func pauseTimer() {
        timer?.invalidate()
    }

    @objc func refreshSpaces() {
        print("Updating spaces")
        NotificationCenter.default.post(name: NSNotification.Name(rawValue: "ButtonPressed"), object: nil)
    }
}
