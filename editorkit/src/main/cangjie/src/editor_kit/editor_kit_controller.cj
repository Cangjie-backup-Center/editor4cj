/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.editor_kit

internal import ohos.measure.MeasureOptions
internal import ohos.measure.Measure
internal import std.math.ceil
internal import std.collection.HashSet
internal import editorkit.editor_kit.utils.ColorScheme
internal import editorkit.editor_kit.utils.ColorSchemeBuilder
internal import editorkit.editor_kit.widget.*
internal import editorkit.editor_kit.editorKitUtils.*

public class EditorKitController {
    public EditorKitController(
        private var width!: Float64,
        private var height!: Float64,
        private var language!: LANGUAGETYPE = LANGUAGETYPE.C,
        private var text!: String = "",
        private var fontSize!: Int64 = 13,
        private var theme!: ColorScheme = ColorSchemeBuilder.default().build(),
        private var tabLen!: Int64 = 4
    ) {}

    private var TOKEN = "!@#$%^&*()_+-={}|[]:;'<>/<.? \r\n\t"
    // 创建editorKit 实例
    private var editorKit: ?EditorKit = None
    // 创建高亮实例
    var editor: SyntaxHighlightEditText = SyntaxHighlightEditText()
    // 创建自动补全实例
    var autoComplete: AutoCompletePlugin = AutoCompletePlugin()

    // 对应 editorKit 中状态变量
    private var textCompWidth = 0.0
    private var textCompHeight = 0.0
    private var valid: Bool = false
    private var suggestionList: ObservedArrayList<String> = ObservedArrayList<String>()
    private var lineHeightArray: ArrayList<Int64> = ArrayList<Int64>()

    private var spanHeight = 0.0
    private let padLen = 3.0
    private let dividerCompWidth = 1.0
    private var position: Int64 = 0
    private var tempIndex: Int32 =0
    private var lineCount = 0
    private var lines: ArrayList<LineInfo> = ArrayList<LineInfo>()
    private var suffix = ""
    private var runeArray: Array<Rune> = Array<Rune>()
    private let timer = Box<?Timer>(Option<Timer>.None)
    private let timer1 = Box<?Timer>(Option<Timer>.None)
    private var constraintWidth: Float64 = 0.0

    // 是否滑动
    var isUpdate = false
    var tempScrollY = 0.0

    // 绑定 editorKit
    func bindEditorKit(editorKit: EditorKit) {
        this.editorKit = editorKit
        this.editorKit.getOrThrow().setHeight(this.height)
        this.editorKit.getOrThrow().setWidth(this.width)
        this.editorKit.getOrThrow().setEditorKitColor(this.theme.backgroundColor, this.theme.gutterColor, this.theme.gutterTextColor, this.theme.gutterDividerColor)
    }

    func initRichEditor() {
        if (this.editorKit.isNone()) {
            return
        }

        this.isUpdate = false
        this.editorKit.getOrThrow().controller.addTextSpan(
            value: this.text,
            options: RichEditorTextSpanOptions(
                style: RichEditorTextStyle(
                    fontColor: theme.textColor,
                )
            )
        )
        this.runeArray = this.text.toRuneArray()
        calcTextHeight()
        getTextCompWidth()
        this.editorKit.getOrThrow().setTextCompWidth(this.textCompWidth)
        updateBGColor()
        updateDisplay()
    }

    // 设置语言和文本内容
    public func setLanguageAndText(language: LANGUAGETYPE, text: String) {
        setPopWindowHidden()
        this.language = language
        setTextGeneralProcess(text)
    }

    func updateDisplay(idx!: Int64 = -1) {
        getLines(idx: idx)
        updateEditorSpanStyle()
        updateAutoComplete()
    }

    // 设置文本内容
    public func setText(text: String):Unit {
        setPopWindowHidden()
        setTextGeneralProcess(text)
    }

