import SwiftUI

struct HabitSummaryView: View {
    private static let positiveIcon = "checkmark"
    private static let negativeIcon = "multiply"

    @Binding var habit: Habit

    var body: some View {
        GeometryReader { geometry in
            VStack {
                Spacer()
                HStack(spacing: 0) {
                    Text("\(habit.name)")
                        .frame(width: 0.6 * geometry.size.width, alignment: .leading)

                    ForEach(Date.past(4, .day), id: \.self) { date in
                        Button {
                            if habit.checkEntry(date: date) {
                                habit.deleteEntry(date: date)
                            } else {
                                habit.addEntry(date: date)
                            }
                        } label: {
                            Image(systemName: icon(for: date))
                                .frame(width: 0.1 * geometry.size.width)
                        }
                        .buttonStyle(.plain)
                    }
                }
                Spacer()
            }
        }
        .foregroundColor(habit.uiColor)
        .font(.body)
    }

    private func icon(for date: Date) -> String {
        habit.checkEntry(date: date) ? Self.positiveIcon : Self.negativeIcon
    }
}

#Preview {
    HabitSummaryView(habit: .constant(Habit.sampleData[0]))
        .previewLayout(.fixed(width: 400, height: 60))
}

