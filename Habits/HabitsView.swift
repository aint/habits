import SwiftUI

struct HabitsView: View {
    @State private var isPresentingNewHabitView = false
    @State private var newHabit = Habit()
    @Binding var habits: [Habit]

    @Environment(\.scenePhase) private var scenePhase
    let saveAction: () -> Void

    var body: some View {
        VStack() {
            HStack {
                Text("Habits")
                    .font(.title)
                    .padding(.leading)
                Spacer()
                Button {
                    isPresentingNewHabitView = true
                } label: {
                    Image(systemName: "plus")
                        .imageScale(.large)
                }
                .padding(.trailing)
            }
            List {
                // extract this to separate view
                GeometryReader { geometry in
                    HStack(spacing: 0) {
                        Text("Name")
                            .frame(width: 0.6 * geometry.size.width, alignment: .leading)
                            .font(.subheadline)

                        // pass dates?
                        let dates = Date.past(4, .day)
                        ForEach(dates.indices, id: \.self) { i in
                            if i != 0 {
                                Divider()
                            }
                            Text("\(dates[i].weekdayName)\n\(dates[i].get(.day))")
                                .frame(width: 0.1 * geometry.size.width)
                                .multilineTextAlignment(.center)
                                .font(.footnote)
                        }
                    }
                    .foregroundColor(.gray)
                }

                ForEach($habits) { $habit in
                    NavigationLink {
                        HabitDetailView(habit: $habit)
                    } label: {
                        HabitSummaryView(habit: $habit)
                    }
                }
                .onMove(perform: move)
            }
            .listStyle(.plain)
        }
        .sheet(isPresented: $isPresentingNewHabitView) {
            NavigationStack {
                HabitEditView(habit: $newHabit)
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button("Dismiss") {
                                isPresentingNewHabitView = false
                                newHabit = Habit()
                            }
                        }
                        ToolbarItem(placement: .confirmationAction) {
                            Button("Add") {
                                habits.append(newHabit)
                                isPresentingNewHabitView = false
                                newHabit = Habit()
                            }
                        }
                    }
            }
        }
        .onChange(of: scenePhase) { oldPhase, newPhase in
            if newPhase == .inactive {
                saveAction()
            }
        }
    }

    func move(from source: IndexSet, to destination: Int) {
        habits.move(fromOffsets: source, toOffset: destination )
    }
}

#Preview {
    NavigationStack {
        HabitsView(habits: .constant(Habit.sampleData), saveAction: {})
    }
}

