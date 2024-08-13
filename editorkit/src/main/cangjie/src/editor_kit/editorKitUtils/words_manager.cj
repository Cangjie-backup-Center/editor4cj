/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.editor_kit.editorKitUtils

internal import std.collection.HashMap
internal import std.regex.Regex
internal import std.regex.MatchData

public class WordsManager {
    // 可以单独字符[a-zA-Z0-9_]，若有连字符-，必须在[a-zA-Z0-9_]内容中间
    private var WORDS_REGEX = "\\w((\\w|-)*(\\w))?"
    private var wordsPattern = Regex(WORDS_REGEX)
    private var lineMap = HashMap<Int64, ArrayList<String>>()

    public init() {}

    // 获取所有token时，没有固定顺序
    public func getFilter(suffix:String) : HashSet<String> {
        var suggestions = HashSet<String>()
        for(lineTokens in lineMap.values()) {
            for(token in lineTokens) {
                if(token.toAsciiLower().startsWith(suffix.toAsciiLower())
                        && token.toAsciiLower() != suffix.toAsciiLower()) {
                    suggestions.put(token)
                }
            }
        }
        return suggestions
    }

    // 全量文本处理，更新lineMap
    public func processAllLines(lines: ArrayList<LineInfo>) {
        lineMap.clear()
        for (line in 0..=lines.size-1) {
            processLine(line, lines[line].getValue())
        }
    }

    // 单行增量解析，更新lineMap中变更行信息
    public func processLine(lineNumber: Int64, lineText: String) {
        if(lineMap.contains(lineNumber)) {
            lineMap[lineNumber].clear()
        }
        var matcher = wordsPattern.matcher(lineText)
        var matchList = matcher.findAll()??Array<MatchData>()
        for(token in matchList) {
            if(lineMap.contains(lineNumber)) {
                lineMap[lineNumber].append(token.matchStr())
            } else {
                lineMap[lineNumber] = ArrayList<String>()
                lineMap[lineNumber].append(token.matchStr())
            }
        }
    }
}