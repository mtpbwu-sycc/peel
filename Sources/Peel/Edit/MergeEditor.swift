import PDFKit
import SwiftUI

/// 合并为 PDF：调整顺序（拖动或上下移）、起文件名、选页面尺寸
struct MergeEditor: View {
    let done: () -> Void

    @State private var items: [URL]
    @State private var selection: URL?
    @State private var name = t("合并", "Merged")
    @State private var uniformA4 = true
    @State private var thumbs: [URL: NSImage] = [:]
    @State private var pages: [URL: Int] = [:]

    init(files: [URL], done: @escaping () -> Void) {
        self.done = done
        // 默认按文件名排序（和访达一致），用户再自己调整
        _items = State(initialValue: files.sorted {
            $0.lastPathComponent.localizedStandardCompare($1.lastPathComponent) == .orderedAscending
        })
    }

    private var cleanName: String {
        var n = name.trimmingCharacters(in: .whitespacesAndNewlines)
        if n.lowercased().hasSuffix(".pdf") { n = String(n.dropLast(4)) }
        return n.replacingOccurrences(of: "/", with: "-").replacingOccurrences(of: ":", with: "-")
    }

    private var totalPages: Int { items.reduce(0) { $0 + (pages[$1] ?? 1) } }

    var body: some View {
        EditorFrame(applyTitle: t("合并", "Merge"), canApply: !cleanName.isEmpty && items.count >= 2,
                    note: t("共 \(items.count) 个文件 · \(totalPages) 页", "\(items.count) files · \(totalPages) pages"),
                    onApply: apply, done: done) {
            VStack(alignment: .leading, spacing: 14) {
                HStack {
                    Text(t("顺序", "Order")).font(.headline)
                    Text(t("拖动调整，或选中后用右边的按钮", "Drag to reorder, or select and use the buttons"))
                        .font(.callout).foregroundStyle(.secondary)
                    Spacer()
                    Button { move(-1) } label: { Image(systemName: "arrow.up") }
                        .disabled(!canMove(-1)).help(t("上移", "Move up"))
                    Button { move(1) } label: { Image(systemName: "arrow.down") }
                        .disabled(!canMove(1)).help(t("下移", "Move down"))
                }
                List(selection: $selection) {
                    ForEach(Array(items.enumerated()), id: \.element) { i, url in
                        row(i, url).tag(url)
                    }
                    .onMove { from, to in items.move(fromOffsets: from, toOffset: to) }
                }
                .listStyle(.bordered(alternatesRowBackgrounds: true))

                HStack(spacing: 8) {
                    Text(t("文件名", "File name")).font(.headline)
                    TextField("", text: $name).textFieldStyle(.roundedBorder)
                    Text(".pdf").foregroundStyle(.secondary)
                }
                HStack(spacing: 8) {
                    Text(t("页面尺寸", "Page size")).font(.headline)
                    Picker("", selection: $uniformA4) {
                        Text(t("统一为 A4（推荐）", "All A4 (recommended)")).tag(true)
                        Text(t("保持原尺寸", "Keep original sizes")).tag(false)
                    }
                    .pickerStyle(.segmented)
                    .labelsHidden()
                    .fixedSize()
                    Spacer()
                }
                Text(uniformA4
                     ? t("每一页都等比缩放、居中放到 A4 上，横向的内容用横向 A4，看起来大小一致。",
                         "Every page is scaled to fit an A4 page (landscape content gets landscape A4), so all pages look the same size.")
                     : t("每一页保持原来的尺寸，图片最长边不超过 A4。",
                         "Pages keep their own size; images are capped at A4."))
                    .font(.callout).foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(20)
        }
        .onAppear(perform: loadInfo)
    }

    private func row(_ i: Int, _ url: URL) -> some View {
        HStack(spacing: 10) {
            Text("\(i + 1)").monospacedDigit().foregroundStyle(.secondary).frame(width: 22, alignment: .trailing)
            Group {
                if let img = thumbs[url] {
                    Image(nsImage: img).resizable().aspectRatio(contentMode: .fit)
                } else {
                    Image(nsImage: NSWorkspace.shared.icon(forFile: url.path)).resizable()
                }
            }
            .frame(width: 34, height: 34)
            .shadow(color: .black.opacity(0.15), radius: 1, y: 0.5)
            VStack(alignment: .leading, spacing: 2) {
                Text(url.lastPathComponent).lineLimit(1).truncationMode(.middle)
                Text(FileKind.of(url) == .pdf ? t("\(pages[url] ?? 1) 页", "\(pages[url] ?? 1) pages") : t("图片", "Image"))
                    .font(.caption).foregroundStyle(.secondary)
            }
            Spacer()
        }
        .padding(.vertical, 2)
    }

    private func canMove(_ d: Int) -> Bool {
        guard let sel = selection, let i = items.firstIndex(of: sel) else { return false }
        return items.indices.contains(i + d)
    }

    private func move(_ d: Int) {
        guard let sel = selection, let i = items.firstIndex(of: sel), items.indices.contains(i + d) else { return }
        items.swapAt(i, i + d)
    }

    /// 缩略图和页数在后台读，读完再显示
    private func loadInfo() {
        let files = items
        DispatchQueue.global(qos: .userInitiated).async {
            var t: [URL: NSImage] = [:], p: [URL: Int] = [:]
            for url in files {
                if FileKind.of(url) == .pdf, let doc = PDFDocument(url: url) {
                    p[url] = doc.pageCount
                    if let page = doc.page(at: 0) { t[url] = page.thumbnail(of: NSSize(width: 68, height: 68), for: .cropBox) }
                } else if let cg = try? ImageEngine.load(url, maxPixel: 96) {
                    t[url] = NSImage(cgImage: cg, size: NSSize(width: cg.width, height: cg.height))
                }
            }
            DispatchQueue.main.async { thumbs = t; pages = p }
        }
    }

    private func apply() {
        let files = items, a4 = uniformA4
        let dst = Output.unique(files[0].deletingLastPathComponent().appendingPathComponent(cleanName).appendingPathExtension("pdf"))
        ActionRunner.runJob(LText("合并为 PDF", "Merge to PDF")) {
            try PDFEngine.combine(files, to: dst, uniformA4: a4)
            return [dst]
        }
    }
}
