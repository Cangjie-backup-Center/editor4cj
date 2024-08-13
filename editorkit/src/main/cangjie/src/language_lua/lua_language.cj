/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_lua

internal import editorkit.language_base.Language
internal import editorkit.language_lua.lexer.LuaStyler

public class LuaLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): LuaStyler {
        LuaStyler(this.languageName)
    }
}