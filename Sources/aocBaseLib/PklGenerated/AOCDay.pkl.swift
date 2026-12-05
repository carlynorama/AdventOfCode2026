// Code generated from Pkl module `AOCDay`. DO NOT EDIT.
import PklSwift

public enum AOCDay {}

public protocol AOCDay_AOCDayMeta: PklRegisteredType, DynamicallyEquatable, Hashable, Sendable {
    var number: AOCDay.DayNum { get }

    var title: String { get }

    var url: String { get }
}

extension AOCDay {
    public struct Module: PklRegisteredType, Decodable, Hashable, Sendable {
        public static let registeredIdentifier: String = "AOCDay"

        public var meta: any AOCDayMeta

        public var inputs: [AOCInput.Module]

        public init(meta: any AOCDayMeta, inputs: [AOCInput.Module]) {
            self.meta = meta
            self.inputs = inputs
        }

        public static func ==(lhs: Module, rhs: Module) -> Bool {
            lhs.meta.isDynamicallyEqual(to: rhs.meta)
            && lhs.inputs == rhs.inputs
        }

        public func hash(into hasher: inout Hasher) {
            hasher.combine(meta)
            hasher.combine(inputs)
        }

        public init(from decoder: any Decoder) throws {
            let dec = try decoder.container(keyedBy: PklCodingKey.self)
            let meta = try dec.decode(PklSwift.PklAny.self, forKey: PklCodingKey(string: "meta"))
                .value as! any AOCDayMeta
            let inputs = try dec.decode([AOCInput.Module].self, forKey: PklCodingKey(string: "inputs"))
            self = Module(meta: meta, inputs: inputs)
        }
    }

    public typealias AOCDayMeta = AOCDay_AOCDayMeta

    public struct AOCDayMetaImpl: AOCDayMeta {
        public static let registeredIdentifier: String = "AOCDay#AOCDayMeta"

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

    /// Load the Pkl module at the given source and evaluate it into `AOCDay.Module`.
    ///
    /// - Parameter source: The source of the Pkl module.
    public static func loadFrom(source: ModuleSource) async throws -> AOCDay.Module {
        try await PklSwift.withEvaluator { evaluator in
            try await loadFrom(evaluator: evaluator, source: source)
        }
    }

    /// Load the Pkl module at the given source and evaluate it with the given evaluator into
    /// `AOCDay.Module`.
    ///
    /// - Parameter evaluator: The evaluator to use for evaluation.
    /// - Parameter source: The module to evaluate.
    public static func loadFrom(
        evaluator: PklSwift.Evaluator,
        source: PklSwift.ModuleSource
    ) async throws -> AOCDay.Module {
        try await evaluator.evaluateModule(source: source, as: Module.self)
    }
}