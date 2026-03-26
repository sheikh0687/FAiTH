//
//  LaunchDashboardView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/2/25.
//

import SwiftUI

struct LaunchDashboardView: View {
    @State private var selectedTab: DasboardBillingTab = .overView
    @State private var progress: Double = 0.3 // Example progress
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // MARK: HERO HEADER
                    heroHeader
                        .padding(.bottom, 8)
                    
                    // MARK: DASHBOARD CONTENT
                    dashboardSection
                }
                .padding(.horizontal, 20)
                .padding(.top, 12)
            }
            .background(Color.bg.ignoresSafeArea())
            .navigationTitle("Dashboard")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    // MARK: - Hero Header
    private var heroHeader: some View {
        VStack(alignment: .center, spacing: 16) {
            Image("bible")
                .resizable()
                .scaledToFill()
                .frame(width: 140, height: 140)
                .clipShape(RoundedRectangle(cornerRadius: 28))
                .shadow(color: .black.opacity(0.12), radius: 12, x: 0, y: 6)
                .overlay (
                    RoundedRectangle(cornerRadius: 28)
                        .stroke(Color.white, lineWidth: 2)
                        .shadow(color: .white.opacity(0.4), radius: 4)
                        .blendMode(.overlay)
                )
            
            VStack(spacing: 8) {
                IBLabel(
                    text: "Welcome to Faith AI",
                    font: .bold(.largeHeadLine),
                    color: .orange
                )
                
                IBLabel (
                    text: "Your Complete Spiritual Companion",
                    font: .semibold(.headLine),
                    color: .black
                )
                .multilineTextAlignment(.center)
            }
            
            IBLabel(
                text: "One place for all your daily spiritual nourishment — explore Scripture, receive wisdom through AI-powered theological counsel, grow through Bible School courses, and strengthen your faith through Bible Games.",
                font: .regular(.description),
                color: .gray
            )
            .multilineTextAlignment(.center)
            .lineSpacing(4)
            
            IBLabel(
                text: "\"Your word is a lamp to my feet and a light to my path.\" — Psalm 119:105",
                font: .regular(.caption),
                color: .orange
            )
            .multilineTextAlignment(.center)
        }
        .padding(28)
        .background(
            LinearGradient(
                colors: [
                    Color(red: 1.0, green: 0.97, blue: 0.9),
                    Color(red: 1.0, green: 0.99, blue: 0.96),
                    Color.white.opacity(0.8)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .shadow(color: .black.opacity(0.08), radius: 20, x: 0, y: 10)
        .overlay (
            RoundedRectangle(cornerRadius: 24)
                .stroke(Color.white, lineWidth: 1)
                .blendMode(.overlay)
        )
    }
    
    // MARK: - Dashboard Section
    private var dashboardSection: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Section Title
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 8) {
                    Image(systemName: "chart.bar.fill")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.blue)
                    
                    IBLabel (
                        text: "Dashboard",
                        font: .bold(.title)
                    )
                }
                IBLabel(
                    text: "Manage your shekels, subscriptions, and billing",
                    font: .regular(.caption),
                    color: .font
                )
            }
            
            // Shekel Info Banner
            HStack(spacing: 12) {
                Image(systemName: "bolt.circle.fill")
                    .font(.system(size: 44, weight: .medium))
                    .foregroundColor(.blue.opacity(0.8))
                
                VStack(alignment: .leading, spacing: 6) {
                    IBLabel(
                        text: "What are Shekels?",
                        font: .semibold(.subtitle)
                    )
                    IBLabel(
                        text: "Ancient biblical currency powering your Faith AI interactions. Earn through daily use, achievements, and purchases.",
                        font: .regular(.note),
                        color: .font
                    )
                }
                
                Spacer()
            }
            .padding(20)
            .background(Color(.systemGray6))
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.gray.opacity(0.3), lineWidth: 0.5)
            )
            
            // Segmented Tab
            Picker("Tab", selection: $selectedTab) {
                ForEach(DasboardBillingTab.allCases, id: \.self) { tab in
                    Text(tab.rawValue).tag(tab)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal, 4)
            
            // Tab Content
            Group {
                switch selectedTab {
                case .overView:
                    overviewContent
                case .history:
                    PurchaseHistoryView()
                case .billing:
                    BillingSubscriptionView()
                }
            }
            .transition(.opacity.combined(with: .scale(scale: 0.95)))
        }
    }
    
    // MARK: - Overview Content
    private var overviewContent: some View {
        VStack(alignment: .leading, spacing: 24) {
            // Enhanced Shekel Balance
            shekelBalanceCards
            
            // Quick Actions
            quickActionsCards
        }
        .animation(.spring(response: 0.6, dampingFraction: 0.8), value: selectedTab)
    }
    
    private var shekelBalanceCards: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                Image(systemName: "bolt.fill")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.blue)
                IBLabel(
                    text: "Shekel Balance",
                    font: .semibold(.subtitle)
                )
            }
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    shekelCard (
                        icon: "gift.fill",
                        title: "Free Daily Actions",
                        subtitle: "7 / 10",
                        progress: 0.7,
                        footer: "Resets tomorrow",
                        color: .green
                    )
                    
                    shekelCard (
                        icon: "creditcard.fill",
                        title: "Subscription Shekels",
                        subtitle: "No active subscription",
                        progress: 0,
                        color: .blue, hasAction: true
                    )
                    
                    shekelCard(
                        icon: "bag.fill",
                        title: "Purchased Shekels",
                        subtitle: "0 shekels",
                        progress: 0,
                        color: .orange
                    )
                }
                .padding(.trailing, 20)
            }
        }
    }
    
    private func shekelCard (
        icon: String,
        title: String,
        subtitle: String,
        progress: Double,
        footer: String = "",
        color: Color = .blue,
        hasAction: Bool = false,
        action: @escaping () -> Void = {}
    ) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(color)
                IBLabel(text: title, font: .semibold(.row))
            }
            
            IBLabel(text: subtitle, font: .regular(.description), color: .font)
            
            if progress > 0 {
                ProgressView(value: progress)
                    .progressViewStyle(LinearProgressViewStyle(tint: color))
                    .frame(height: 6)
                    .background (
                        RoundedRectangle(cornerRadius: 3)
                            .fill(Color.gray.opacity(0.3))
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 3))
            }

            if hasAction {
                NavigationLink {
                    ShekelsView()
                } label: {
                    IBLabel(text: "Subscribe Now", font: .semibold(.note), color: .white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(color.opacity(0.9))
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                }
            }
            
            if !footer.isEmpty {
                IBLabel(text: footer, font: .regular(.footNote))
            }
        }
        .padding(20)
        .frame(width: 240, height: 140)
        .background(.secondaryBg)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: .black.opacity(0.06), radius: 10, x: 0, y: 4)
        .overlay (
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.gray.opacity(0.2), lineWidth: 1)
        )
    }
    
    private var quickActionsCards: some View {
        VStack(alignment: .leading, spacing: 12) {
            IBLabel(text: "Quick Actions", font: .semibold(.subtitle))
            
            HStack(spacing: 12) {
                
                NavigationLink {
                    ShekelsView()
                } label: {
                    actionButton (
                        icon: "dollarsign.circle.fill",
                        title: "View Pricing",
                        color: .blue
                    )
                }
                
                NavigationLink {
                    DashboardView()
                } label: {
                    actionButton (
                        icon: "message.circle.fill",
                        title: "Start Chatting",
                        color: .green
                    )
                }
                
                Spacer()
            }
        }
    }
    
    private func actionButton(icon: String, title: String, color: Color) -> some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 18, weight: .medium))
                .foregroundColor(color)
            IBLabel(text: title, font: .semibold(.row), color: color)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 14)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(color.opacity(0.1))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(color.opacity(0.3), lineWidth: 1)
                )
        )
    }}

