import ComposableArchitecture
import Dependencies
import DependenciesMacros
import SwiftUI

@DependencyClient
public struct MyDependency {
    public var test: (_ one: String, _ two: String) async throws -> Void
}

extension MyDependency: DependencyKey {
    public static var liveValue: Self {
        return Self(
            test: { one, two in
                print("Calling test with \(one) and \(two)")
            }
        )
    }
}

extension DependencyValues {
    var myDependency: MyDependency {
        get { self[MyDependency.self] }
        set { self[MyDependency.self] = newValue }
    }
}

@Reducer
struct Content {

    @ObservableState
    struct State: Equatable {
    }

    enum Action {
        case tapped
    }

    @Dependency(\.myDependency) var myDependency

    var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
            case .tapped:
                return .run { send in
                    try await myDependency.test(one: "one", two: "two")
                }
            }
        }
    }
}

struct ContentView: View {
    let store: StoreOf<Content>

    var body: some View {
        Button("Press Me") {
            store.send(.tapped)
        }
    }
}

#Preview {
    ContentView(
        store: Store(initialState: Content.State()) {
            Content()
        }
    )
}