    private func setTextGeneralProcess(text: String) {
        this.text = text
        this.runeArray = this.text.toRuneArray()
        if (this.editorKit.isNone()) {
            return
        }
        this.editorKit.getOrThrow().scrollOffset = 0.0
        this.editorKit.getOrThrow().scrollY = 0.0
        this.editorKit.getOrThrow().setScrollTop()
        this.editorKit.getOrThrow().controller.deleteSpans()
        this.editorKit.getOrThrow().controller.addTextSpan(
            value: this.text,
            options: RichEditorTextSpanOptions(
                style: RichEditorTextStyle(
                    fontSize: this.fontSize.vp,
                    fontColor: theme.textColor,
                )
            )
        )
        updateDisplay()
    }


    // 光标位置插入文本
    public func insertTextOnCursor(str: String, offset!: Option<Int64> = None): Unit {
        setPopWindowHidden()
        if (this.editorKit.isNone()) {
            return
        }
        let cursorOffset = this.editorKit.getOrThrow().controller.getCaretOffset()
        if (str.isAsciiBlank()) {
            let curLine = getLineForIndex(pos: cursorOffset)
            let start = this.lines[curLine].getStart()
            let prefix = String(this.runeArray[start..cursorOffset])
            var newString = ""
            if (prefix.isAsciiBlank() && curLine == 0) {
                // 光标前都是空格 && 当前行为首行
                newString = " " * (this.tabLen - prefix.size % this.tabLen)
            } else if (prefix.isAsciiBlank() && curLine > 0) {
                // 光标前都是空格 && 当前行非首行
                var indent = ""
                let preLineIndentation = getIndentationForLine(curLine - 1)
                let lang = convertLanguage(this.language) == "Python" || convertLanguage(this.language) == "Python3"
                let lastValue = getPreLineEnd(this.lines[curLine-1].getStart(), start-1)
                if (!lang && start > 0 && start <= this.runeArray.size && lastValue == "{") {
                    indent = (" " * this.tabLen) + preLineIndentation
                }
                if (lang && start > 0 && start <= this.runeArray.size && lastValue == ":") {
                    indent = (" " * this.tabLen) + preLineIndentation
                }
                // 光标前空格 > 缩进，增加部分空格（与当前tabLen相关）
                if (prefix.size >= indent.size) {
                    newString = " " * (this.tabLen - (prefix.size - indent.size) % this.tabLen)
                } else {
                    newString = " " * (indent.size - prefix.size)
                }
            } else {
                // 光标前有非空格字符，增加部分空格（与当前tabLen相关）
                var i = cursorOffset-1
                var count = 0
                while (i >= start && i < cursorOffset && this.runeArray[i].toString() == " ") {
                    count += 1
                    i--
                }
                newString = " " * (this.tabLen - count % this.tabLen)
            }
            this.addSpan(newString, cursorOffset)
        } else {
            this.addSpan(str, cursorOffset)
        }
        getFullText()
        if (let Some(v) <- offset) {
            this.editorKit.getOrThrow().controller.setCaretOffset(cursorOffset + v)
        }
        updateDisplay(idx: cursorOffset)
    }

    private func addSpan(str: String, offset: Int64) {
        this.editorKit.getOrThrow().controller.addTextSpan(
            value: str,
            options: RichEditorTextSpanOptions(
                offset: Int32(offset),
                style: RichEditorTextStyle(
                    fontSize: this.fontSize.vp,
                )
            )
        )
    }

    // get the last character in previous line
    private func getPreLineEnd(start: Int64, end: Int64) {
        var i = end-1
        while (i >= start && i < end && this.runeArray[i].toString() == " ") {
            i--
        }
        return this.runeArray[i].toString()
    }

    // 设置缩进长度
    public func setTabLen(tabLen: Int64): Unit {
        setPopWindowHidden()
        this.tabLen = tabLen
    }

    // 设置字体
    public func setFontSize(fontSize: Int64): Unit {
        setPopWindowHidden()
        this.fontSize = fontSize
        calcTextHeight()
        getTextCompWidth()
        if (this.editorKit.isNone()) {
            return
        }
        this.editorKit.getOrThrow().controller.updateSpanStyle(
            start: 0,
            end: Int32(this.runeArray.size),
            textStyle: RichEditorTextStyle(
                fontSize: this.fontSize.vp,
                fontColor: theme.textColor,
            )
        )
        this.editorKit.getOrThrow().setTextCompWidth(this.textCompWidth)
        getLines()
        this.isUpdate = true
        timer.value = Timer.once(Duration.millisecond * 150) {
            spawn(Main) {
                this.editorKit.getOrThrow().flushScrollY()
                updateEditorSpanStyle()
                timer.value = None
                this.isUpdate = false
            }
        }
    }

