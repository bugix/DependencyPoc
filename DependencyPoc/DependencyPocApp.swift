//
//  DependencyPocApp.swift
//  DependencyPoc
//
//  Created by Martin Imobersteg on 19.11.2025.
//

import ComposableArchitecture
import SwiftUI

@main
struct DependencyPocApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView(
                store: Store(initialState: Content.State()) {
                    Content()
                }
            )
        }
    }
}
