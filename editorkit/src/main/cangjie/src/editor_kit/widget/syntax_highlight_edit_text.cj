/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.editor_kit.widget

internal import editorkit.editor_kit.utils.ColorScheme
internal import editorkit.editor_kit.utils.DARCULA
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenColorInfo
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.common.isIntersection
internal import editorkit.language_base.Language
internal import editorkit.language_c.CLanguage
internal import editorkit.language_cj.CJLanguage
internal import editorkit.language_go.GoLanguage
internal import editorkit.language_java.JavaLanguage
internal import editorkit.language_kotlin.KotlinLanguage
internal import editorkit.language_swift.SwiftLanguage
internal import editorkit.language_python.PythonLanguage
internal import editorkit.language_rust.RustLanguage
internal import editorkit.language_cpp.CppLanguage
internal import editorkit.language_csharp.CSharpLanguage
internal import editorkit.language_javascript.JavascriptLanguage
internal import editorkit.language_typescript.TypescriptLanguage
internal import editorkit.language_php.PhpLanguage
internal import editorkit.language_ruby.RubyLanguage
internal import editorkit.language_sql.SqlLanguage
internal import editorkit.language_lua.LuaLanguage
internal import editorkit.language_dart.DartLanguage
internal import editorkit.language_elixir.ElixirLanguage
internal import editorkit.language_erlang.ErlangLanguage
internal import editorkit.language_scala.ScalaLanguage
internal import editorkit.language_html.HtmlLanguage
internal import editorkit.language_bash.BashLanguage
internal import editorkit.language_racket.RacketLanguage
internal import editorkit.language_objc.ObjCLanguage
internal import editorkit.language_objcpp.ObjCppLanguage
internal import editorkit.language_haskell.HaskellLanguage
internal import editorkit.language_perl.PerlLanguage
internal import editorkit.language_r.RLanguage
internal import std.collection.ArrayList
internal import std.sync.ReentrantMutex
internal import std.core.Future
internal import ohos.base.Length
internal import ohos.base.Color
internal import ohos.base.AppLog
internal import ohos.component.RichEditorController
internal import ohos.component.RichEditorTextStyle
internal import ohos.concurrency.launch
internal import editorkit.treesitter.Tree

public class SyntaxHighlightEditText {
    private var languageName: String
    private var language: Language
    private var themeName: ColorScheme
    private var task: Future<Unit>
    private var tree: Tree
    private var treeMutex: ReentrantMutex
    // Tokenlist recording when sliding the screen, bufferMutex is to protect the bufferTokenlist
    private var bufferTokenlist: ArrayList<SyntaxHighlightResult>
    private let bufferMutex: ReentrantMutex

    public init() {
        this.languageName = "C"
        this.language = CLanguage(languageName)
        this.themeName = DARCULA
        this.task = spawn { => }
        this.tree = Tree()
        this.treeMutex = ReentrantMutex()
        this.bufferTokenlist = ArrayList<SyntaxHighlightResult>()
        this.bufferMutex = ReentrantMutex()
    }

    private func onLanguageChanged(languageName: String) {
        if (this.languageName != languageName) {
            this.languageName = languageName
            this.treeMutex.lock()
            if (!this.tree.isNull()) {
                this.tree.setTree(CPointer<Unit>())
            }
            this.treeMutex.unlock()
            this.bufferMutex.lock()
            this.bufferTokenlist.clear()
            this.bufferMutex.unlock()
            this.language = match(languageName) {
               case "C" => CLanguage(languageName)
               case "Cangjie" => CJLanguage(languageName)
               case "Go" => GoLanguage(languageName)
               case "Java" => JavaLanguage(languageName)
               case "Kotlin" => KotlinLanguage(languageName)
               case "Swift" => SwiftLanguage(languageName)
               case "Python" => PythonLanguage(languageName)
               case "Python3" => PythonLanguage(languageName)
               case "Rust" => RustLanguage(languageName)
               case "JavaScript" => JavascriptLanguage(languageName)
               case "TypeScript" => TypescriptLanguage(languageName)
               case "C#" => CSharpLanguage(languageName)
               case "C++" => CppLanguage(languageName)
               case "Php" => PhpLanguage(languageName)
               case "Ruby" => RubyLanguage(languageName)
               case "Sql" => SqlLanguage(languageName)
               case "Lua" => LuaLanguage(languageName)
               case "Dart" => DartLanguage(languageName)
               case "Elixir" => ElixirLanguage(languageName)
               case "Erlang" => ErlangLanguage(languageName)
               case "Scala" => ScalaLanguage(languageName)
               case "Html" => HtmlLanguage(languageName)
               case "Bash" => BashLanguage(languageName)
               case "Racket" => RacketLanguage(languageName)
               case "Objc" => ObjCLanguage(languageName)
               case "Objcpp" => ObjCppLanguage(languageName)
               case "Haskell" => HaskellLanguage(languageName)
               case "Perl" => PerlLanguage(languageName)
               case "R" => RLanguage(languageName)
               case _ => CLanguage(languageName)
            }
        }
    }

