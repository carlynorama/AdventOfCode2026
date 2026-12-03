// Code generated from Pkl module `index`. DO NOT EDIT.
import PklSwift

public enum index {}

extension index {
    public struct Module: PklRegisteredType, Decodable, Hashable, Sendable {
        public static let registeredIdentifier: String = "index"

        public var days: [any AOCDay.AOCDayMeta]

        public init(days: [any AOCDay.AOCDayMeta]) {
            self.days = days
        }

        public static func ==(lhs: Module, rhs: Module) -> Bool {
            arrayEquals(arr1: lhs.days, arr2: rhs.days)
        }

        public func hash(into hasher: inout Hasher) {
            for x in days {
                hasher.combine(x)
            }
        }

        public init(from decoder: any Decoder) throws {
            let dec = try decoder.container(keyedBy: PklCodingKey.self)
            let days = try dec.decode([PklSwift.PklAny].self, forKey: PklCodingKey(string: "days"))
                .map {
                    $0.value as! any AOCDay.AOCDayMeta
                }
            self = Module(days: days)
        }
    }

    /// Load the Pkl module at the given source and evaluate it into `index.Module`.
    ///
    /// - Parameter source: The source of the Pkl module.
    public static func loadFrom(source: ModuleSource) async throws -> index.Module {
        try await PklSwift.withEvaluator { evaluator in
            try await loadFrom(evaluator: evaluator, source: source)
        }
    }

    /// Load the Pkl module at the given source and evaluate it with the given evaluator into
    /// `index.Module`.
    ///
    /// - Parameter evaluator: The evaluator to use for evaluation.
    /// - Parameter source: The module to evaluate.
    public static func loadFrom(
        evaluator: PklSwift.Evaluator,
        source: PklSwift.ModuleSource
    ) async throws -> index.Module {
        try await evaluator.evaluateModule(source: source, as: Module.self)
    }
}