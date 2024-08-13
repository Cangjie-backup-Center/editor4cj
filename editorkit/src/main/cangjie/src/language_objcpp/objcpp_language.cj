/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_objcpp

internal import editorkit.language_base.Language
internal import editorkit.language_objcpp.lexer.ObjCppStyler

public class ObjCppLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): ObjCppStyler {
        ObjCppStyler(this.languageName)
    }
}