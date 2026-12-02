//
//  RoutePayloadStore.swift
//  XNavigation
//

import Foundation

/// 按 id 暂存大模型：path 只带 id，目的页再取回。
@MainActor
public final class RoutePayloadStore<ID: Hashable, Value> {
    private var storage: [ID: Value] = [:]

    public init() {}

    public func stage(_ id: ID, _ value: Value) {
        storage[id] = value
    }

    public func value(for id: ID) -> Value? {
        storage[id]
    }

    public func clear(_ id: ID) {
        storage[id] = nil
    }

    public func consume(_ id: ID) -> Value? {
        defer { clear(id) }
        return storage[id]
    }
}

/// 单槽暂存：push 前写入，目的页 `consume` 首帧暖场。
@MainActor
public final class SingleSlotStore<Value> {
    private var value: Value?

    public init() {}

    public func stage(_ value: Value) {
        self.value = value
    }

    public func peek() -> Value? {
        value
    }

    public func consume() -> Value? {
        defer { value = nil }
        return value
    }

    public func clear() {
        value = nil
    }
}
