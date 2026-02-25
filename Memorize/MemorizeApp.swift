//
//  MemorizeApp.swift
//  Memorize
//
//  Created by Jacob  on 04.11.2025.
//

import SwiftUI

@main
struct MemorizeApp: App {
    @State var themeStore = ThemeStore(named: "Main")
    
    var body: some Scene {
        WindowGroup {
            ThemeChooser()
                .environment(themeStore)
        }
    }
}
    
