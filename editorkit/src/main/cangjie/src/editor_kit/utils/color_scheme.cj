/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.editor_kit.utils

internal import ohos.base.Color

public class ColorScheme {
    public ColorScheme(
        public let textColor!: Color,
        public let cursorColor!: Color,
        public let backgroundColor!: Color,
        public let gutterColor!: Color,
        public let gutterDividerColor!: Color,
        public let gutterCurrentLineNumberColor!: Color,
        public let gutterTextColor!: Color,
        public let selectedLineColor!: Color,
        public let selectionColor!: Color,
        public let suggestionQueryColor!: Color,
        public let findResultBackgroundColor!: Color,
        public let delimiterBackgroundColor!: Color,
        public let numberColor!: Color,
        public let operatorColor!: Color,
        public let keywordColor!: Color,
        public let typeColor!: Color,
        public let langConstColor!: Color,
        public let preprocessorColor!: Color,
        public let variableColor!: Color,
        public let methodColor!: Color,
        public let stringColor!: Color,
        public let commentColor!: Color,
        public let tagColor!: Color,
        public let tagNameColor!: Color,
        public let attrNameColor!: Color,
        public let attrValueColor!: Color,
        public let entityRefColor!: Color
    ) {}

    public func copy(): ColorSchemeBuilder {
        return ColorSchemeBuilder(this)
    }
}

public let DARCULA = ColorScheme(
                        textColor : Color(0xABB7C5),
                        cursorColor : Color(0xBBBBBB),
                        backgroundColor : Color(0x303030),
                        gutterColor : Color(0x313335),
                        gutterDividerColor : Color(0x555555),
                        gutterCurrentLineNumberColor : Color(0xA4A3A3),
                        gutterTextColor : Color(0x616366),
                        selectedLineColor : Color(0x3A3A3A),
                        selectionColor : Color(0x28427F),
                        suggestionQueryColor : Color(0x987DAC),
                        findResultBackgroundColor : Color(0x33654B),
                        delimiterBackgroundColor : Color(0x33654B),
                        numberColor : Color(0x6897BB),
                        operatorColor : Color(0xE8E2B7),
                        keywordColor : Color(0xEC7600),
                        typeColor : Color(0xEC7600),
                        langConstColor : Color(0xEC7600),
                        preprocessorColor : Color(0xC9C54E),
                        variableColor : Color(0x9378A7),
                        methodColor : Color(0xFEC76C),
                        stringColor : Color(0x6E875A),
                        commentColor : Color(0x66747B),
                        tagColor : Color(0xE2C077),
                        tagNameColor : Color(0xE2C077),
                        attrNameColor : Color(0xBABABA),
                        attrValueColor : Color(0xABC16D),
                        entityRefColor : Color(0x6897BB)
                    )
public let MONOKAI = ColorScheme(
                        textColor : Color(0xF8F8F8),
                        cursorColor : Color(0xBBBBBB),
                        backgroundColor : Color(0x272823),
                        gutterColor : Color(0x272823),
                        gutterDividerColor : Color(0x5B5A4F),
                        gutterCurrentLineNumberColor : Color(0xC8BBAC),
                        gutterTextColor : Color(0x5B5A4F),
                        selectedLineColor : Color(0x34352D),
                        selectionColor : Color(0x666666),
                        suggestionQueryColor : Color(0x7CE0F3),
                        findResultBackgroundColor : Color(0x5F5E5A),
                        delimiterBackgroundColor : Color(0x5F5E5A),
                        numberColor : Color(0xBB8FF8),
                        operatorColor : Color(0xF8F8F2),
                        keywordColor : Color(0xEB347E),
                        typeColor : Color(0x7FD0E4),
                        langConstColor : Color(0xEB347E),
                        preprocessorColor : Color(0xEB347E),
                        variableColor : Color(0x7FD0E4),
                        methodColor : Color(0xB6E951),
                        stringColor : Color(0xEBE48C),
                        commentColor : Color(0x89826D),
                        tagColor : Color(0xF8F8F8),
                        tagNameColor : Color(0xEB347E),
                        attrNameColor : Color(0xB6E951),
                        attrValueColor : Color(0xEBE48C),
                        entityRefColor : Color(0xBB8FF8)
                    )
