//
//  SchedulePlanVie.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/4/25.
//

import SwiftUI

struct SchedulePlanView: View {
    @Environment(\.dismiss) private var dismiss

    @State private var selectedPlan = "Read the Whole Bible"
    @State private var targetDate = Date()
    @State private var dailyGoal = "4 chapters per day"
    @State private var dailyReminders = true
    @State private var reminderTime = Date()

    private let planOptions = [
        "Read the Whole Bible",
        "New Testament in 90 Days",
        "Old Testament in 1 Year"
    ]
    
    private let goalOptions = [
        "1 chapter per day",
        "2 chapters per day",
        "4 chapters per day",
        "6 chapters per day"
    ]
    
    var body: some View {
        NavigationStack {
            VStack {
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 20) {

                        // MARK: Header
                        HStack(spacing: 10) {
                            Image(systemName: "target")
                                .font(.system(size: 22))
                                .foregroundColor(.blue)

                            VStack(alignment: .leading, spacing: 2) {
                                IBLabel (
                                    text: "Create Reading Plan",
                                    font: .semibold(.subtitle)
                                )
                                IBLabel (
                                    text: "Set a goal to guide your Bible reading journey",
                                    font: .regular(.description),
                                    color: .font
                                )
                            }

                            Spacer()

                            Button {
                                dismiss()
                            } label: {
                                Image(systemName: "xmark")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.gray)
                            }
                        }

                        // MARK: Reading Plan picker
                        VStack(alignment: .leading, spacing: 6) {
                            IBLabel(
                                text: "Reading Plan",
                                font: .semibold(.note)
                            )

                            Menu {
                                ForEach(planOptions, id: \.self) { option in
                                    Button(option) {
                                        selectedPlan = option
                                    }
                                }
                            } label: {
                                HStack {
                                    VStack(alignment: .leading, spacing: 2) {
                                        IBLabel(
                                            text: selectedPlan,
                                            font: .medium(.description)
                                        )
                                        IBLabel(
                                            text: "All 66 books, 1189 chapters",
                                            font: .regular(.caption),
                                            color: .font
                                        )
                                    }
                                    Spacer()
                                    Image(systemName: "chevron.down")
                                        .font(.system(size: 12, weight: .semibold))
                                        .foregroundColor(.gray)
                                }
                                .padding(.horizontal, 12)
                                .padding(.vertical, 10)
                                .background(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color.border, lineWidth: 1)
                                        .background(Color.secondaryBg.cornerRadius(8))
                                )
                            }
                        }

                        // MARK: Target Completion Date
                        VStack(alignment: .leading, spacing: 8) {
                            IBLabel(
                                text: "Target Completion Date",
                                font: .semibold(.note)
                            )

                            VStack {
                                DatePicker(
                                    "",
                                    selection: $targetDate,
                                    displayedComponents: [.date]
                                )
                                .datePickerStyle(.graphical)
                                .tint(.blue)
                            }
                            .padding(12)
                            .background (
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.secondaryBg)
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.border, lineWidth: 1)
                            )

                            IBLabel(
                                text: "365 days to complete",
                                font: .regular(.caption),
                                color: .font
                            )
                            .padding(.top, 4)
                        }

                        // MARK: Daily Chapter Goal
                        VStack(alignment: .leading, spacing: 6) {
                            IBLabel(
                                text: "Daily Chapter Goal",
                                font: .semibold(.note)
                            )

                            Menu {
                                ForEach(goalOptions, id: \.self) { option in
                                    Button(option) {
                                        dailyGoal = option
                                    }
                                }
                            } label: {
                                HStack {
                                    IBLabel(
                                        text: dailyGoal,
                                        font: .regular(.description)
                                    )
                                    Spacer()
                                    Image(systemName: "chevron.down")
                                        .font(.system(size: 12, weight: .semibold))
                                        .foregroundColor(.gray)
                                }
                                .padding(.horizontal, 12)
                                .padding(.vertical, 10)
                                .background(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color.border, lineWidth: 1)
                                        .background(Color.secondaryBg.cornerRadius(8))
                                )
                            }
                        }

                        // MARK: Daily Reminders toggle
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                IBLabel(
                                    text: "Daily Reminders",
                                    font: .semibold(.note)
                                )
                                Spacer()
                                Toggle("", isOn: $dailyReminders)
                                    .labelsHidden()
                            }

                            IBLabel(
                                text: "Get notified to read",
                                font: .regular(.caption),
                                color: .font
                            )
                        }

                        // MARK: Reminder Time
                        if dailyReminders {
                            VStack(alignment: .leading, spacing: 6) {
                                IBLabel(
                                    text: "Reminder Time",
                                    font: .semibold(.note)
                                )

                                DatePicker(
                                    "",
                                    selection: $reminderTime,
                                    displayedComponents: [.hourAndMinute]
                                )
                                .datePickerStyle(.compact)
                                .labelsHidden()
                                .padding(.horizontal, 12)
                                .padding(.vertical, 10)
                                .background(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color.border, lineWidth: 1)
                                        .background(Color.secondaryBg.cornerRadius(8))
                                )
                            }
                        }
                    }
                    .padding(16)
                }
                
                // Bottom buttons
                HStack(spacing: 12) {
                    Button {
                        dismiss()
                    } label: {
                        IBLabel(
                            text: "Cancel",
                            font: .regular(.description)
                        )
                        .padding(.horizontal, 22)
                        .padding(.vertical, 10)
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color.secondaryBg)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color.border, lineWidth: 1)
                                )
                        )
                    }
                    .buttonStyle(.plain)

                    Button {
                        // start plan action
                    } label: {
                        IBLabel(
                            text: "Start Plan",
                            font: .semibold(.description),
                            color: .white
                        )
                        .padding(.horizontal, 24)
                        .padding(.vertical, 10)
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color.blue)
                        )
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
//                .background (
//                    Color.secondaryBg
//                        .shadow(color: .black.opacity(0.08), radius: 4, x: 0, y: -2)
//                )
            }
            .background(Color.bg.ignoresSafeArea())
        }
        .presentationDetents([.fraction(0.9)])
    }
}

#Preview {
    SchedulePlanView()
}
