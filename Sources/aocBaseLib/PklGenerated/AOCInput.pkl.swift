// Code generated from Pkl module `AOCInput`. DO NOT EDIT.
import PklSwift

public enum AOCInput {}

extension AOCInput {
    public struct Module: PklRegisteredType, Decodable, Hashable, Sendable {
        public static let registeredIdentifier: String = "AOCInput"

        public var name: String

        public var location: String

        public var expected: String?

        public var content: String

        public init(name: String, location: String, expected: String?, content: String) {
            self.name = name
            self.location = location
            self.expected = expected
            self.content = content
        }
    }

    /// Load the Pkl module at the given source and evaluate it into `AOCInput.Module`.
    ///
    /// - Parameter source: The source of the Pkl module.
    public static func loadFrom(source: ModuleSource) async throws -> AOCInput.Module {
        try await PklSwift.withEvaluator { evaluator in
            try await loadFrom(evaluator: evaluator, source: source)
        }
    }

    /// Load the Pkl module at the given source and evaluate it with the given evaluator into
    /// `AOCInput.Module`.
    ///
    /// - Parameter evaluator: The evaluator to use for evaluation.
    /// - Parameter source: The module to evaluate.
    public static func loadFrom(
        evaluator: PklSwift.Evaluator,
        source: PklSwift.ModuleSource
    ) async throws -> AOCInput.Module {
        try await evaluator.evaluateModule(source: source, as: Module.self)
    }
}