public let OBSIDIAN = ColorScheme(
                        textColor : Color(0xE0E2E4),
                        cursorColor : Color(0xBBBBBB),
                        backgroundColor : Color(0x2A3134),
                        gutterColor : Color(0x2A3134),
                        gutterDividerColor : Color(0x67777B),
                        gutterCurrentLineNumberColor : Color(0xE0E0E0),
                        gutterTextColor : Color(0x859599),
                        selectedLineColor : Color(0x31393C),
                        selectionColor : Color(0x616161),
                        suggestionQueryColor : Color(0x9EC56F),
                        findResultBackgroundColor : Color(0x838177),
                        delimiterBackgroundColor : Color(0x616161),
                        numberColor : Color(0xF8CE4E),
                        operatorColor : Color(0xE7E2BC),
                        keywordColor : Color(0x9EC56F),
                        typeColor : Color(0x9EC56F),
                        langConstColor : Color(0x9EC56F),
                        preprocessorColor : Color(0x9B84B9),
                        variableColor : Color(0x6E8BAE),
                        methodColor : Color(0xE7E2BC),
                        stringColor : Color(0xDE7C2E),
                        commentColor : Color(0x808C92),
                        tagColor : Color(0xE7E2BC),
                        tagNameColor : Color(0x9EC56F),
                        attrNameColor : Color(0xE0E2E4),
                        attrValueColor : Color(0xDE7C2E),
                        entityRefColor : Color(0xF8CE4E)
                    )
public let LADIES_NIGHT = ColorScheme(
                            textColor : Color(0xE0E2E4),
                            cursorColor : Color(0xBBBBBB),
                            backgroundColor : Color(0x22282C),
                            gutterColor : Color(0x2A3134),
                            gutterDividerColor : Color(0x4F575A),
                            gutterCurrentLineNumberColor : Color(0xE0E2E4),
                            gutterTextColor : Color(0x859599),
                            selectedLineColor : Color(0x373340),
                            selectionColor : Color(0x5B2B41),
                            suggestionQueryColor : Color(0x6E8BAE),
                            findResultBackgroundColor : Color(0x8A4364),
                            delimiterBackgroundColor : Color(0x616161),
                            numberColor : Color(0x7EFBFD),
                            operatorColor : Color(0xE7E2BC),
                            keywordColor : Color(0xDA89A2),
                            typeColor : Color(0xDA89A2),
                            langConstColor : Color(0xDA89A2),
                            preprocessorColor : Color(0x9B84B9),
                            variableColor : Color(0x6EA4C7),
                            methodColor : Color(0x8FB4C5),
                            stringColor : Color(0x75D367),
                            commentColor : Color(0x808C92),
                            tagColor : Color(0xE7E2BC),
                            tagNameColor : Color(0xDA89A2),
                            attrNameColor : Color(0xE0E2E4),
                            attrValueColor : Color(0x75D367),
                            entityRefColor : Color(0x7EFBFD)
                        )
public let TOMORROW_NIGHT = ColorScheme(
                                textColor : Color(0xC6C8C6),
                                cursorColor : Color(0xBBBBBB),
                                backgroundColor : Color(0x222426),
                                gutterColor : Color(0x222426),
                                gutterDividerColor : Color(0x4B4D51),
                                gutterCurrentLineNumberColor : Color(0xFFFFFF),
                                gutterTextColor : Color(0xC6C8C6),
                                selectedLineColor : Color(0x2D2F33),
                                selectionColor : Color(0x383B40),
                                suggestionQueryColor : Color(0xEAC780),
                                findResultBackgroundColor : Color(0x4B4E54),
                                delimiterBackgroundColor : Color(0x616161),
                                numberColor : Color(0xD49668),
                                operatorColor : Color(0xCFD1CF),
                                keywordColor : Color(0xAD95B8),
                                typeColor : Color(0xAD95B8),
                                langConstColor : Color(0xAD95B8),
                                preprocessorColor : Color(0xCFD1CF),
                                variableColor : Color(0xEAC780),
                                methodColor : Color(0x87A1BB),
                                stringColor : Color(0xB7BC73),
                                commentColor : Color(0x969896),
                                tagColor : Color(0xCFD1CF),
                                tagNameColor : Color(0xAD95B8),
                                attrNameColor : Color(0xC6C8C6),
                                attrValueColor : Color(0xB7BC73),
                                entityRefColor : Color(0xD49668)
                            )