    // 设置主题
    public func setTheme(theme: ColorScheme): Unit {
        setPopWindowHidden()
        this.theme = theme
        updateBGColor()
        updateEditorSpanStyle()
    }

    // 设置宽度
    public func setWidth(width: Float64): Unit {
        setPopWindowHidden()
        this.width = width
        if (this.editorKit.isNone()) {
            return
        }
        this.editorKit.getOrThrow().setWidth(this.width)
        getLines()
    }

    // 设置高度
    public func setHeight(height: Float64): Unit {
        setPopWindowHidden()
        this.height = height
        if (this.editorKit.isNone()) {
            return
        }
        getHeight()
        this.textCompHeight = getCompHeight(this.textCompHeight, this.height)
        this.editorKit.getOrThrow().setTextCompHeight(this.textCompHeight)
        this.editorKit.getOrThrow().setHeight(this.height)
        timer1.value = Timer.once(Duration.millisecond * 100) {
            spawn(Main) {
                this.editorKit.getOrThrow().setCursorInView()
                timer1.value = None
            }
        }
    }

    private func getCompHeight(flexHeight: Float64, scrollHeight: Float64): Float64 {
        if(flexHeight < scrollHeight) {
            return scrollHeight
        } else {
            return flexHeight
        }
    }

    func setPopWindowHidden() {
        if (this.editorKit.isNone()) {
            return
        }
        this.suggestionList = ObservedArrayList<String>()
        this.editorKit.getOrThrow().setAutoCompleteInfo(false, this.suggestionList)
    }


    // 计算当前文本编辑器内文本的行信息（行起始位置，value）
    func getLines(idx!: Int64  = -1) {
        if (this.editorKit.isNone()) {
            return
        }

        var array = text.split("\n")
        if (array.size == 0) {
            setEmptyLine()
            return
        }
        var count = 0
        var curLine = 0
        if (idx != -1) {
            curLine = getLineForIndex(pos: idx)
            count = this.lines[curLine].getStart()
            this.lines = this.lines[0..curLine]
            this.lineHeightArray = this.lineHeightArray[0..curLine]
        } else {
            this.lines.clear()
            this.lineHeightArray.clear()
        }
        this.lineCount = array.size
        getTextCompWidth()
        this.editorKit.getOrThrow().setTextCompWidth(this.textCompWidth)
        this.constraintWidth = this.width - getCompWidth() - this.padLen
        for (i in curLine..array.size) {
            this.lines.append(LineInfo(count))
            if (i >= this.lines.size) {
                return
            }
            if (array.size == i + 1 ) {
                this.lines[i].setValue(array[i])
                count += array[i].toRuneArray().size
            } else {
                this.lines[i].setValue(array[i] + "\n")
                count += (array[i].toRuneArray().size + 1)
            }
            let res = calcTextSize(array[i])
            this.lines[i].setLineNo(res[0])
            this.lineHeightArray.append(res[0])
            if (i == 0) {
                this.lines[i].setHeight(res[1])
            } else {
                this.lines[i].setHeight(res[1] + lines[i-1].getHeight())
            }
        }
        getHeight()
        this.editorKit.getOrThrow().setTextCompHeight(this.textCompHeight)
        this.editorKit.getOrThrow().setlineHeightArray(ObservedArrayList<Int64>(this.lineHeightArray))
    }

    private func setEmptyLine() {
        this.lines.clear()
        this.lineHeightArray.clear()
        this.lineCount = 1
        this.lines.append(LineInfo(0))
        this.lines[0].setValue("")
        this.lines[0].setLineNo(1)
        this.lines[0].setHeight(this.spanHeight)
        this.lineHeightArray.append(1)
        getHeight()
        this.editorKit.getOrThrow().setTextCompHeight(this.textCompHeight)
        this.editorKit.getOrThrow().setlineHeightArray(ObservedArrayList<Int64>(this.lineHeightArray))
    }

