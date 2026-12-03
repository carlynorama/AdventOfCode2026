// Code generated from Pkl module `AOCDayMeta`. DO NOT EDIT.
import PklSwift

public enum AOCDayMeta {}

public protocol AOCDayMeta_AOCDay: PklRegisteredType, DynamicallyEquatable, Hashable, Sendable {
    var number: AOCDayMeta.DayNum { get }

    var title: String { get }

    var url: String { get }
}

extension AOCDayMeta {
    public struct Module: PklRegisteredType, Decodable, Hashable, Sendable {
        public static let registeredIdentifier: String = "AOCDayMeta"

        public var days: [any AOCDay]

        public init(days: [any AOCDay]) {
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
                    $0.value as! any AOCDay
                }
            self = Module(days: days)
        }
    }

    public typealias AOCDay = AOCDayMeta_AOCDay

    public struct AOCDayImpl: AOCDay {
        public static let registeredIdentifier: String = "AOCDayMeta#AOCDay"

        public var number: DayNum

        public var title: String

        public var url: String

        public init(number: DayNum, title: String, url: String) {
            self.number = number
            self.title = title
            self.url = url
        }
    }

    public typealias DayNum = Int

    /// Load the Pkl module at the given source and evaluate it into `AOCDayMeta.Module`.
    ///
    /// - Parameter source: The source of the Pkl module.
    public static func loadFrom(source: ModuleSource) async throws -> AOCDayMeta.Module {
        try await PklSwift.withEvaluator { evaluator in
            try await loadFrom(evaluator: evaluator, source: source)
        }
    }

    /// Load the Pkl module at the given source and evaluate it with the given evaluator into
    /// `AOCDayMeta.Module`.
    ///
    /// - Parameter evaluator: The evaluator to use for evaluation.
    /// - Parameter source: The module to evaluate.
    public static func loadFrom(
        evaluator: PklSwift.Evaluator,
        source: PklSwift.ModuleSource
    ) async throws -> AOCDayMeta.Module {
        try await evaluator.evaluateModule(source: source, as: Module.self)
    }
}