import SwiftUI

struct AppColors {
    static let background = Color(red: 0.01, green: 0.012, blue: 0.025)

    static let purple = Color(red: 0.38, green: 0.05, blue: 0.78)
    static let purpleLight = Color(red: 0.62, green: 0.18, blue: 0.95)
    static let pink = Color(red: 1.0, green: 0.18, blue: 0.55)
    static let green = Color(red: 0.18, green: 0.9, blue: 0.48)

    static let cyan = Color.cyan
    static let yellow = Color.yellow
}

struct StatusItem: Identifiable {
    let id = UUID()
    let name: String
    let image: String
    let borderColor: Color
    let isOnline: Bool
    let isMine: Bool
}

struct ActivityItem: Identifiable {
    let id = UUID()
    let name: String
    let message: String
    let time: String
    let image: String
    let preview: String
    let badge: String?
    let badgeText: String?
    let userColor: Color
}

struct HomeView: View {

    @State private var pulse = false
    @State private var selectedTab = 0

    private let statuses: [StatusItem] = [
        .init(name: "Tu estado", image: "avatar1", borderColor: AppColors.purpleLight, isOnline: false, isMine: true),
        .init(name: "Valentina", image: "avatar2", borderColor: AppColors.pink, isOnline: true, isMine: false),
        .init(name: "Sebas", image: "avatar3", borderColor: AppColors.cyan, isOnline: true, isMine: false),
        .init(name: "Luna", image: "avatar4", borderColor: AppColors.yellow, isOnline: true, isMine: false)
    ]

    private let activities: [ActivityItem] = [
        .init(
            name: "María te escribió",
            message: "¿Nos vemos hoy? 👀",
            time: "2 min",
            image: "avatar6",
            preview: "avatar6",
            badge: "message.fill",
            badgeText: nil,
            userColor: AppColors.pink
        ),
        .init(
            name: "Sebas está en vivo",
            message: "En su sala \"Charlando un rato\"",
            time: "5 min",
            image: "avatar3",
            preview: "live1",
            badge: nil,
            badgeText: "LIVE",
            userColor: AppColors.cyan
        ),
        .init(
            name: "Carlos respondió tu estado",
            message: "Está buenísimo 🔥",
            time: "18 min",
            image: "avatar5",
            preview: "story1",
            badge: "heart.fill",
            badgeText: nil,
            userColor: AppColors.purpleLight
        )
    ]

    var body: some View {

        GeometryReader { geo in

            let width = geo.size.width
            let height = geo.size.height
            let bottomSafe = geo.safeAreaInsets.bottom

            let scale = min(max(width / 393, 0.82), 1.08)

            let horizontal: CGFloat = 24
            let contentWidth = width - (horizontal * 2)

            let tabHeight = 54 * scale
            let tabLift = max(bottomSafe, 34) + 42
            let scrollBottomPadding = tabHeight + tabLift + 34

            ZStack {

                background

                Group {

                    if selectedTab == 0 {

                        ScrollView(showsIndicators: false) {

                            VStack(spacing: 24 * scale) {

                                header(scale: scale)

                                statusesSection(
                                    scale: scale,
                                    contentWidth: contentWidth
                                )

                                activitySection(
                                    scale: scale,
                                    contentWidth: contentWidth
                                )
                            }
                            .padding(.horizontal, horizontal)
                            .frame(maxWidth: .infinity)
                            .padding(.top, max(18, height * 0.025))
                            .padding(.bottom, scrollBottomPadding)

                        }

                    } else if selectedTab == 1 {

                        ChatsView()

                    } else if selectedTab == 2 {

                        LiveView()

                    } else if selectedTab == 3 {

                        Discover()

                    } else if selectedTab == 4 {

                        Profile()
                    }
                }
            }
            .overlay(alignment: .bottom) {

                tabBar(scale: scale)
                    .padding(.horizontal, 22)
                    .padding(.bottom, tabLift)
            }
            .ignoresSafeArea(.keyboard)
        }
    }

    // MARK: BACKGROUND

