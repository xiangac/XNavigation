//
//  NavigationChrome.swift
//  XNavigation
//

import SwiftUI

/// Push 页通用 chrome：铺满 + inline + 隐藏系统栏底；背景由 App 注入（勿在包内写死主题色）。
public struct NavigationChromeModifier<Background: View>: ViewModifier {
    @ViewBuilder public var background: () -> Background

    public init(@ViewBuilder background: @escaping () -> Background) {
        self.background = background
    }

    public func body(content: Content) -> some View {
        content
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background {
                background()
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(.hidden, for: .navigationBar)
    }
}

extension View {
    /// 约定：各 App 的 Route Destination 出口统一铺 chrome；背景自行注入。
    public func navigationChrome<Background: View>(
        @ViewBuilder background: @escaping () -> Background
    ) -> some View {
        modifier(NavigationChromeModifier(background: background))
    }
}