    // 计算单行文本高度
    private func calcTextHeight() {
        let context: MeasureOptions = MeasureOptions(textContent: "hello",
                                                        fontFamily: "HarmonyOS Sans", constraintWidth: this.width.vp,
                                                        fontSize: this.fontSize.vp, lineHeight: 0.vp,
                                                        baselineOffset: 0.vp, letterSpacing: 0.vp)
        this.spanHeight = convertUnit(Measure.MeasureTextSize(context).height)
    }

    // 获取行号宽度
    private func getTextCompWidth() {
        var digitCount = 3
        var widestNumber = 0
        var widestWidth = 0.0

        if (lineCount > 999) {
            digitCount = 4
        }

        for (i in 0..10) {
            let context: MeasureOptions = MeasureOptions(textContent: i.toString(),
                                                            fontFamily: "HarmonyOS Sans", constraintWidth: 0.vp,
                                                            fontSize: this.fontSize.vp, lineHeight: 0.vp,
                                                            baselineOffset: 0.vp, letterSpacing: 0.vp)
            let contextWidth = Measure.MeasureText(context)
            if (contextWidth > widestWidth) {
                widestWidth = contextWidth
                widestNumber = i
            }
        }
        let widestNumberContext: MeasureOptions = MeasureOptions(textContent: widestNumber.toString() * digitCount,
                                                        fontFamily: "HarmonyOS Sans", constraintWidth: 0.vp,
                                                        fontSize: this.fontSize.vp, lineHeight: 0.vp,
                                                        baselineOffset: 0.vp, letterSpacing: 0.vp)
        this.textCompWidth = ceil(convertUnit(Measure.MeasureText(widestNumberContext))) + 3.0
    }


    // 设置 editorKit 高度
    private func getHeight() {
        var tempHeight = this.lines[lineCount-1].getHeight()
        if (tempHeight < this.height) {
            this.textCompHeight = this.height
        } else {
            this.textCompHeight = tempHeight
        }
    }

    private func updateBGColor(): Unit {
        if (this.editorKit.isNone()) {
            return
        }
        this.editorKit.getOrThrow().setEditorKitColor(this.theme.backgroundColor, this.theme.gutterColor, this.theme.gutterTextColor, this.theme.gutterDividerColor)
    }

    // 用户输入完成后调用此方法，刷新组件
    func updateEditorSpanStyle(): Unit {
        if (this.editorKit.isNone()) {
            return
        }
        var top: Int64
        var bottom: Int64
        if (this.editorKit.getOrThrow().scrollOffset >= 0.0) {
            top = getTopVisible(1.0)
            bottom= getBottomVisible(3.0)
        } else {
            top = getTopVisible(2.0)
            bottom= getBottomVisible(2.0)
        }

        var visible = (0, 0)
        if (bottom == this.lineCount - 1 ) {
            visible = (lines[top].getStart(), this.runeArray.size)
        } else {
            visible = (lines[top].getStart(), lines[bottom+1].getStart())
        }
        editor.syntaxHighlight(this.text, convertLanguage(language), this.theme, this.fontSize.vp, this.editorKit.getOrThrow().controller, (visible[0], visible[1]), isUpdate: isUpdate)
    }

    // get the start and end position of lines need to be updated.
    private func getLineInfo(index: Int32): (Int64, Int64) {
        var id: Int32 = 0
        var start = 0
        var end = this.runeArray.size

        for (rune in this.runeArray) {
            if (id < index) {
                if (rune.toString() == '\n') {
                    start = Int64(id) + 1
                }
            } else if (id >= index) {
                if (rune.toString() == '\n') {
                    end = Int64(id)
                    break
                }
            }

            id = id + 1
        }
        return (start, end)
    }

