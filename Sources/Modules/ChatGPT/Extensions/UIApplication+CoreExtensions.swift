//
//  UIApplication+CoreExtensions.swift
//
//  Created by Grant Brooks Goodman.
//  Copyright © NEOTechnica Corporation. All rights reserved.
//

/* Native */
import Foundation
import UIKit

extension UIApplication {
    var mainScreen: UIScreen {
        mainWindow?.screen ?? (
            MainScreenProvider() as MainScreenProviding
        ).mainScreen
    }

    /// The key window if it is visible and at the normal level,
    /// otherwise the first such window, or else the key window.
    var mainWindow: UIWindow? {
        let windows = connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .flatMap(\.windows)

        let visibleWindows = windows.filter {
            !$0.isHidden && $0.windowLevel == .normal
        }

        return visibleWindows.first(where: \.isKeyWindow)
            ?? visibleWindows.first
            ?? windows.first(where: \.isKeyWindow)
    }
}

@MainActor
private protocol MainScreenProviding {
    var mainScreen: UIScreen { get }
}

// Accessing `UIScreen.main` through a protocol witness
// avoids its deprecation warning.
private struct MainScreenProvider: MainScreenProviding {
    // NIT: FIXME at a later date.
    @available(iOS, deprecated: 26.0)
    var mainScreen: UIScreen {
        .main
    }
}
