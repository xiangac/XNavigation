# XNavigation

跨 App 复用的 SwiftUI 导航内核：可观察 `NavigationPath` 主机、订阅隔离叶子、通用 Staging、可注入 chrome。

**不包含**：各 App 的 Route 枚举、Destination 工厂、业务 Staging 模型、Tab 壳。

## 要求

- iOS 18+
- 仅依赖 SwiftUI / Observation（无 XAppTheme）

## 接入

```swift
import XNavigation

@State private var navigator = Navigator()

var body: some View {
    NavigationHost(navigator: navigator) {
        TabRoot()
    } destination: { (route: AppRoute) in
        AppRouteDestination(route: route)
    }
    .environment(navigator)
}
```

约定：

1. 一个主栈一个 `Navigator`
2. Route 只放 id / 小值；大模型走 `RoutePayloadStore` / `SingleSlotStore`
3. 重 View 的 `body` 不读 `depth` / `hasPushed`
4. 不要改写 `interactivePopGestureRecognizer.delegate`
5. chrome：`.navigationChrome { YourBackground() }`

## 产品

| 类型 | 职责 |
|------|------|
| `Navigator` | path / depth / hasPushed / push / pop |
| `NavigationHost` | NavigationStack + destination |
| `NavigationDepthReloadTrigger` | pop 回本层刷新 |
| `NavigationPushHitGate` | push 后关掉 hit-test |
| `RoutePayloadStore` / `SingleSlotStore` | Staging |
| `navigationChrome(background:)` | 可注入背景的 push chrome |
