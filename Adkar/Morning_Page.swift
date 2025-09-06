import SwiftUI

struct Morning_Page: View {
    @State private var isOpen = false

    var body: some View {
        ZStack {
            // Background
            Color("BackgroundColor")
                .ignoresSafeArea()

            // Side Menu Background (visible only when SideMenu is open)
            if isOpen {
                Color("SideMenuBackgroundColor") // Use a different color for the SideMenu background
                    .ignoresSafeArea()
                    .transition(.opacity) // Smooth fade-in/fade-out transition
                    .zIndex(0) // Place it below the SideMenu but above the original background
            }

            // Side Menu
            SideMenu(isOpen: $isOpen) // Pass the isOpen binding to SideMenu
                .opacity(isOpen ? 1 : 0)
                .offset(x: isOpen ? 0 : -300) // Slide in from the left
                .animation(.spring(response: 0.3, dampingFraction: 0.9), value: isOpen) // Smooth animation
                .zIndex(1) // Ensure the SideMenu is above the background

            // Main Content
            ZStack {
                VStack {
                    Spacer()
                    Image("TopDesignMainPage")
                        .frame(width: 50, height: 50)
                        .position(x: 193, y: 70)
                    Image("TopDesignMainPage2")
                        .frame(width: 50, height: 50)
                        .position(x: 349, y: -319)
                }

                // List Logo (conditionally rendered)
                if !isOpen {
                    VStack {
                        Image("List")
                            .frame(width: 50, height: 50)
                            .position(x: 50, y: 50)
                            .onTapGesture {
                                withAnimation(.spring(response: 0.3, dampingFraction: 0.9)) {
                                    isOpen.toggle()
                                }
                            }
                    }
                }

                ZStack {
                    Text("أذكار الصباح")
                        .font(.system(size: 50, weight: .light))
                        .foregroundColor(.black.opacity(0.8))
                        .padding(.bottom, 570)
                        .padding(.leading, 70)
                }

                Spacer(minLength: 10)

                // Content Card
                ZStack {
                    RoundedRectangle(cornerRadius: 25)
                        .fill(Color("ShadowCard"))
                        .frame(width: 270, height: 370)
                        .offset(x: 35, y: 0)
                        .blur(radius: 2)

                    RoundedRectangle(cornerRadius: 25)
                        .fill(Color("ShadowCard"))
                        .frame(width: 270, height: 370)
                        .offset(x: -35, y: 0)
                        .blur(radius: 2)

                    RoundedRectangle(cornerRadius: 25)
                        .fill(Color("Card"))
                        .frame(width: 270, height: 390)
                        .shadow(color: Color.black.opacity(0.7), radius: 10, x: 0, y: 5)

                    VStack(spacing: 20) {
                        Text("‘ 1 ’")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)

                        Text("""
                            الله لا إله إلا هو الحي القيوم
                            لا تأخذه سنة ولا نوم له ما في
                            السماوات وما في الأرض من ذا الذي
                            يشفع عنده إلا بإذنه يعلم ما بين
                            أيديهم وما خلفهم ولا يحيطون بشيء
                            من علمه إلا بما شاء وسع كرسيه
                            السماوات والأرض ولا يؤده
                            حفظهما وهو العلي العظيم
                            """)
                            .font(.body)
                            .foregroundColor(.white)
                            .multilineTextAlignment(.trailing)
                            .lineSpacing(8)
                            .padding()
                    }
                    .frame(width: 300, height: 380)
                }

                Spacer(minLength: 20)

                Button(action: {
                    print("Enter button tapped")
                }) {
                    HStack {
                        Image(systemName: "arrow.left")
                            .font(.system(size: 20))
                        Text("Swipe")
                    }
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(.brown)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 50)
                            .fill(Color(.white))
                            .shadow(color: Color.brown.opacity(1), radius: 20, x: 0, y: 4)
                    )
                }
                .frame(width: 150)
                .padding(.top, 630)
            }
            .rotation3DEffect(.degrees(isOpen ? 30 : 0), axis: (x: 0, y: -1, z: 0))
            .offset(x: isOpen ? 265 : 0)  // Moves the entire page content
            .scaleEffect(isOpen ? 0.9 : 1)  // Scale effect for smooth transition
            .ignoresSafeArea() // Ignores safe area for full-screen effect
        }
    }
}

#Preview {
    Morning_Page()
}
