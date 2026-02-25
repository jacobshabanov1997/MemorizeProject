//
//  ThemeStore.swift
//  Memorize
//
//  Created by Jacob  on 26.02.2026.
//

import SwiftUI

@Observable
class ThemeStore {
    let name: String
    
    private var userDefaultsKey: String { "ThemeStore" + name }
    
    private var _cursorIndex = 0
    
    var cursorIndex: Int {
        get { boundsCheckedIndex(_cursorIndex) }
        set { _cursorIndex = boundsCheckedIndex(newValue) }
    }
    
    private func boundsCheckedIndex(_ index: Int) -> Int {
        var index = index % max(themes.count, 1)
        if index < 0 { index += themes.count }
        return index
    }
    
    var themes: [Theme] {
        get {
            access(keyPath: \.themes)
            return UserDefaults.standard.themes(forKey: userDefaultsKey)
        }
        set {
            withMutation(keyPath: \.themes) {
                UserDefaults.standard.set(newValue, forKey: userDefaultsKey)
            }
        }
    }
    
    init(named name: String) {
        self.name = name
        if themes.isEmpty {
            themes = Theme.builtins
        }
    }
}

extension UserDefaults {
    func themes(forKey key: String) -> [Theme] {
        if let data = data(forKey: key),
           let decoded = try? JSONDecoder().decode([Theme].self, from: data) {
            return decoded
        }
        return []
    }
    
    func set(_ themes: [Theme], forKey key: String) {
        let data = try? JSONEncoder().encode(themes)
        set(data, forKey: key)
    }
}
