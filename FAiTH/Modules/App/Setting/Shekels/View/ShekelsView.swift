//
//  ShekelsView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 11/29/25.
//

import SwiftUI

struct ShekelsView: View {
    
    @State private var selectedTab: PricingTab = .free
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            Color.bg
                .ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 4) {
                    IBLabel(text: "Choose Your Plan", font: .bold(.title))
                    
                    IBLabel(text: "Start with our free tier or unlock unlimited access with tokens and subscriptions.", font: .semibold(.description), color: .font)
                }
                
                Picker("", selection: $selectedTab) {
                    ForEach(PricingTab.allCases, id: \.self) { tab in
                        Text(tab.rawValue).tag(tab)
                    }
                }
                .pickerStyle(.segmented)
                
                ScrollView {
                    VStack(spacing: 20) {
                        switch selectedTab {
                        case .free:
                            FreeTierView()
                        case .tokens:
                            TokenPackagesView()
                        case .subscriptions:
                            SubscriptionsView()
                        }
                    }
                    .padding(.top, 8)
                }
            }
            .padding()
        }
        .navigationBarBackButtonHidden(true)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    dismiss()
                } label: {
                    IBBackButton()
                }

            }
        }
    }
}

struct PlanCard: View {
    let title: String
    let subtitle: String?
    let badge: String?
    let priceText: String?
    let secondaryPriceText: String?
    let bigNumber: String?
    let bigLabel: String?
    let bullets: [String]
    let buttonTitle: String
    let buttonAction: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    IBLabel(text: title, font: .semibold(.headLine))
                    
                    if let subtitle {
                        IBLabel(text: subtitle, font: .regular(.subtitle), color: .font)
                    }
                }

                Spacer()

                if let badge {
                    Text(badge)
                        .font(.caption.bold())
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.blue.opacity(0.1))
                        .foregroundColor(.blue)
                        .cornerRadius(12)
                }
            }

            if let bigNumber, let bigLabel {
                HStack(alignment: .firstTextBaseline, spacing: 4) {
                    IBLabel(text: bigNumber, font: .bold(.largeHeadLine))

                    IBLabel(text: bigLabel, font: .regular(.subtitle), color: .font)
                }
                .padding(.top, 4)
            }

            if let priceText {
                HStack(alignment: .firstTextBaseline, spacing: 4) {
                    IBLabel(text: priceText, font: .bold(.midHeadLine))

                    if let secondaryPriceText {
                        IBLabel(text: secondaryPriceText, font: .regular(.subtitle), color: .font)
                    }
                }
            }

            VStack(alignment: .leading, spacing: 6) {
                ForEach(bullets, id: \.self) { item in
                    HStack(alignment: .top, spacing: 8) {
                        Image(systemName: "checkmark")
                            .foregroundColor(.blue)
                        IBLabel(text: item, font: .medium(.title))
                    }
                }
            }
            .padding(.top, 4)

            Button(action: buttonAction) {
                Text(buttonTitle)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .font(.semibold(.title))
                    .foregroundColor(.white)
                    .background(Color.blue)
                    .cornerRadius(8)
            }
            .padding(.top, 8)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 10).fill(Color.secondaryBg)
        )
        .overlay (
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.border, lineWidth:  1)
        )
    }
}


// MARK: - Sections
struct FreeTierView: View {
    var body: some View {
        PlanCard (
            title: "Free Tier",
            subtitle: "Try all features with daily actions",
            badge: nil,
            priceText: nil,
            secondaryPriceText: nil,
            bigNumber: "10",
            bigLabel: "actions per day",
            bullets: [
                "Resets every 24 hours",
                "All biblical conversation features",
                "Scripture insights and analysis",
                "Prayer generation"
            ],
            buttonTitle: "Start Your First Chat",
            buttonAction: {
                // handle free-tier start
            }
        )
    }
}

struct TokenPackagesView: View {
    let packages: [TokenPackage] = [
        .init(title: "100 Tokens",
              subtitle: "Quick top-up for occasional use",
              price: "$9.99",
              priceDetail: "$0.100/token",
              amountText: "100 tokens"),
        .init(title: "250 Tokens",
              subtitle: "For short-term needs",
              price: "$19.99",
              priceDetail: "$0.080/token",
              amountText: "250 tokens"),
        .init(title: "500 Tokens",
              subtitle: "For temporary high usage",
              price: "$39.99",
              priceDetail: "$0.080/token",
              amountText: "500 tokens"),
        .init(title: "1000 Tokens",
              subtitle: "Maximum one-time package",
              price: "$69.99",
              priceDetail: "$0.070/token",
              amountText: "1000 tokens")
    ]

    var body: some View {
        VStack(spacing: 16) {
            ForEach(packages) { pack in
                PlanCard(
                    title: pack.title,
                    subtitle: pack.subtitle,
                    badge: nil,
                    priceText: pack.price,
                    secondaryPriceText: pack.priceDetail,
                    bigNumber: nil,
                    bigLabel: nil,
                    bullets: ["\(pack.amountText)"],
                    buttonTitle: "Purchase",
                    buttonAction: {
                        // handle purchase
                    }
                )
            }
        }
    }
}

struct TokenPackage: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let price: String
    let priceDetail: String
    let amountText: String
}

struct SubscriptionsView: View {
    var body: some View {
        VStack(spacing: 16) {
            PlanCard(
                title: "Basic",
                subtitle: nil,
                badge: nil,
                priceText: "$19.99 /month",
                secondaryPriceText: "1,200 tokens per month",
                bigNumber: nil,
                bigLabel: nil,
                bullets: [
                    "All biblical conversations",
                    "Advanced scripture insights",
                    "Original language analysis",
                    "Historical & cultural context",
                    "Prayer generation & analysis",
                    "Cross-references & verse search",
                    "Unlimited conversation history"
                ],
                buttonTitle: "Subscribe",
                buttonAction: {
                    // handle basic subscribe
                }
            )

            PlanCard(
                title: "Pro",
                subtitle: nil,
                badge: "Most Popular",
                priceText: "$99.99 /month",
                secondaryPriceText: "10,000 tokens per month",
                bigNumber: nil,
                bigLabel: nil,
                bullets: [
                    "Everything in Basic, plus:",
                    "10x more tokens for intensive use",
                    "Advanced analytics dashboard",
                    "Dedicated priority support",
                    "Early access to new features",
                    "Access to upcoming Bible game",
                    "Multi-level Bible course (coming soon)"
                ],
                buttonTitle: "Subscribe",
                buttonAction: {
                    // handle pro subscribe
                }
            )
        }
    }
}

#Preview {
    ShekelsView()
}