public let VISUAL_STUDIO = ColorScheme(
                                textColor : Color(0xC8C8C8),
                                cursorColor : Color(0xBBBBBB),
                                backgroundColor : Color(0x232323),
                                gutterColor : Color(0x2C2C2C),
                                gutterDividerColor : Color(0x555555),
                                gutterCurrentLineNumberColor : Color(0xFFFFFF),
                                gutterTextColor : Color(0xC6C8C6),
                                selectedLineColor : Color(0x141414),
                                selectionColor : Color(0x454464),
                                suggestionQueryColor : Color(0x4F98F7),
                                findResultBackgroundColor : Color(0x1C3D6B),
                                delimiterBackgroundColor : Color(0x616161),
                                numberColor : Color(0xBACDAB),
                                operatorColor : Color(0xDCDCDC),
                                keywordColor : Color(0x669BD1),
                                typeColor : Color(0x669BD1),
                                langConstColor : Color(0x669BD1),
                                preprocessorColor : Color(0xC49594),
                                variableColor : Color(0x9DDDFF),
                                methodColor : Color(0x71C6B1),
                                stringColor : Color(0xCE9F89),
                                commentColor : Color(0x6BA455),
                                tagColor : Color(0xDCDCDC),
                                tagNameColor : Color(0x669BD1),
                                attrNameColor : Color(0xC8C8C8),
                                attrValueColor : Color(0xCE9F89),
                                entityRefColor : Color(0xBACDAB)
                            )
public let INTELLIJ_LIGHT = ColorScheme(
                                textColor : Color(0x000000),
                                cursorColor : Color(0x000000),
                                backgroundColor : Color(0xFFFFFF),
                                gutterColor : Color(0xF2F2F2),
                                gutterDividerColor : Color(0xD4D4D4),
                                gutterCurrentLineNumberColor : Color(0x828282),
                                gutterTextColor : Color(0xADADAD),
                                selectedLineColor : Color(0xFCFAEE),
                                selectionColor : Color(0xAFD1FB),
                                suggestionQueryColor : Color(0x3A6EAE),
                                findResultBackgroundColor : Color(0xE2FEDE),
                                delimiterBackgroundColor : Color(0xA2D7D8),
                                numberColor : Color(0x284FE2),
                                operatorColor : Color(0x000000),
                                keywordColor : Color(0x1232AC),
                                typeColor : Color(0x1232AC),
                                langConstColor : Color(0x1232AC),
                                preprocessorColor : Color(0x9A892E),
                                variableColor : Color(0x7C1E8F),
                                methodColor : Color(0x286077),
                                stringColor : Color(0x377B2A),
                                commentColor : Color(0x8C8C8C),
                                tagColor : Color(0x000000),
                                tagNameColor : Color(0x1232AC),
                                attrNameColor : Color(0x2649CC),
                                attrValueColor : Color(0x377B2A),
                                entityRefColor : Color(0x264ADD)
                            )
public let SOLARIZED_LIGHT = ColorScheme(
                                textColor : Color(0x697A82),
                                cursorColor : Color(0x5C6D74),
                                backgroundColor : Color(0xFCF6E5),
                                gutterColor : Color(0xEDE8D7),
                                gutterDividerColor : Color(0xB6BAB4),
                                gutterCurrentLineNumberColor : Color(0x77878B),
                                gutterTextColor : Color(0xA5ADAB),
                                selectedLineColor : Color(0xF2EDDE),
                                selectionColor : Color(0xAFD1FB),
                                suggestionQueryColor : Color(0x5274B5),
                                findResultBackgroundColor : Color(0xE8F0D0),
                                delimiterBackgroundColor : Color(0xC1DBCD),
                                numberColor : Color(0xBC5429),
                                operatorColor : Color(0x697A82),
                                keywordColor : Color(0x89982E),
                                typeColor : Color(0x89982E),
                                langConstColor : Color(0x89982E),
                                preprocessorColor : Color(0xAE8B2D),
                                variableColor : Color(0x6D71BE),
                                methodColor : Color(0xC24480),
                                stringColor : Color(0x519F98),
                                commentColor : Color(0x96A0A1),
                                tagColor : Color(0x697A82),
                                tagNameColor : Color(0x4689CC),
                                attrNameColor : Color(0x697A82),
                                attrValueColor : Color(0x519F98),
                                entityRefColor : Color(0xBC5429)
                            )
