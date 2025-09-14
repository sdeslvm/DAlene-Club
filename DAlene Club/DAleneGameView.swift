import Foundation
import SwiftUI

struct DAleneEntryScreen: View {
    @StateObject private var loader: DAleneWebLoader

    init(loader: DAleneWebLoader) {
        _loader = StateObject(wrappedValue: loader)
    }

    var body: some View {
        ZStack {
            DAleneWebViewBox(loader: loader)
                .opacity(loader.state == .finished ? 1 : 0.5)
            switch loader.state {
            case .progressing(let percent):
                DAleneProgressIndicator(value: percent)
            case .failure(let err):
                DAleneErrorIndicator(err: err)  // err теперь String
            case .noConnection:
                DAleneOfflineIndicator()
            default:
                EmptyView()
            }
        }
    }
}

private struct DAleneProgressIndicator: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            DAleneLoadingOverlay(progress: value)
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.black)
        }
    }
}

private struct DAleneErrorIndicator: View {
    let err: String  // было Error, стало String
    var body: some View {
        Text("Ошибка: \(err)").foregroundColor(.red)
    }
}

private struct DAleneOfflineIndicator: View {
    var body: some View {
        Text("Нет соединения").foregroundColor(.gray)
    }
}
