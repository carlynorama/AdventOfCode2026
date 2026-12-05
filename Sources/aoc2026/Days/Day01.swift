import AocBaseLib

enum Day01:RunnableDay {
    public static func loadPickleResource() async throws -> AOCDay.Module {
       // let dayExample = try await 
       let dayData = try await AOCDay.loadFrom(source: .path("pkl/days/Day01/Day01.pkl")) 
       return dayData
    }

    static func run(part: AocBaseLib.DayPart) async throws {
        let dayData = try await Self.loadPickleResource()
        let partOneTestInfo = dayData.inputs.filter({ $0.name == "testData_Part1" }).first!
        let partTwoTestInfo = dayData.inputs.filter({ $0.name == "testData_Part2" }).first!
        let realInfo = dayData.inputs.filter({ $0.name == "testData_Part2" }).first!

        switch part {
        case .one:
            let result = try await partOne(data: partOneTestInfo.content)
            print("p1: got \(result), expected \(partOneTestInfo.expected ?? "nothing")")
        case .two:
            let result = try await partOne(data: partTwoTestInfo.content)
            print("p1: got \(result), expected \(partTwoTestInfo.expected ?? "nothing")")
        case .both:
            let input = realInfo.content
            print("p1: ", try await partOne(data: input))
            print("p2: ", try await partTwo(data: input))
        }
    }

    static func partOne(data: String) async throws -> String {
        let binnedIDs = binIDs(input: data)
        //biggest up front
        let sorted = binnedIDs
                    .sorted { $0.value > $1.value }

        //alternative: prefix(3) -> map({$0.key}) -> reduce(1,*)
        var total = 1
        for i in 0..<3 {
            //print(sorted[i])
            total = total * sorted[i].key
        }

        return ("\(total)")
    }


    static func partTwo(data: String) async throws -> String {
        let binnedIDs = binIDs(input: data)
        //smallest up front
        let sorted = binnedIDs
                    //ONLY LINE DIFFERENT!
                    .sorted { $0.value < $1.value }

        //alternative: prefix(3) -> map({$0.key}) -> reduce(1,*)
        var total = 1
        for i in 0..<3 {
            //print(sorted[i])
            total = total * sorted[i].key
        }

        return ("\(total)")
    }

    static func binIDs(input:String) -> Dictionary<Int,Int> {
        let splitData = input.split(separator: "\n")
                                    .map { Int($0)! }
        var bins:Dictionary<Int,Int>  = [:]

        for num in splitData {
            bins[num, default: 0] += 1
        }
        return bins
    }
    
}