public let ECLIPSE = ColorScheme(
                        textColor : Color(0x000000),
                        cursorColor : Color(0x000000),
                        backgroundColor : Color(0xFFFFFF),
                        gutterColor : Color(0xFFFFFF),
                        gutterDividerColor : Color(0xD4D4D4),
                        gutterCurrentLineNumberColor : Color(0x828282),
                        gutterTextColor : Color(0xADADAD),
                        selectedLineColor : Color(0xE8F2FE),
                        selectionColor : Color(0xAFD1FB),
                        suggestionQueryColor : Color(0x3A6FAD),
                        findResultBackgroundColor : Color(0xE2FEDE),
                        delimiterBackgroundColor : Color(0x7BBCFE),
                        numberColor : Color(0x0000F5),
                        operatorColor : Color(0x000000),
                        keywordColor : Color(0x800055),
                        typeColor : Color(0x800055),
                        langConstColor : Color(0x800055),
                        preprocessorColor : Color(0x9A892E),
                        variableColor : Color(0x5D1776),
                        methodColor : Color(0x000000),
                        stringColor : Color(0x2602F5),
                        commentColor : Color(0x4F7E61),
                        tagColor : Color(0x437D7E),
                        tagNameColor : Color(0x437D7E),
                        attrNameColor : Color(0x800055),
                        attrValueColor : Color(0x2602F5),
                        entityRefColor : Color(0x800055)
                    )

public class ColorSchemeBuilder {
    public ColorSchemeBuilder(
        private var _textColor: Color,
        private var _cursorColor: Color,
        private var _backgroundColor: Color,
        private var _gutterColor: Color,
        private var _gutterDividerColor: Color,
        private var _gutterCurrentLineNumberColor: Color,
        private var _gutterTextColor: Color,
        private var _selectedLineColor: Color,
        private var _selectionColor: Color,
        private var _suggestionQueryColor: Color,
        private var _findResultBackgroundColor: Color,
        private var _delimiterBackgroundColor: Color,
        private var _numberColor: Color,
        private var _operatorColor: Color,
        private var _keywordColor: Color,
        private var _typeColor: Color,
        private var _langConstColor: Color,
        private var _preprocessorColor: Color,
        private var _variableColor: Color,
        private var _methodColor: Color,
        private var _stringColor: Color,
        private var _commentColor: Color,
        private var _tagColor: Color,
        private var _tagNameColor: Color,
        private var _attrNameColor: Color,
        private var _attrValueColor: Color,
        private var _entityRefColor: Color
    ) {}

    public init(colorScheme: ColorScheme) {
        _textColor = colorScheme.textColor
        _cursorColor = colorScheme.cursorColor
        _backgroundColor = colorScheme.backgroundColor
        _gutterColor = colorScheme.gutterColor
        _gutterDividerColor = colorScheme.gutterDividerColor
        _gutterCurrentLineNumberColor = colorScheme.gutterCurrentLineNumberColor
        _gutterTextColor = colorScheme.gutterTextColor
        _selectedLineColor = colorScheme.selectedLineColor
        _selectionColor = colorScheme.selectionColor
        _suggestionQueryColor = colorScheme.suggestionQueryColor
        _findResultBackgroundColor = colorScheme.findResultBackgroundColor
        _delimiterBackgroundColor = colorScheme.delimiterBackgroundColor
        _numberColor = colorScheme.numberColor
        _operatorColor = colorScheme.operatorColor
        _keywordColor = colorScheme.keywordColor
        _typeColor = colorScheme.typeColor
        _langConstColor = colorScheme.langConstColor
        _preprocessorColor = colorScheme.preprocessorColor
        _variableColor = colorScheme.variableColor
        _methodColor = colorScheme.methodColor
        _stringColor = colorScheme.stringColor
        _commentColor = colorScheme.commentColor
        _tagColor = colorScheme.tagColor
        _tagNameColor = colorScheme.tagNameColor
        _attrNameColor = colorScheme.attrNameColor
        _attrValueColor = colorScheme.attrValueColor
        _entityRefColor = colorScheme.entityRefColor
    }

