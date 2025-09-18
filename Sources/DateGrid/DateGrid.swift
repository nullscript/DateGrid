//
//  FlexibleCalendarView.swift
//  FlexibleCalender
//
//  Created by Heshan Yodagama on 10/22/20.
//

import SwiftUI

public struct DateGridYear<DateView>: View where DateView: View { // for calendar
    
    /// DateStack view
    /// - Parameters:
    ///   - interval:
    ///   - selectedMonth: date relevant to showing month, then you can extract the components
    ///   - content:
    public init(
        interval: DateInterval,
//        selectedMonth: Binding<Date>,
        selectedMonthString: Binding<String>,
        mode: CalendarMode,
        @ViewBuilder content: @escaping (DateGridDate) -> DateView
    ) {
        self.viewModel = .init(interval: interval, mode: mode)
//        self._selectedMonth = selectedMonth
        self._selectedMonthString = selectedMonthString
        self.content = content
    }
    
    //TODO: make Date generator class
    private let viewModel: DateGridViewModel
    private let content: (DateGridDate) -> DateView
//    @Binding var selectedMonth: Date
    @Binding var selectedMonthString: String
    
    public var body: some View {
//        ScrollView {
//            MonthsForYear(viewModel: viewModel, content: content)
//        }
//        .frame(height: viewModel.mode.estimateHeight, alignment: .center)

        TabView(selection: $selectedMonthString) {
//        TabView(selection: $selectedMonth) {
            
            MonthsOrWeeks(viewModel: viewModel, content: content)
//                .onChange(of: selectedMonthString) { newValue in
//                           print("Selected Month Changed: \(newValue)")
//                       }
        }
        .frame(height: viewModel.mode.estimateHeight, alignment: .center)
        .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
    }
    
    //MARK: constant and supportive methods
}

struct CalendarView_Previews: PreviewProvider {
    
    @State static var selectedMonthString = Date().getMonth()
    @State static var selectedMonth = Date()
    
    static var previews: some View {
        VStack {
            Text(selectedMonthString)
            WeekDaySymbols()
            
            DateGridYear(
                interval:
                        .init(
                            start: Date(),
                            end:  Date().addDay(dayCnt: 730)
                        ),
                selectedMonthString: $selectedMonthString,
//                selectedMonth: $selectedMonth,
                mode: .month(estimateHeight: 400)
            ) { dateGridDate in
                
                NormalDayCell(date: dateGridDate.date)
            }
        }
        
    }
}



public struct DateGrid<DateView>: View where DateView: View { // for cycle selector
    
    /// DateStack view
    /// - Parameters:
    ///   - interval:
    ///   - selectedMonth: date relevant to showing month, then you can extract the components
    ///   - content:
    public init(
        interval: DateInterval,
        //selectedMonth: Binding<Date>,
        selectedMonthString: Binding<String>,
        mode: CalendarMode,
        @ViewBuilder content: @escaping (DateGridDate) -> DateView
    ) {
        self.viewModel = .init(interval: interval, mode: mode)
        self._selectedMonthString = selectedMonthString
        self.content = content
    }
    
    //TODO: make Date generator class
    private let viewModel: DateGridViewModel
    private let content: (DateGridDate) -> DateView
    @Binding var selectedMonthString: String
    
    public var body: some View {
        
        TabView(selection: $selectedMonthString) {
            
            MonthsOrWeeks(viewModel: viewModel, content: content)
        }
        .frame(height: viewModel.mode.estimateHeight, alignment: .center)
        .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
    }
    
    //MARK: constant and supportive methods
}

extension Date {
    
    func addDay(dayCnt: Int16) -> Date {
        let calendar = Calendar.current
        var dateComponents = DateComponents()
        dateComponents.day = Int(dayCnt)
        return calendar.date(byAdding: dateComponents, to: self)!
    }
    
}

// 日期格式化函数
func formatDate(_ date: Date) -> String {
    let formatter = DateFormatter()
    formatter.dateFormat = "yyyy MM dd"  // 设置日期格式
    return formatter.string(from: date)
}

struct MonthsOrWeeks<DateView>: View where DateView: View {
    let viewModel: DateGridViewModel
    let content: (DateGridDate) -> DateView
    
    var body: some View {
        ForEach(viewModel.monthsOrWeeks, id: \.self) { monthOrWeek in
            VStack {
//                Text(monthOrWeek.getMonth())
                
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: numberOfDaysInAWeek), spacing: 0) {
                    
                    ForEach(viewModel.days(for: monthOrWeek), id: \.self) { date in
                        
                        let dateGridDate = DateGridDate(date: date, currentMonth: monthOrWeek)
                        if viewModel.calendar.isDate(date, equalTo: monthOrWeek, toGranularity: .month) {
                            content(dateGridDate)
                                .id(date)
                            
                        } else {
                            content(dateGridDate)
                                .hidden()
                        }
                    }
                }
                //Tab view frame alignment to .Top didn't work dtz y
                Spacer()
            }
            .tag(monthOrWeek.getMonth())
//            Spacer()
        }
    }
    
    //MARK: constant and supportive methods
    private let numberOfDaysInAWeek = 7
}


struct MonthsForYear<DateView>: View where DateView: View {
    let viewModel: DateGridViewModel
    let content: (DateGridDate) -> DateView
    
    var body: some View {
        ForEach(viewModel.monthsOrWeeks, id: \.self) { monthOrWeek in
            
            VStack {
                Text(monthOrWeek.getMonth())
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: numberOfDaysInAWeek), spacing: 0) {
                    
                    ForEach(viewModel.days(for: monthOrWeek), id: \.self) { date in
                        
                        let dateGridDate = DateGridDate(date: date, currentMonth: monthOrWeek)
                        if viewModel.calendar.isDate(date, equalTo: monthOrWeek, toGranularity: .month) {
                            content(dateGridDate)
                                .id(date)
                            
                        } else {
                            content(dateGridDate)
                                .hidden()
                        }
                    }
                }
                
            }
            .tag(monthOrWeek.getMonth())
            //Tab view frame alignment to .Top didn't work dtz y
            Spacer()
        }
    }
    
    //MARK: constant and supportive methods
    private let numberOfDaysInAWeek = 7
}
