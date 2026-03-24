// CoordinatorBinding.swift

import SwiftUI
import Combine

@MainActor
public final class CoordinatorBinding<T>: ObservableObject {
    @Published public var value: T?

    private var cancellables = Set<AnyCancellable>()
    private let onEvent: ((T) -> Void)?

    public init(onEvent: ((T) -> Void)? = nil) {
        self.onEvent = onEvent

        $value
            .compactMap { $0 }
            .sink { [weak self] val in
                self?.onEvent?(val)
                self?.value = nil
            }
            .store(in: &cancellables)
    }

    public func send(_ event: T) {
        value = event
    }
}
