
public enum DayPart {
    case one
    case two
    case both
}

public typealias RunnableDayDayMeta = AOCDay.AOCDayMetaImpl

public protocol RunnableDay {
    static func run(part:DayPart) async throws

    static func partOne(data:String) async throws -> String 
    static func partTwo(data:String) async throws -> String
}