//
//  NavigationDepthReloadTrigger.swift
//  XNavigation
//

import SwiftUI

/// 列表页：子页 pop 回本页 depth 时回调；本组件订阅 `depth`，宿主 List 不订。
public struct NavigationDepthReloadTrigger: View {
    public var onReturnToSurface: () -> Void

    @Environment(Navigator.self) private var nav
    @State private var surfaceDepth = 0

    public init(onReturnToSurface: @escaping () -> Void) {
        self.onReturnToSurface = onReturnToSurface
    }

    public var body: some View {
        Color.clear
            .frame(width: 0, height: 0)
            .accessibilityHidden(true)
            .onAppear { surfaceDepth = nav.depth }
            .onChange(of: nav.depth) { _, newDepth in
                guard newDepth == surfaceDepth else { return }
                onReturnToSurface()
            }
    }
}