    func updateAutoComplete(popup!:Bool = false, index!: Int32 = -1, scrollY!: Float64 = 0.0): Unit {
        if (this.editorKit.isNone()) {
            return
        }

        var lineRange = (0, this.runeArray.size)
        var lineNumber = 0
        if (index > -1) {
            lineRange = getLineInfo(index)
            lineNumber = getLineForIndex()
        }

        let completeLists: HashSet<String> = autoComplete.autoComplete(popup, this.runeArray, convertLanguage(this.language), lineRange[0], lineRange[1], this.suffix, this.lines, lineNumber)
        if (completeLists.size > 0) {
            this.suggestionList = ObservedArrayList<String>(completeLists.toArray())
            let positionInfo: (Float64, Float64) = calcPopPosition(scrollY)
            this.valid = true
            this.editorKit.getOrThrow().setAutoCompleteInfo(this.valid, this.suggestionList, pos: positionInfo)
        }
    }

    // 获取当前用户输入数据的行号
    private func getLineForIndex(pos!: Int64 = -1): Int64 {
        var index = 0
        if (pos != -1) {
            index = pos
        } else {
            index = this.position
        }
        var first = 0
        var last = this.lines.size - 1
        while (first < last) {
            var mid = (first + last) / 2
            if (index < getIndexForIndex(mid)) {
                last = mid
            } else if (index >= getIndexForIndex(mid) && index < getIndexForIndex(mid + 1)) {
                return mid
            } else {
                first = mid + 1
            }
        }
        if (this.lines.size - 1 >= 0) {
            return this.lines.size - 1
        } else {
            return 0
        }

    }

    // 字符转换字节方法
    private func convertCharToByte(charIndex: Int64): Int64 {
        var idx: Int64 = 0   // char index
        var index: Int64 = 0    // byte index

        for (rune in this.runeArray) {
            if (idx == charIndex) {
                return index
            }
            index += rune.toString().size
            idx = idx + 1
        }
        return this.text.size
    }

    // 获取当前用户输入数据的行号起始位置
    private func getIndexForIndex(line: Int64): Int64 {
        if (line >= this.lines.size || line < 0) {
            return -1
        } else {
            return this.lines[line].getStart()
        }
    }

    // 计算自动补全框出现位置信息
    private func calcPopPosition(scrollY: Float64): (Float64, Float64) {
        let curLine = getLineForIndex()
        let str = String(this.runeArray[this.lines[curLine].getStart()..this.position])
        this.constraintWidth = this.width - getCompWidth() - this.padLen
        let ans = calcTextSize(str)
        var tempHeight = 0.0
        if (curLine > 0) {
            tempHeight = ans[1] + this.lines[curLine-1].getHeight()
        } else {
            tempHeight = ans[1]
        }
        var popX = calcWidth(str) + getCompWidth() + padLen + 10.0
        if (popX > this.width / 2.0 - getCompWidth()) {
            popX = this.width / 2.0
        }
        var popY = tempHeight
        var popWindowHeight = (convertUnit(55.0) + 6.0) * Float64(this.suggestionList.size) + 8.0 * 2.0 - 6.0
        if (popWindowHeight > convertUnit(340.0)) {
            popWindowHeight = convertUnit(340.0)
        }
        if ((popY + popWindowHeight) > this.height + scrollY) {
            popY = this.height + scrollY - popWindowHeight
        }
        return (popX, popY)
    }

    // 计算文本高度，占用行数
    private func calcTextSize(str: String): (Int64, Float64) {
        if (str == "") {
            return (1, this.spanHeight)
        }
        let context: MeasureOptions = MeasureOptions(textContent: str,
                                                        fontFamily: "HarmonyOS Sans", constraintWidth: this.constraintWidth.vp,
                                                        fontSize: this.fontSize.vp, lineHeight: 0.vp,
                                                        baselineOffset: 0.vp, letterSpacing: 0.vp)
        let contextHeight = convertUnit(Measure.MeasureTextSize(context).height)
        let num = Int64(contextHeight / this.spanHeight)
        if (num == 0) {
            return (1, contextHeight)
        } else {
            return (num, contextHeight)
        }
    }

    // 将 px 单位数值转换为 vp 为数值
    private func convertUnit(val: Float64): Float64{
        let value = px2vp(val.px)
        if (let Some(len) <- value) {
            return len.value
        }
        return 0.0
    }

    func getCompWidth(): Float64  {
        return this.textCompWidth + this.dividerCompWidth + this.padLen
    }

    func getFontSize(): Int64  {
        return this.fontSize
    }

