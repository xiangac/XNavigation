//
//  NavigationPushHitGate.swift
//  XNavigation
//

import SwiftUI

/// push 后关掉子树 hit-test，避免侧滑时点穿到栈根。
public struct NavigationPushHitGate<Content: View>: View {
    @Environment(Navigator.self) private var nav
    @ViewBuilder public var content: () -> Content

    public init(@ViewBuilder content: @escaping () -> Content) {
        self.content = content
    }

    public var body: some View {
        content()
            .allowsHitTesting(!nav.hasPushed)
    }
}
