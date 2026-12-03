struct AOCDay {

}

public enum BaseLib {
    public static func hello() async throws {
        let config = try await AOCDayMeta.loadFrom(source: .path("pkl/days/day_01.pkl"))
	    print(config)
    }
    
}