    // 计算部分文本的宽度
    private func calcWidth(str: String): Float64 {
        if (str == "") {
            return 0.0
        }
        let context: MeasureOptions = MeasureOptions(textContent: str,
                                                        fontFamily: "HarmonyOS Sans", constraintWidth: 0.vp,
                                                        fontSize: this.fontSize.vp, lineHeight: 0.vp,
                                                        baselineOffset: 0.vp, letterSpacing: 0.vp)
        return Float64(Int64(convertUnit(Measure.MeasureText(context))) % Int64(this.width - getCompWidth() - this.padLen))
    }

    public func getText(): String {
        return this.text
    }

    // 获取全量文本
    func getFullText() {
        if (this.editorKit.isNone()) {
            return
        }

        let spansValue = this.editorKit.getOrThrow().controller.getSpans()
        var curText = ""
        for(i in 0..spansValue.size) {
            match(spansValue[i].spanType) {
                case TEXT =>
                    curText += spansValue[i].textResult.getOrThrow().value
                case IMAGE => ()
            }
        }
        this.text = curText
        this.runeArray = this.text.toRuneArray()
    }

    func findSuffix(){
        if (this.editorKit.isNone()) {
            return
        }

        // 通过SymbolsTokenizer获取suffix. insertOffset是字符数，string[a,b]中参数需要字节数
        var lineArrays = this.lines[getLineForIndex()].getValue().toRuneArray() //按字符拆分

        var suffixStart = 0
        var charList = ArrayList<Rune>()
        suffixStart = findTokenStart(this.position, lineArrays)
        for(i in suffixStart..=(this.position - this.lines[getLineForIndex()].getStart())) {
            charList.append(lineArrays[i])
        }
        this.suffix = String(charList)
        this.editorKit.getOrThrow().setSuffix(this.suffix)
    }

    private func findTokenStart(offset: Int64, lineChar: Array<Rune>): Int64 {
        var i = offset - this.lines[getLineForIndex()].getStart()
        while (i >= 0 && i < lineChar.size && !TOKEN.contains(lineChar[i].toString()) && lineChar[i].toString() != " ") {
            i--
        }
        i++
        return i
    }

    // 字节转换字符方法
    private func convertByteToChar(byteIndex: Int64): Int64 {
        var idx: Int64 = 0   // char index
        var index: Int64 = 0    // byte index

        for (rune in this.runeArray) {
            if (index == byteIndex) {
                return idx
            }
            index += rune.toString().size
            idx = idx + 1
        }
        return this.runeArray.size
    }

    func insertSuggestWord(item: String) {
        if (this.editorKit.isNone()) {
            return
        }

        let tempOffset = Int32(this.position) + 1
        this.editorKit.getOrThrow().controller.addTextSpan(
            value: item,
            options: RichEditorTextSpanOptions(
                offset: tempOffset - Int32(this.suffix.size),
                style: RichEditorTextStyle(
                    fontSize: this.fontSize.vp,
                )
            )
        )
        this.editorKit.getOrThrow().controller.deleteSpans(
            start: tempOffset - Int32(this.suffix.size) + Int32(item.size),
            end: tempOffset + Int32(item.size)
        )
        getFullText()
        getLines(idx: Int64(tempOffset) - this.suffix.toRuneArray().size)
        updateEditorSpanStyle()
        updateAutoComplete(index: this.tempIndex)
        this.editorKit.getOrThrow().controller.setCaretOffset(Int64(tempOffset) + item.size - this.suffix.size)
        setPopWindowHidden()
    }

    func setPosition(pos: Int32) {
        this.position = Int64(pos)
    }

    func setTempIndex(pos: Int32) {
        this.tempIndex = pos
    }