    private func updateSyntaxHighlighting(controller: RichEditorController, spanValue: String, fontSize: Length, processedHighlightResults: ArrayList<TokenColorInfo>, lineRange: (Int64, Int64), isUpdate: Bool) {
        let lineStart = lineRange[0]
        let lineEnd = lineRange[1]
        if (lineEnd - lineStart <= 0) {
            return
        }

        if (isUpdate) {
            controller.updateSpanStyle(
                start: 0,
                end: Int32(spanValue.toRuneArray().size),
                textStyle: RichEditorTextStyle(
                    fontSize: fontSize,
                    fontColor: themeName.textColor,
                )
            )
        } else {
            controller.updateSpanStyle(
                start: Int32(lineStart),
                end: Int32(lineEnd),
                textStyle: RichEditorTextStyle(
                    fontSize: fontSize,
                    fontColor: themeName.textColor,
                )
            )
        }

       if (processedHighlightResults.size > 0) {
            controller.updateSpanStyle(
                start: processedHighlightResults[0].getStart(),
                end: processedHighlightResults[0].getEnd(),
                textStyle: RichEditorTextStyle(
                    fontSize: fontSize,
                    fontColor: processedHighlightResults[0].getColor(),
                )
            )
        }

        for (item in processedHighlightResults) {
            controller.updateSpanStyle(
                start: item.getStart(),
                end: item.getEnd(),
                textStyle: RichEditorTextStyle(
                    fontSize: fontSize,
                    fontColor: item.getColor(),
                )
            )
        }
    }

    private func isRemovePlaceholders(spanValue: String, start: Int32, end: Int32): Bool {
        if (start >= end) {
            return true
        }

        var runeArr = spanValue.toRuneArray()
        for (i in Int64(start)..Int64(end)) {
            if (runeArr[i].toString() == ' ' || runeArr[i].toString() == '\n') {
                continue
            } else {
                return false
            }
        }

        return true
    }

    // Get tokenlists of intersections with [start, end].
    private func getIntersectionTokenlist(curBufferTokenlist: ArrayList<SyntaxHighlightResult>, start: Int64, end: Int64): ArrayList<SyntaxHighlightResult> {
        var intersectionTokenlist = ArrayList<SyntaxHighlightResult>()
        if (curBufferTokenlist.isEmpty()) {
            return intersectionTokenlist
        }
        var intersectionId = 0
        while (intersectionId < curBufferTokenlist.size) {
            if (isIntersection(UInt32(start), UInt32(end), UInt32(curBufferTokenlist[intersectionId].start), UInt32(curBufferTokenlist[intersectionId].end))) {
                intersectionTokenlist.append(curBufferTokenlist[intersectionId])
            }
            intersectionId = intersectionId + 1
        }
        intersectionTokenlist
    }

