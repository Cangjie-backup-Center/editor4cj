/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.treesitter

public class Parser {
    private let parser: CPointer<Unit>

    public init() {
        this.parser = cjtsParserNew()
    }

    public func setLanguage(language: CPointer<Unit>): Bool {
        cjtsParserSetLanguage(this.parser, language)
    }

    public func parseString(content: String): Tree {
        let sourceCode: CString = unsafe { LibC.mallocCString(content) }
        let sourceLen: UInt32 = UInt32(sourceCode.size())
        let tree = cjtsParserParseString(this.parser, CPointer<Unit>(), sourceCode, sourceLen)
        let cjTree = Tree(tree)
        unsafe { LibC.free(sourceCode) }
        cjTree
    }

    public func parseStringWithOldtree(content: String, oldTree: Tree): Tree {
        let sourceCode: CString = unsafe { LibC.mallocCString(content) }
        let sourceLen: UInt32 = UInt32(sourceCode.size())
        var length: UInt32 = 0
        var pOldTree: CPointer<Unit> = oldTree.clone()
        var oldRange: TSRange = TSRange()
        var inputEdit: TSInputEdit = TSInputEdit(oldRange.start_byte, oldRange.end_byte, oldRange.end_byte, oldRange.start_point, oldRange.end_point, oldRange.end_point)
        cjtsTreeEdit(pOldTree, inputEdit)
        let tree = cjtsParserParseString(this.parser, pOldTree, sourceCode, sourceLen)
        let cjTree = Tree(tree)
        unsafe { LibC.free(sourceCode) }
        unsafe { LibC.free(pOldTree) }
        cjTree
    }

    public func close() {
        cjtsParserDelete(this.parser)
    }

    public func getParser() {
        parser
    }
}