// MARK: - Updated Subviews (Enhanced with Custom Fonts)
struct PurchaseHistoryView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            headerView(
                icon: "clock.fill",
                title: "Purchase History",
                subtitle: "View all your shekel purchases and subscriptions"
            )
            
            emptyStateView(
                icon: "cart.badge.plus",
                title: "No purchases yet",
                subtitle: "Get started by purchasing shekels or subscribing to a plan",
                buttonTitle: "Browse Plans"
            )
        }
        .padding(24)
        .background(Color.secondaryBg)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .shadow(color: .black.opacity(0.08), radius: 15, x: 0, y: 8)
    }
    
    @ViewBuilder
    private func headerView(icon: String, title: String, subtitle: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 10) {
                Image(systemName: icon)
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(.blue)
                IBLabel(text: title, font: .semibold(.subtitle))
            }
            IBLabel(text: subtitle, font: .regular(.note), color: .font)
        }
    }
    
    @ViewBuilder
    private func emptyStateView(icon: String, title: String, subtitle: String, buttonTitle: String) -> some View {
        VStack(spacing: 20) {
            Image(systemName: icon)
                .font(.system(size: 48, weight: .medium))
                .foregroundColor(.gray.opacity(0.6))
                .frame(width: 80, height: 80)
                .background(Circle().fill(Color.gray.opacity(0.1)))
            
            VStack(spacing: 8) {
                IBLabel(text: title, font: .regular(.description), color: .font)
                IBLabel(text: subtitle, font: .regular(.caption), color: .font.opacity(0.8))
            }
            .multilineTextAlignment(.center)
            
            Button {
                // Action
            } label: {
                IBLabel(text: buttonTitle, font: .semibold(.row), color: .white)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 14)
                    .background(
                        LinearGradient(
                            colors: [.blue, .blue.opacity(0.8)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 20))
            }
        }
        .frame(maxWidth: .infinity)
    }
}