    // 实现自动缩进功能
    func completeIndentation(insertOffset: Int32, insertValue: String) {
        if (this.editorKit.isNone()) {
            return
        }

        var result = excuteIndentation(insertOffset, insertValue)
        var replacementValue = ""
        var newCursorPosition: Int32
        if (result[0] == "") {
            return
        } else {
            replacementValue = result[0]
        }
        if (result[1] == -1) {
            return
        } else {
            newCursorPosition = result[1]
        }
        this.editorKit.getOrThrow().controller.addTextSpan(
            value: replacementValue,
            options: RichEditorTextSpanOptions(
                offset: insertOffset + 1,
                style: RichEditorTextStyle(
                    fontSize: this.fontSize.vp,
                    ),
                )
        )
        this.editorKit.getOrThrow().controller.setCaretOffset(Int64(newCursorPosition))
        getFullText()
        getLines(idx: Int64(insertOffset))
    }

    // 生成新的插入文本以及鼠标位置
    private func excuteIndentation(insertOffset: Int32, insertValue: String): (String, Int32) {
        var start = Int64(insertOffset)
        let runeArr = this.runeArray
        var newIndent: String = ""
        var newCursorPosition = insertOffset
        if (insertValue == "\n") {
            var preLineIndentation = getIndentationForOffset()
            newIndent = preLineIndentation
            newCursorPosition = insertOffset + Int32(preLineIndentation.size) + 1
            var lang = convertLanguage(this.language) == "Python" || convertLanguage(this.language) == "Python3"
            if (!lang && start > 0 && start <= runeArr.size && "{" == runeArr[start-1].toString()) {
                newIndent += (" " * this.tabLen)
                newCursorPosition = insertOffset + Int32(newIndent.size) + 1
            }
            if (!lang && start + 1 < runeArr.size && runeArr[start + 1].toString() == "}") {
                newIndent += ("\n" + preLineIndentation)
            }
            if (lang && start > 0 && start <= runeArr.size && ":" == runeArr[start-1].toString()) {
                newIndent += (" " * this.tabLen)
                newCursorPosition = insertOffset + Int32(newIndent.size) + 1
            }
            return (newIndent.toString(), newCursorPosition)
        }
        return ("", -1)
    }

    // 获取上一行的缩进数量
    private func getIndentationForOffset(): String {
        return getIndentationForLine(getLineForIndex())
    }

    //获取当前用户输入的行上一行的缩进值
    private func getIndentationForLine(line: Int64): String {
        var realLine = getLine(line)
        var start = realLine.getStart()
        var i = start
        let runeArr = this.runeArray
        while (i < runeArr.size) {
            if (runeArr[i].toString() != " " || runeArr[i].toString() == "\n") {
                break
            }
            i++
        }
        return " " * (i - start)
    }

    // 获取当前用户输入的行的信息
    private func getLine(line: Int64): LineInfo {
        if (line > -1 && line < lineCount) {
            return lines[line]
        }
        return LineInfo(0)
    }

    func getCaretHeight(): (Float64, Float64) {
        if (this.editorKit.isNone()) {
            return (0.0, this.spanHeight)
        }

        let cursorOffset = this.editorKit.getOrThrow().controller.getCaretOffset()
        let str = String(this.runeArray[0..cursorOffset])
        this.constraintWidth = this.width - getCompWidth() - this.padLen
        let ans = calcTextSize(str)
        return (ans[1], this.spanHeight)
    }

    // 获取当前位置行号
    private func getLineForVertical(vertical: Float64): Int64 {
        var high = lineCount - 1
        var low = 0
        while (low <= high) {
            var mid = (high + low) / 2
            if (lines[mid].getHeight() <= vertical) {
                low = mid + 1
            } else {
                high = mid - 1
            }
        }
        return low
    }

    // 获取屏幕显示的最上方的行号
    private func getTopVisible(ratio: Float64): Int64 {
        var topHeight = this.editorKit.getOrThrow().scrollY - ratio * this.height
        if (topHeight < 0.0) {
            topHeight = 0.0
        }
        var line = getLineForVertical(topHeight) - 1
        if (line < 0) {
            return 0
        } else if (line >= lineCount){
            return lineCount - 1
        } else {
            return line
        }

    }

    // 获取屏幕显示的最下方的行号
    private func getBottomVisible(ratio: Float64): Int64 {
        var line = getLineForVertical(this.editorKit.getOrThrow().scrollY + ratio * this.height)
        if (line < 0) {
            return 0
        } else if (line >= this.lineCount){
            return this.lineCount - 1
        } else {
            return line
        }
    }

}