
public enum DayPart {
    case one
    case two
    case both
}

public typealias RunnableDayDayMeta = AOCDay.AOCDayMetaImpl

public protocol RunnableDay {
    func run(part:DayPart) async throws

    func partOne(data:String) async throws -> String 
    func partTwo(data:String) async throws -> String
}