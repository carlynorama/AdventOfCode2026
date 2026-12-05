// Code generated from Pkl module `AOCYear`. DO NOT EDIT.
import PklSwift

public enum AOCYear {}

extension AOCYear {
    public struct Module: PklRegisteredType, Decodable, Hashable, @unchecked Sendable {
        public static let registeredIdentifier: String = "AOCYear"

        public var year: AnyHashable?

        public var last_day: AnyHashable?

        public var year_url: AnyHashable?

        public init(year: AnyHashable?, last_day: AnyHashable?, year_url: AnyHashable?) {
            self.year = year
            self.last_day = last_day
            self.year_url = year_url
        }

        public init(from decoder: any Decoder) throws {
            let dec = try decoder.container(keyedBy: PklCodingKey.self)
            let year = try dec.decode(PklSwift.PklAny.self, forKey: PklCodingKey(string: "year"))
                .value
            let last_day = try dec.decode(PklSwift.PklAny.self, forKey: PklCodingKey(string: "last_day"))
                .value
            let year_url = try dec.decode(PklSwift.PklAny.self, forKey: PklCodingKey(string: "year_url"))
                .value
            self = Module(year: year, last_day: last_day, year_url: year_url)
        }
    }

    /// Load the Pkl module at the given source and evaluate it into `AOCYear.Module`.
    ///
    /// - Parameter source: The source of the Pkl module.
    public static func loadFrom(source: ModuleSource) async throws -> AOCYear.Module {
        try await PklSwift.withEvaluator { evaluator in
            try await loadFrom(evaluator: evaluator, source: source)
        }
    }

    /// Load the Pkl module at the given source and evaluate it with the given evaluator into
    /// `AOCYear.Module`.
    ///
    /// - Parameter evaluator: The evaluator to use for evaluation.
    /// - Parameter source: The module to evaluate.
    public static func loadFrom(
        evaluator: PklSwift.Evaluator,
        source: PklSwift.ModuleSource
    ) async throws -> AOCYear.Module {
        try await evaluator.evaluateModule(source: source, as: Module.self)
    }
}