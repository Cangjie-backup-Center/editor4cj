/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.editor_kit.widget

internal import editorkit.editor_kit.editorKitUtils.SuggestionProvider
internal import editorkit.editor_kit.editorKitUtils.LineInfo
internal import std.collection.HashSet

public class AutoCompletePlugin {
    private var languageName: String
    private var provider: SuggestionProvider

    public init() {
        this.languageName = "c"
        this.provider = SuggestionProvider()
    }

    private func isLanguageChanged(languageName: String): Bool {
        if (this.languageName != languageName) {
            this.languageName = languageName
            return true
        }
        return false
    }

    public func autoComplete(valid: Bool, runeArray: Array<Rune>, languageName: String, lineStart: Int64, lineEnd: Int64,
                             suffix: String, lines: ArrayList<LineInfo>, lineNumber: Int64): HashSet<String> {
        var completeLists = HashSet<String>()

        // 全量或增量更新lineMap
        if(isLanguageChanged(languageName) || lineEnd- lineStart == runeArray.size) {
            provider.processAllLines(lines)
        } else {
            provider.processLine(lineNumber, lines[lineNumber].getValue())
        }

        if(valid) {
            //进行补全项过滤
            completeLists = provider.getFilter(suffix)
        }
        return completeLists
    }
}