//
//  SpeedometerApp.swift
//  Speedometer
//
//  Created by Sebastian Volling on 06.08.25.
//

import Assets
import SpeedometerView
import SwiftUI

@main
struct SpeedometerApp: App {
    init() {
        AppFont.register()
    }

    var body: some Scene {
        WindowGroup {
            SpeedometerView()
        }
    }
}


