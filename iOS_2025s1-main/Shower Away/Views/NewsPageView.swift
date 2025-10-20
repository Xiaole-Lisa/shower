import SwiftUI
import WebKit

struct NewsPageView: UIViewRepresentable {
    let url: URL
    @Binding var isContentLoaded: Bool
    let webView: WKWebView
    
    func makeUIView(context: Context) -> WKWebView {
        webView.navigationDelegate = context.coordinator
        webView.uiDelegate = context.coordinator
        webView.isHidden = true // Initially hide the webview until the content is ready

        // Load the page with default cache policy
        let request = URLRequest(url: url, cachePolicy: .useProtocolCachePolicy, timeoutInterval: 20.0)
        webView.load(request)

        return webView
    }
    
    func updateUIView(_ uiView: WKWebView, context: Context) {
        // No updates needed for now
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, WKNavigationDelegate, WKUIDelegate {
        var parent: NewsPageView
        
        init(_ parent: NewsPageView) {
            self.parent = parent
        }
        
        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            // Inject JavaScript to remove header and footer elements
            let jsCode = """
            (function() {
                var header = document.getElementById('ws-block-header-SvqemCUX');
                if (header) header.style.display = 'none';
                var footer = document.getElementById('ws-block-footer-McERumb1');
                if (footer) footer.style.display = 'none';
            })();
            """
            
            webView.evaluateJavaScript(jsCode) { [weak self] (result, error) in
                if let error = error {
                    print("JavaScript 执行错误: \(error.localizedDescription)")
                } else {
                    // Once JavaScript is executed, mark content as loaded and show the webview
                    DispatchQueue.main.async {
                        webView.isHidden = false // Show the webview after JavaScript is injected
                        self?.parent.isContentLoaded = true
                    }
                }
            }
        }
        
        // Handle link clicks
        func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            if let url = navigationAction.request.url, navigationAction.navigationType == .linkActivated {
                // Open external links in the browser
                if url.host != "showeraway.com" {
                    UIApplication.shared.open(url)
                    decisionHandler(.cancel)
                    return
                }
            }
            decisionHandler(.allow)
        }
    }
}

struct NewsPageContainerView: View {
    @State private var isContentLoaded = false
    @State private var isRefreshing = false // Track whether the page is refreshing
    private let webView = WKWebView() // Keep a reference to WKWebView
    let url = URL(string: "https://showeraway.com/news/")!
    
    var body: some View {
        ZStack {
            // Always display NewsPageView
            NewsPageView(url: url, isContentLoaded: $isContentLoaded, webView: webView)
                .edgesIgnoringSafeArea(.all)
                .blur(radius: isRefreshing ? 10 : 0) // Blur the web view when refreshing
            
            // Show loading view until content is loaded
            if !isContentLoaded || isRefreshing {
                CustomLoadingView()
                    .transition(.opacity)
            }
            
            // Refresh Button
            VStack {
                HStack {
                    Spacer()
                    Button(action: {
                        refreshPage()
                    }) {
                        Image(systemName: "arrow.clockwise")
                            .padding()
                            .background(Color.white.opacity(0.8))
                            .clipShape(Circle())
                            .shadow(radius: 5)
                    }
                    .padding()
                }
                Spacer()
            }
        }
    }
    
    private func refreshPage() {
        isRefreshing = true
        isContentLoaded = false

        // Reload the page with ignoring cache policy
        let request = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 20.0)
        webView.load(request)
        
        // Reset the refresh state once the JavaScript is re-injected
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            self.isRefreshing = false
        }
    }
}

struct CustomLoadingView: View {
    @State private var rotationAngle: Double = 0.0
    
    var body: some View {
        VStack {
            Image("Refresh_icon")
                .resizable()
                .frame(width: 100, height: 100)
                .rotationEffect(.degrees(rotationAngle))
                .onAppear {
                    withAnimation(Animation.linear(duration: 2.0).repeatForever(autoreverses: false)) {
                        rotationAngle = 360.0
                    }
                }
            Text("Loading...")
                .font(.headline)
                .padding(.top, 10)
        }
        .padding()
        .background(Color(.systemBackground).opacity(0.8))
        .cornerRadius(15)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        NewsPageContainerView()
            .previewDevice("iPhone 14")
    }
}