    private var background: some View {

        ZStack {

            Image("background")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()

            LinearGradient(
                colors: [
                    Color.black.opacity(0.52),
                    Color.black.opacity(0.44),
                    Color.black.opacity(0.72)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            Circle()
                .fill(AppColors.purple.opacity(0.16))
                .frame(width: 440, height: 440)
                .blur(radius: 100)
                .offset(y: -270)

            Circle()
                .fill(AppColors.purpleLight.opacity(0.08))
                .frame(width: 260, height: 260)
                .blur(radius: 78)
                .offset(x: 145, y: -125)
        }
    }

    // MARK: HEADER

    private func header(scale: CGFloat) -> some View {

        let avatarSize = 78 * scale
        let onlineSize = 18 * scale

        return HStack(alignment: .center, spacing: 14 * scale) {

            ZStack(alignment: .bottomTrailing) {

                Image("avatar1")
                    .resizable()
                    .scaledToFill()
                    .frame(width: avatarSize, height: avatarSize)
                    .clipShape(Circle())
                    .overlay(
                        Circle()
                            .stroke(
                                LinearGradient(
                                    colors: [
                                        AppColors.purpleLight,
                                        AppColors.purple
                                    ],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 3.5 * scale
                            )
                    )
                    .shadow(
                        color: AppColors.purple.opacity(0.58),
                        radius: 12 * scale
                    )

                Circle()
                    .fill(AppColors.green)
                    .frame(width: onlineSize, height: onlineSize)
                    .overlay(
                        Circle()
                            .stroke(
                                AppColors.background,
                                lineWidth: 2.6 * scale
                            )
                    )
                    .shadow(
                        color: AppColors.green.opacity(0.70),
                        radius: 8
                    )
                    .offset(x: 2, y: 1)
            }

            VStack(alignment: .leading, spacing: 4 * scale) {

                HStack(spacing: 5 * scale) {

                    Text("¡Hola,")
                        .foregroundColor(.white)

                    Text("Andrea!")
                        .foregroundColor(AppColors.purpleLight)

                    Text("👋")
                }
                .font(.system(size: 22 * scale, weight: .bold))
                .lineLimit(1)
                .minimumScaleFactor(0.85)

                Text("Lista para conectar hoy ✨")
                    .font(.system(size: 13.5 * scale, weight: .medium))
                    .foregroundColor(.white.opacity(0.84))
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)
            }

            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .offset(x: -6 * scale)
    }

    // MARK: ESTADOS

    private func statusesSection(
        scale: CGFloat,
        contentWidth: CGFloat
    ) -> some View {

        VStack(alignment: .leading, spacing: 12 * scale) {

            sectionHeader(
                title: "Estados",
                action: "Ver todos",
                scale: scale
            )

            ScrollView(.horizontal, showsIndicators: false) {

                HStack(spacing: 16 * scale) {

                    ForEach(statuses) { item in

                        statusBubble(item, scale: scale)
                    }
                }
                .padding(.vertical, 8 * scale)
            }
        }
        .frame(width: contentWidth)
    }

    private func statusBubble(
        _ item: StatusItem,
        scale: CGFloat
    ) -> some View {

        let imageSize = 60 * scale
        let itemWidth = 76 * scale

        return VStack(spacing: 7 * scale) {

            ZStack(alignment: .bottomTrailing) {

                Image(item.image)
                    .resizable()
                    .scaledToFill()
                    .frame(width: imageSize, height: imageSize)
                    .clipShape(Circle())
                    .overlay(
                        Circle()
                            .stroke(
                                item.borderColor,
                                lineWidth: 3 * scale
                            )
                    )
                    .shadow(
                        color: item.borderColor.opacity(0.52),
                        radius: 8 * scale
                    )

                if item.isMine {

                    Circle()
                        .fill(AppColors.purple)
                        .frame(width: 27 * scale, height: 27 * scale)
                        .overlay(
                            Image(systemName: "plus")
                                .font(.system(size: 16 * scale, weight: .bold))
                                .foregroundColor(.white)
                        )
                        .offset(x: 6 * scale, y: 4 * scale)

                } else if item.isOnline {

                    Circle()
                        .fill(AppColors.green)
                        .frame(width: 17 * scale, height: 17 * scale)
                        .overlay(
                            Circle()
                                .stroke(
                                    AppColors.background,
                                    lineWidth: 2.6 * scale
                                )
                        )
                        .offset(x: 4 * scale, y: 3 * scale)
                }
            }

            Text(item.name)
                .font(.system(size: 13.5 * scale, weight: .medium))
                .foregroundColor(.white.opacity(0.95))
                .lineLimit(1)
        }
        .frame(width: itemWidth)
    }

    // MARK: ACTIVIDAD

    private func activitySection(
        scale: CGFloat,
        contentWidth: CGFloat
    ) -> some View {

        VStack(alignment: .leading, spacing: 12 * scale) {

            sectionHeader(
                title: "Actividad",
                action: "Ver todas",
                scale: scale
            )

            VStack(spacing: 12 * scale) {

                ForEach(activities) { item in

                    activityRow(
                        item,
                        scale: scale,
                        contentWidth: contentWidth
                    )
                }
            }
        }
        .frame(width: contentWidth)
    }

    private func activityRow(
        _ item: ActivityItem,
        scale: CGFloat,
        contentWidth: CGFloat
    ) -> some View {

        let avatarSize = 54 * scale
        let previewSize = 48 * scale
        let rowHeight = 84 * scale

        return HStack(spacing: 12 * scale) {

            ZStack(alignment: .bottomTrailing) {

                Image(item.image)
                    .resizable()
                    .scaledToFill()
                    .frame(width: avatarSize, height: avatarSize)
                    .clipShape(Circle())
                    .overlay(
                        Circle()
                            .stroke(
                                item.userColor,
                                lineWidth: 2.8 * scale
                            )
                    )
                    .shadow(
                        color: item.userColor.opacity(0.62),
                        radius: 8 * scale
                    )

                if let badgeText = item.badgeText {

                    Text(badgeText)
                        .font(.system(size: 9 * scale, weight: .bold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 6 * scale)
                        .padding(.vertical, 3 * scale)
                        .background(item.userColor)
                        .clipShape(Capsule())
                        .offset(x: 7 * scale, y: 4 * scale)

                } else if let badge = item.badge {

                    Circle()
                        .fill(item.userColor)
                        .frame(width: 23 * scale, height: 23 * scale)
                        .overlay(
                            Image(systemName: badge)
                                .font(.system(size: 11 * scale, weight: .bold))
                                .foregroundColor(.white)
                        )
                        .offset(x: 5 * scale, y: 4 * scale)
                }
            }

            VStack(alignment: .leading, spacing: 4 * scale) {

                Text(item.name)
                    .font(.system(size: 16.5 * scale, weight: .medium))
                    .foregroundColor(.white)
                    .lineLimit(2)

                Text(item.message)
                    .font(.system(size: 13.5 * scale))
                    .foregroundColor(.white.opacity(0.72))
                    .lineLimit(2)
            }

            Spacer(minLength: 4)

            VStack(alignment: .trailing, spacing: 10 * scale) {

                Text(item.time)
                    .font(.system(size: 12.5 * scale))
                    .foregroundColor(.white.opacity(0.66))

                Circle()
                    .fill(item.userColor)
                    .frame(width: 8 * scale, height: 8 * scale)
            }

            Image(item.preview)
                .resizable()
                .scaledToFill()
                .frame(width: previewSize, height: previewSize)
                .clipShape(
                    RoundedRectangle(cornerRadius: 12 * scale)
                )
        }
        .padding(.horizontal, 16 * scale)
        .frame(width: contentWidth, height: rowHeight)
        .background(
            RoundedRectangle(cornerRadius: 24 * scale)
                .fill(
                    LinearGradient(
                        colors: [
                            item.userColor.opacity(0.15),
                            Color.black.opacity(0.30),
                            item.userColor.opacity(0.06)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
    }

    // MARK: SECTION HEADER

    private func sectionHeader(
        title: String,
        action: String,
        scale: CGFloat
    ) -> some View {

        HStack {

            Text(title)
                .font(.system(size: 23 * scale, weight: .bold))
                .foregroundColor(.white)

            Spacer()

            HStack(spacing: 6 * scale) {

                Text(action)
                    .font(.system(size: 16 * scale, weight: .semibold))

                Image(systemName: "chevron.right")
                    .font(.system(size: 15 * scale, weight: .bold))
            }
            .foregroundColor(AppColors.purpleLight.opacity(0.92))
        }
    }

    // MARK: TABBAR

    private func tabBar(scale: CGFloat) -> some View {

        HStack(spacing: 0) {

            tabItem("house", "Inicio", selectedTab == 0, scale: scale)
                .onTapGesture { selectedTab = 0 }

            Spacer(minLength: 1)

            tabItem("bubble.left.and.bubble.right", "Chats", selectedTab == 1, scale: scale)
                .onTapGesture { selectedTab = 1 }

            Spacer(minLength: 1)

            tabItem("dot.radiowaves.left.and.right", "En vivo", selectedTab == 2, scale: scale)
                .onTapGesture { selectedTab = 2 }

            Spacer(minLength: 1)

            tabItem("sparkles", "Descubre", selectedTab == 3, scale: scale)
                .onTapGesture { selectedTab = 3 }

            Spacer(minLength: 1)

            tabItem("person", "Perfil", selectedTab == 4, scale: scale)
                .onTapGesture { selectedTab = 4 }
        }
        .padding(.horizontal, 12 * scale)
        .frame(height: 54 * scale)
        .background(
            RoundedRectangle(cornerRadius: 24 * scale)
                .fill(
                    Color(red: 0.03, green: 0.03, blue: 0.055)
                        .opacity(0.92)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 24 * scale)
                        .stroke(
                            AppColors.purpleLight.opacity(0.24),
                            lineWidth: 1
                        )
                )
                .shadow(
                    color: AppColors.purple.opacity(0.22),
                    radius: 12 * scale
                )
        )
    }

    private func tabItem(
        _ icon: String,
        _ title: String,
        _ selected: Bool,
        scale: CGFloat
    ) -> some View {

        VStack(spacing: 2.5 * scale) {

            Image(systemName: icon)
                .font(.system(size: 18 * scale, weight: .medium))
                .foregroundColor(
                    selected
                    ? AppColors.purpleLight
                    : .white.opacity(0.70)
                )

            Text(title)
                .font(.system(size: 9.5 * scale, weight: .medium))
                .foregroundColor(
                    selected
                    ? AppColors.purpleLight
                    : .white.opacity(0.70)
                )
                .lineLimit(1)

            Circle()
                .fill(selected ? AppColors.purple : .clear)
                .frame(width: 5.5 * scale, height: 5.5 * scale)
        }
        .frame(width: 43 * scale, height: 48 * scale)
    }
}

#Preview {
    HomeView()
}