struct BillingSubscriptionView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            headerView(
                icon: "creditcard.fill",
                title: "Billing & Subscription",
                subtitle: "Manage your payment methods and subscriptions"
            )
            
            currentPlanCard
            
            paymentMethodsCard
        }
        .padding(24)
        .background(Color.secondaryBg)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .shadow(color: .black.opacity(0.08), radius: 15, x: 0, y: 8)
    }
    
    @ViewBuilder
    private func headerView(icon: String, title: String, subtitle: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 10) {
                Image(systemName: icon)
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(.blue)
                IBLabel(text: title, font: .semibold(.subtitle))
            }
            IBLabel(text: subtitle, font: .regular(.note), color: .font)
        }
    }
    
    private var currentPlanCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            IBLabel(text: "Current Plan", font: .semibold(.row))
            
            HStack {
                IBLabel(text: "No active subscription", font: .regular(.description), color: .font)
                Spacer()
                Button("View Plans") {
                    // Action
                }
                .buttonStyle(.plain)
                .padding(.horizontal, 20)
                .padding(.vertical, 10)
                .background(Color.blue.opacity(0.1))
                .foregroundColor(.blue)
                .clipShape(RoundedRectangle(cornerRadius: 20))
            }
        }
        .padding(20)
        .background(Color(.systemGray6))
        .overlay (
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.gray.opacity(0.4), style: StrokeStyle(lineWidth: 1.5, dash: [8, 8]))
        )
        .cornerRadius(20)
    }
    
    private var paymentMethodsCard: some View {
        VStack(alignment: .center, spacing: 16) {
            Image(systemName: "creditcard")
                .font(.system(size: 40, weight: .medium))
                .foregroundColor(.gray)
            
            VStack(spacing: 6) {
                IBLabel (
                    text: "Payment method management",
                    font: .regular(.subtitle),
                    color: .font
                )
                IBLabel (
                    text: "Coming soon via Stripe's secure portal",
                    font: .regular(.caption),
                    color: .font.opacity(0.8)
                )
            }
            .multilineTextAlignment(.center)
        }
        .padding(28)
        .frame(maxWidth: .infinity)
        .background(Color(.systemGray6))
        .overlay (
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.gray.opacity(0.4), style: StrokeStyle(lineWidth: 1.5, dash: [8, 8]))
        )
        .cornerRadius(20)
    }
}

#Preview {
    LaunchDashboardView()
}