    public static func default(): ColorSchemeBuilder {
        return DARCULA.copy()
    }

    public func build(): ColorScheme {
        return ColorScheme(
            textColor: _textColor,
            cursorColor: _cursorColor,
            backgroundColor: _backgroundColor,
            gutterColor: _gutterColor,
            gutterDividerColor: _gutterDividerColor,
            gutterCurrentLineNumberColor: _gutterCurrentLineNumberColor,
            gutterTextColor: _gutterTextColor,
            selectedLineColor: _selectedLineColor,
            selectionColor: _selectionColor,
            suggestionQueryColor: _suggestionQueryColor,
            findResultBackgroundColor: _findResultBackgroundColor,
            delimiterBackgroundColor: _delimiterBackgroundColor,
            numberColor: _numberColor,
            operatorColor: _operatorColor,
            keywordColor: _keywordColor,
            typeColor: _typeColor,
            langConstColor: _langConstColor,
            preprocessorColor: _preprocessorColor,
            variableColor: _variableColor,
            methodColor: _methodColor,
            stringColor: _stringColor,
            commentColor: _commentColor,
            tagColor: _tagColor,
            tagNameColor: _tagNameColor,
            attrNameColor: _attrNameColor,
            attrValueColor: _attrValueColor,
            entityRefColor: _entityRefColor
        )
    }

    public func setTextColor(color: Color): This {
        _textColor = color
        return this
    }

    public func setCursorColor(color: Color): This {
        _cursorColor = color
        return this
    }

    public func setBackgroundColor(color: Color): This {
        _backgroundColor = color
        return this
    }

    public func setGutterColor(color: Color): This {
        _gutterColor = color
        return this
    }

    public func setGutterDividerColor(color: Color): This {
        _gutterDividerColor = color
        return this
    }

    public func setGutterCurrentLineNumberColor(color: Color): This {
        _gutterCurrentLineNumberColor = color
        return this
    }

    public func setGutterTextColor(color: Color): This {
        _gutterTextColor = color
        return this
    }

    public func setSelectedLineColor(color: Color): This {
        _selectedLineColor = color
        return this
    }

    public func setSelectionColor(color: Color): This {
        _selectionColor = color
        return this
    }

    public func setSuggestionQueryColor(color: Color): This {
        _suggestionQueryColor = color
        return this
    }

    public func setFindResultBackgroundColor(color: Color): This {
        _findResultBackgroundColor = color
        return this
    }

    public func setDelimiterBackgroundColor(color: Color): This {
        _delimiterBackgroundColor = color
        return this
    }

    public func setNumberColor(color: Color): This {
        _numberColor = color
        return this
    }

    public func setOperatorColor(color: Color): This {
        _operatorColor = color
        return this
    }

    public func setKeywordColor(color: Color): This {
        _keywordColor = color
        return this
    }

    public func setTypeColor(color: Color): This {
        _typeColor = color
        return this
    }

    public func setLangConstColor(color: Color): This {
        _langConstColor = color
        return this
    }

    public func setPreprocessorColor(color: Color): This {
        _preprocessorColor = color
        return this
    }

    public func setVariableColor(color: Color): This {
        _variableColor = color
        return this
    }

    public func setMethodColor(color: Color): This {
        _methodColor = color
        return this
    }

    public func setStringColor(color: Color): This {
        _stringColor = color
        return this
    }

    public func setCommentColor(color: Color): This {
        _commentColor = color
        return this
    }

    public func setTagColor(color: Color): This {
        _tagColor = color
        return this
    }

    public func setTagNameColor(color: Color): This {
        _tagNameColor = color
        return this
    }

    public func setAttrNameColor(color: Color): This {
        _attrNameColor = color
        return this
    }

    public func setAttrValueColor(color: Color): This {
        _attrValueColor = color
        return this
    }

    public func setEntityRefColor(color: Color): This {
        _entityRefColor = color
        return this
    }
}

