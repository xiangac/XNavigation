//
//  Navigator.swift
//  XNavigation
//

import SwiftUI

/// 可观察的主栈控制器：各 App 持有一份，经 Environment 注入。
///
/// 子页只调用 `push` / `pop`；重 View 的 `body` 勿直接读 `path` / `depth` / `hasPushed`
///（改用 `NavigationDepthReloadTrigger` / `NavigationPushHitGate` 等叶子）。
@Observable
@MainActor
public final class Navigator {
    /// 绑定到 `NavigationStack(path:)`；外部勿直接赋值，走 `push` / `pop*`。
    public var path = NavigationPath() {
        didSet { depth = path.count }
    }

    /// `path.count` 缓存；`0` 表示在栈根。
    public private(set) var depth = 0

    /// 是否已 push 至少一层。
    public var hasPushed: Bool { depth > 0 }

    public init() {}

    /// 压入任意 `Hashable`（各 App 的 Route 枚举或其它 token）。
    public func push<T: Hashable>(_ value: T) {
        path.append(value)
    }

    /// 弹出一层；已在根则 no-op。
    public func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    /// 清空栈。
    public func popToRoot() {
        guard !path.isEmpty else { return }
        path = NavigationPath()
    }
}