//struct LaunchDashboardView: View {
//
//    @State private var selectedTab: DasboardBillingTab = .overView
//
//    var body: some View {
//        ScrollView {
//            VStack(alignment: .leading, spacing: 20) {
//                // MARK: HEADER
//                VStack(alignment: .center, spacing: 12) {
//                    Image("bible") // replace with your asset name
//                        .resizable()
//                        .scaledToFill()
//                        .frame(width: 180, height: 180)
//                        .clipShape(RoundedRectangle(cornerRadius: 22))
//                        .shadow(color: .black.opacity(0.1), radius: 6, x: 0, y: 4)
//
//                    IBLabel (
//                        text: "Welcome to Faith AI",
//                        font: .bold(.largeHeadLine),
//                        color: .orange
//                    )
//
//                    IBLabel (
//                        text: "Your Complete Spiritual Companion",
//                        font: .semibold(.subtitle),
//                        color: .black
//                    )
//
//                    IBLabel (
//                        text: "One place for all your daily spiritual nourishment — explore Scripture with our Bible Reader, receive wisdom through AI-powered theological counsel, grow through Bible School courses, find encouragement with the Angel Counselor, and strengthen your faith through Bible Games. Everything you need to walk closer with Christ, all in one place.",
//                        font: .regular(.description),
//                        color: .font
//                    )
//                    .fixedSize(horizontal: false, vertical: true)
//
//                    IBLabel (
//                        text: "\"Your word is a lamp to my feet and a light to my path.\" — Psalm 119:105",
//                        font: .regular(.caption),
//                        color: .orange
//                    )
//                }
//                .padding(24)
//                .background (
//                    LinearGradient (
//                        colors: [Color(red: 1.0, green: 0.97, blue: 0.9),
//                                 Color(red: 1.0, green: 0.99, blue: 0.96)],
//                        startPoint: .topLeading,
//                        endPoint: .bottomTrailing
//                    )
//                )
//
//                // MARK: DASHBOARD
//                VStack(alignment: .leading, spacing: 16) {
//                    // Title + subtitle
//                    VStack(alignment: .leading, spacing: 4) {
//                        IBLabel(text: "Dashboard",
//                                font: .bold(.largeHeadLine),
//                                color: .black)
//
//                        IBLabel(text: "Manage your shekels, subscriptions, and billing",
//                                font: .regular(.description),
//                                color: .font)
//                    }
//
//                    // Info banner
//                    HStack(alignment: .top, spacing: 10) {
//                        Image(systemName: "bolt.fill")
//                            .font(.system(size: 16, weight: .semibold))
//                            .foregroundColor(.blue)
//                            .padding(.top, 2)
//
//                        VStack(alignment: .leading, spacing: 4) {
//                            IBLabel(text: "What are Shekels?",
//                                    font: .semibold(.description),
//                                    color: .black)
//
//                            IBLabel(
//                                text: "Shekels are the ancient biblical currency used throughout Faith AI. Just as shekels were used in Scripture for commerce and offerings, here they power your interactions with Faith AI, Bible Games, and more. Earn shekels through daily use, achievements, and purchases.",
//                                font: .regular(.caption),
//                                color: .font
//                            )
//                            .fixedSize(horizontal: false, vertical: true)
//                        }
//
//                        Spacer()
//                    }
//                    .padding(.horizontal, 14)
//                    .padding(.vertical, 12)
//                    .background (
//                        RoundedRectangle(cornerRadius: 12)
//                            .fill(Color.bg)
//                    )
//                    .overlay(
//                        RoundedRectangle(cornerRadius: 12)
//                            .stroke(Color.border)
//                    )
//                }
//
//                Picker("", selection: $selectedTab) {
//                    ForEach(DasboardBillingTab.allCases, id: \.self) { tab in
//                        Text(tab.rawValue).tag(tab)
//                    }
//                }
//                .pickerStyle(.segmented)
//
//                VStack(spacing: 20) {
//                    switch selectedTab {
//                    case .overView:
//                        shekelBalanceSection
//                        quickActionsSection
//                    case .history:
//                        PurchaseHistoryView()
//                    case .billing:
//                        BillingSubscriptionView()
//                    }
//                }
//                .padding(.top, 8)
//
//            }
//            .padding(.all, 16)
//        }
//    }
//
//    private var shekelBalanceSection: some View {
//        VStack(alignment: .leading, spacing: 20) {
//            // header
//            VStack(alignment: .leading, spacing: 4) {
//                HStack(spacing: 6) {
//                    Image(systemName: "bolt.fill")
//                        .foregroundColor(.blue)
//                    IBLabel(text: "Shekel Balance",
//                            font: .semibold(.subtitle),
//                            color: .black)
//                }
//                IBLabel(text: "Current available shekels across all sources",
//                        font: .regular(.caption),
//                        color: .font)
//            }
//
//            IBLabel(text: "total shekels",
//                    font: .regular(.subtitle),
//                    color: .black)
//
//            // 3 cards
//
//            ScrollView(.horizontal, showsIndicators: false) {
//                HStack(spacing: 16) {
//                    // Free Daily Actions
//                    VStack(alignment: .leading, spacing: 8) {
//                        HStack(spacing: 6) {
//                            Image(systemName: "gift")
//                            IBLabel(text: "Free Daily Actions",
//                                    font: .semibold(.description),
//                                    color: .black)
//                        }
//                        IBLabel(text: "/ 10",
//                                font: .regular(.caption),
//                                color: .font)
//                        ProgressView(value: 0, total: 10)
//                            .progressViewStyle(.linear)
//                        IBLabel(text: "Resets tomorrow",
//                                font: .regular(.caption),
//                                color: .font)
//                    }
//                    .padding(14)
//                    .frame(width: 220, height: 120, alignment: .leading)   // fixed size
//                    .background(RoundedRectangle(cornerRadius: 10).fill(Color.white))
//                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.border, lineWidth: 1))
//
//                    // Subscription Shekels
//                    VStack(alignment: .leading, spacing: 8) {
//                        HStack(spacing: 6) {
//                            Image(systemName: "creditcard")
//                            IBLabel(text: "Subscription Shekels",
//                                    font: .semibold(.description),
//                                    color: .black)
//                        }
//                        IBLabel(text: "No active subscription",
//                                font: .regular(.caption),
//                                color: .font)
//                        NavigationLink {
//                            ShekelsView()
//                        } label: {
//                            IBLabel(text: "Subscribe Now",
//                                    font: .semibold(.note),
//                                    color: .black)
//                            .padding(.horizontal, 10)
//                            .padding(.vertical, 6)
//                            .background(RoundedRectangle(cornerRadius: 6).fill(Color.white))
//                            .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color.border, lineWidth: 1))
//                        }
//                    }
//                    .padding(14)
//                    .frame(width: 220, height: 120, alignment: .leading)
//                    .background(RoundedRectangle(cornerRadius: 10).fill(Color.white))
//                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.border, lineWidth: 1))
//
//                    // Purchased Shekels
//                    VStack(alignment: .leading, spacing: 8) {
//                        HStack(spacing: 6) {
//                            Image(systemName: "cart")
//                            IBLabel(text: "Purchased Shekels",
//                                    font: .semibold(.description),
//                                    color: .black)
//                        }
//                    }
//                    .padding(14)
//                    .frame(width: 220, height: 120, alignment: .leading)
//                    .background(RoundedRectangle(cornerRadius: 10).fill(Color.white))
//                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.border, lineWidth: 1))
//                }
//            }        }
//    }
//
//    private var quickActionsSection: some View {
//        VStack(alignment: .leading, spacing: 16) {
//            IBLabel(text: "Quick Actions",
//                    font: .semibold(.subtitle),
//                    color: .black)
//
//            HStack(spacing: 12) {
//                NavigationLink {
//                    ShekelsView()
//                } label: {
//                    IBLabel(text: "View Pricing",
//                            font: .semibold(.description),
//                            color: .white)
//                    .padding(.horizontal, 18)
//                    .padding(.vertical, 8)
//                    .background(RoundedRectangle(cornerRadius: 8).fill(Color.blue))
//                }
//
//                NavigationLink {
//                    DashboardView()
//                } label: {
//                    IBLabel(text: "Start Chatting",
//                            font: .semibold(.description),
//                            color: .black)
//                    .padding(.horizontal, 18)
//                    .padding(.vertical, 8)
//                    .background(RoundedRectangle(cornerRadius: 8).fill(Color.white))
//                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.border, lineWidth: 1))
//                }
//
//                Spacer()
//            }
//        }
//    }
//}
//
//struct PurchaseHistoryView: View {
//    var body: some View {
//        VStack(alignment: .leading, spacing: 20) {
//            // Header
//            VStack(alignment: .leading, spacing: 4) {
//                HStack(spacing: 8) {
//                    Image(systemName: "calendar")
//                        .foregroundColor(.black)
//                    IBLabel(text: "Purchase History",
//                            font: .semibold(.subtitle),
//                            color: .black)
//                }
//
//                IBLabel(
//                    text: "View all your shekel purchases and subscriptions",
//                    font: .regular(.caption),
//                    color: .font
//                )
//            }
//
//            // Empty state
//            VStack(spacing: 12) {
//                Image(systemName: "cart")
//                    .font(.system(size: 32))
//                    .foregroundColor(.gray)
//
//                IBLabel(text: "No purchases yet",
//                        font: .regular(.description),
//                        color: .font)
//
//                IBLabel(
//                    text: "Get started by purchasing shekels or subscribing to a plan",
//                    font: .regular(.caption),
//                    color: .font
//                )
//
//                Button {
//                    // browse plans action
//                } label: {
//                    IBLabel(text: "Browse Plans",
//                            font: .semibold(.description),
//                            color: .white)
//                    .padding(.horizontal, 18)
//                    .padding(.vertical, 8)
//                    .background(
//                        RoundedRectangle(cornerRadius: 8)
//                            .fill(Color.blue)
//                    )
//                }
//            }
//            .frame(maxWidth: .infinity, minHeight: 220)
//        }
//        .padding(16)
//        .background (
//            RoundedRectangle(cornerRadius: 12)
//                .fill(Color.bg)
//        )
//    }
//}
//
//struct BillingSubscriptionView: View {
//    var body: some View {
//        VStack(alignment: .leading, spacing: 20) {
//            // Header
//            VStack(alignment: .leading, spacing: 4) {
//                HStack(spacing: 8) {
//                    Image(systemName: "creditcard")
//                        .foregroundColor(.black)
//                    IBLabel(text: "Billing & Subscription",
//                            font: .semibold(.subtitle),
//                            color: .black)
//                }
//
//                IBLabel(
//                    text: "Manage your payment methods and subscriptions",
//                    font: .regular(.caption),
//                    color: .font
//                )
//            }
//
//            // Current plan
//            VStack(alignment: .leading, spacing: 8) {
//                IBLabel(text: "Current Plan",
//                        font: .semibold(.description),
//                        color: .black)
//
//                HStack {
//                    IBLabel(text: "No active subscription",
//                            font: .regular(.description),
//                            color: .font)
//
//                    Spacer()
//
//                    Button {
//                        // open plans
//                    } label: {
//                        IBLabel(text: "View Plans",
//                                font: .semibold(.description),
//                                color: .white)
//                        .padding(.horizontal, 18)
//                        .padding(.vertical, 8)
//                        .background(
//                            RoundedRectangle(cornerRadius: 8)
//                                .fill(Color.blue)
//                        )
//                    }
//                }
//                .padding(.vertical, 16)
//                .padding(.horizontal, 16)
//                .background(
//                    RoundedRectangle(cornerRadius: 10)
//                        .fill(Color.white)
//                )
//                .overlay(
//                    RoundedRectangle(cornerRadius: 10)
//                        .stroke(Color.border, lineWidth: 1)
//                )
//            }
//
//            // Payment methods
//            VStack(alignment: .leading, spacing: 8) {
//                IBLabel(text: "Payment Methods",
//                        font: .semibold(.description),
//                        color: .black)
//
//                ZStack {
//                    RoundedRectangle(cornerRadius: 10)
//                        .fill(Color.white)
//                    RoundedRectangle(cornerRadius: 10)
//                        .stroke(Color.border, style: StrokeStyle(lineWidth: 1, dash: [4, 4]))
//
//                    VStack(spacing: 8) {
//                        Image(systemName: "creditcard")
//                            .font(.system(size: 24))
//                            .foregroundColor(.gray)
//
//                        IBLabel(text: "Payment method management coming soon",
//                                font: .regular(.description),
//                                color: .font)
//
//                        IBLabel(
//                            text: "You'll be able to manage your payment methods through Stripe's secure portal",
//                            font: .regular(.caption),
//                            color: .font
//                        )
//                    }
//                    .multilineTextAlignment(.center)
//                    .padding(.horizontal, 24)
//                }
//                .frame(height: 140)
//            }
//        }
//        .padding(16)
//        .background (
//            RoundedRectangle(cornerRadius: 12)
//                .fill(Color.bg)
//        )
//    }
//}

