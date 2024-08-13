/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_racket.lexer

internal import editorkit.language_base.processor.LanguageProcessor
internal import editorkit.language_base.common.getLanguageFromStr
internal import editorkit.language_base.common.getProcessedContent
internal import editorkit.language_base.model.TokenInfo
internal import editorkit.treesitter.Node
internal import editorkit.treesitter.Parser

public class RacketProcessor <: LanguageProcessor {
    private var tokenList = ArrayList<TokenInfo<RACKETTOKEN>>()
    private var defineNameTypes = ArrayList<String>()
    private let leafNodeTypes = ["comment", "block_comment", "string", "here_string", "byte_string", "regex"]
    public func getTokenList() {
        this.tokenList
    }

    public func pushTokenList(source: String, node: Node, parent: Option<Node>): Unit {
        let nodeType = node.getNodeType().toString()
        let startByte = UIntNative(node.getStartByte())
        let endByte = UIntNative(node.getEndByte())
        let nameStr = source[Int64(startByte)..Int64(endByte)]

        if (endByte - startByte > 0 && nameStr == "\n") {
            return
        }

        var tsType = getRacketTokenFromStr(nodeType)
        if (nameStr != "case") {
            match(parent) {
                case Some(pNode) => let pNodeIsMissing: Bool = pNode.isMissing()
                                    if (!pNodeIsMissing) {
                                        if (pNode.getNodeType().toString() == "list" && nodeType == "symbol"
                                            && this.tokenList.size > 0
                                            && this.tokenList[this.tokenList.size-1].getName() == "(") {
                                            tsType = RACKETTOKEN.METHOD
                                        }
                                    }
                case None => "none"
            }
        }
        if (RACKET_KEY_ARRAY.contains(nameStr)) {
            tsType = RACKETTOKEN.OTHER_KEY
        } else if (RACKET_SPECIFIC_ARRAY.contains(nameStr)) {
            tsType = RACKETTOKEN.SPECIFIC_CHAR
        } else if (defineNameTypes.contains(nameStr)) {
            tsType = RACKETTOKEN.IDENTIFIER
        }

        if (nodeType == ")" && this.tokenList.size > 1) {
            let checkedType = printRacketTOKEN(this.tokenList[this.tokenList.size-1].getTsType())
            if (this.tokenList[this.tokenList.size-2].getName() == "(" && checkedType == "METHOD") {
                this.tokenList[this.tokenList.size-1].setTsType(RACKETTOKEN.IDENTIFIER)
            }
        }

        let curTypeStr = printRacketTOKEN(tsType)
        if (curTypeStr == "IDENTIFIER" && this.tokenList.size > 0) {
            if (["define", "define-syntax"].contains(this.tokenList[this.tokenList.size-1].getName())) {
                defineNameTypes.append(nameStr)
            }
        }

        let token = TokenInfo(startByte, endByte, nameStr, tsType)
        this.tokenList.append(token)

    }

    public override func getTokenInfoList(source: String, node: Node, parent: Option<Node>): Unit {
        if (node.isNull()) {
            return
        }

        if (!node.isMissing()) {
            if (leafNodeTypes.contains(node.getNodeType().toString())) {
                pushTokenList(source, node, parent)
                return
            }
        }

        var count: UInt32 = node.getChildCount()
        if (count == 0) {
            let leafIsMissing: Bool = node.isMissing()
            if (!node.hasError() && !leafIsMissing) {
                pushTokenList(source, node, parent)
            }
            return
        }

        for (i in 0..count) {
            var child: Node = node.getChild(i)
            getTokenInfoList(source, child, node)
        }
    }

    public func execute(spansValue: String, oldTree: Tree): Unit {
        try {
            let parser = Parser()
            let language = getLanguageFromStr("Racket")
            parser.setLanguage(language)
            let pContent = getProcessedContent(spansValue)
            var tree: Tree
            if (oldTree.isNull()) {
                tree = parser.parseString(pContent)
            } else {
                tree = parser.parseStringWithOldtree(pContent, oldTree)
            }
            let rootNode: Node = tree.getRootNode()

            this.tokenList.clear()
            getTokenInfoList(pContent, rootNode, Option<Node>.None)
            oldTree.setTree(tree.clone())
            tree.close()
            parser.close()
        } catch (e: Exception) {
            this.tokenList.clear()
        }
    }
}