    // Merge the same tokens
    private func processHighlightResults(spanValue: String, syntaxHighlightResults: ArrayList<SyntaxHighlightResult>): ArrayList<TokenColorInfo> {
    	var tokenColorArr = ArrayList<TokenColorInfo>()
        for(syntaxHighlightResult in syntaxHighlightResults) {
            var textColor: Color = match(syntaxHighlightResult.tokenType) {
                                        case TokenType.NUMBER => themeName.numberColor
                                        case TokenType.OPERATOR => themeName.operatorColor
                                        case TokenType.KEYWORD => themeName.keywordColor
                                        case TokenType.TYPE => themeName.typeColor
                                        case TokenType.LANG_CONST => themeName.langConstColor
                                        case TokenType.PREPROCESSOR => themeName.preprocessorColor
                                        case TokenType.VARIABLE => themeName.variableColor
                                        case TokenType.METHOD => themeName.methodColor
                                        case TokenType.STRING => themeName.stringColor
                                        case TokenType.COMMENT => themeName.commentColor
                                        case TokenType.TAG => themeName.tagColor
                                        case TokenType.TAG_NAME => themeName.tagNameColor
                                        case TokenType.ATTR_NAME => themeName.attrNameColor
                                        case TokenType.ATTR_VALUE => themeName.attrValueColor
                                        case TokenType.ENTITY_REF => themeName.entityRefColor
                                        case TokenType.DEFAULT => themeName.textColor
            }
            if (textColor.toUInt32() != themeName.textColor.toUInt32() && syntaxHighlightResult.end - syntaxHighlightResult.start > 0) {
                tokenColorArr.append(TokenColorInfo(Int32(syntaxHighlightResult.start), Int32(syntaxHighlightResult.end), textColor))
            }

        }

        tokenColorArr.sortBy(stable: true) {
            lhs: TokenColorInfo, rhs: TokenColorInfo =>
            if (lhs.getEnd() < rhs.getEnd()) { Ordering.LT }
            else if (lhs.getEnd() > rhs.getEnd()) { Ordering.GT }
            return Ordering.EQ
        }

        var newColorArr = ArrayList<TokenColorInfo>()
        for (i in 0..tokenColorArr.size) {
            if (i != 0 && tokenColorArr[i].getColor().toUInt32() == newColorArr[newColorArr.size - 1].getColor().toUInt32() && tokenColorArr[i].getStart() <= newColorArr[newColorArr.size - 1].getEnd()) {
                newColorArr[newColorArr.size - 1].setEnd(tokenColorArr[i].getEnd())
            } else {
                newColorArr.append(tokenColorArr[i])
            }
        }

        // Remove placeholders
        var removePlaceholders = ArrayList<TokenColorInfo>()
        for (i in 0..newColorArr.size) {
            if (i != 0 && newColorArr[i].getColor().toUInt32() == removePlaceholders[removePlaceholders.size - 1].getColor().toUInt32() && isRemovePlaceholders(spanValue, removePlaceholders[removePlaceholders.size - 1].getEnd()+1, newColorArr[i].getStart())) {
                removePlaceholders[removePlaceholders.size - 1].setEnd(newColorArr[i].getEnd())
            } else {
                removePlaceholders.append(newColorArr[i])
            }
        }

        removePlaceholders
    }

    public func syntaxHighlight(spanValue: String, languageName: String, themeName: ColorScheme, fontSize: Length, controller: RichEditorController, lineRange: (Int64, Int64), isUpdate!: Bool = false) {
        this.task.cancel()
        if (languageName == "Others") {
            launch {
                controller.updateSpanStyle(
                    textStyle: RichEditorTextStyle(
                        fontSize: fontSize,
                        fontColor: themeName.textColor,
                    )
                )
            }
            return
        }
        this.onLanguageChanged(languageName)
        this.themeName = themeName
        let lineStart = lineRange[0]
        let lineEnd = lineRange[1]
        let curText = spanValue.clone()

        let newThread = spawn { =>
            try {
                // If isUpdate is true, curBufferTokenlist is existing bufferTokenlist
                // else, curBufferTokenlist is a new tokenlist that has been fully parsed by tree-sitter
                // highlightResults is tokenlist that intersect with the highlighted area
                // processedResults is the tokenlist after the merge
                var curBufferTokenlist: ArrayList<SyntaxHighlightResult>
                if (isUpdate) {
                    this.bufferMutex.lock()
                    curBufferTokenlist = this.bufferTokenlist.clone()
                    this.bufferMutex.unlock()
                } else {
                    this.treeMutex.lock()
                    curBufferTokenlist = language.getStyler().execute(curText, this.tree)
                    this.treeMutex.unlock()

                    this.bufferMutex.lock()
                    this.bufferTokenlist.clear()
                    this.bufferTokenlist = curBufferTokenlist
                    this.bufferMutex.unlock()
                }
                let highlightResults = getIntersectionTokenlist(curBufferTokenlist, lineStart, lineEnd)
                let processedResults = processHighlightResults(curText, highlightResults)
                let curThread = Thread.currentThread
                if (!curThread.hasPendingCancellation && lineEnd - lineStart > 0) {
                    launch {
                        if (!curThread.hasPendingCancellation) {
                            updateSyntaxHighlighting(controller, curText, fontSize, processedResults, lineRange, isUpdate)
                        }
                    }
                }
            } catch (e: Exception) {
                AppLog.info("syntaxHighlight exception: ${e}")
            }
        }
        this.task = newThread
    }

    ~init() {
    	this.tree.close()
    }
}
