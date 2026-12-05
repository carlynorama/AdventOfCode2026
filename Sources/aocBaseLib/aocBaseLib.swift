

public enum BaseLib {
    public static func hello() async throws {
       // let dayExample = try await 
       let day = try await AOCDay.loadFrom(source: .path("pkl/days/Day01/Day01.pkl")) 
       print(day)
    }

    // public static func getTheList() async throws {
    //     let dayIndex = try await index.loadFrom(source: .path("pkl/days/index.pkl"))
    //     print("dayIndex:",dayIndex)
    // }
    
}