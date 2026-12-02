//
//  NavigationHost.swift
//  XNavigation
//

import SwiftUI

/// 单独订阅 `path` 的 `NavigationStack` 宿主，避免根 content 因栈变化整树失效。
public struct NavigationHost<Route: Hashable, Root: View, Destination: View>: View {
    @Bindable public var navigator: Navigator
    @ViewBuilder public var root: () -> Root
    @ViewBuilder public var destination: (Route) -> Destination

    public init(
        navigator: Navigator,
        @ViewBuilder root: @escaping () -> Root,
        @ViewBuilder destination: @escaping (Route) -> Destination
    ) {
        self.navigator = navigator
        self.root = root
        self.destination = destination
    }

    public var body: some View {
        NavigationStack(path: $navigator.path) {
            root()
                .navigationDestination(for: Route.self, destination: destination)
        }
    }
}
