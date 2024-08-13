/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_javascript.lexer

internal import editorkit.language_base.processor.LanguageProcessor
internal import editorkit.language_base.common.getLanguageFromStr
internal import editorkit.language_base.common.getProcessedContent
internal import editorkit.language_base.model.TokenInfo
internal import editorkit.treesitter.Node
internal import editorkit.treesitter.Parser

public class JavascriptProcessor <: LanguageProcessor {
    private var tokenList = ArrayList<TokenInfo<JAVASCRIPTTOKEN>>()
    private let methodArray = ["function_declaration", "call_expression"]
    private let leafNodeTypes = ["string", "regex", "comment"]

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

        var tsType = getJavascriptTokenFromStr(nodeType)
        match(parent) {
            case Some(pNode) => let pNodeIsMissing: Bool = pNode.isMissing()
                                if (!pNode.hasError() && !pNodeIsMissing) {
                                    if (methodArray.contains(pNode.getNodeType().toString()) && nodeType == "identifier") {
                                        tsType = JAVASCRIPTTOKEN.FUNCTION
                                    } else if (pNode.getNodeType().toString() == "method_definition" && nodeType == "property_identifier") {
                                        tsType = JAVASCRIPTTOKEN.FUNCTION
                                    } else if (pNode.getNodeType().toString() == "member_expression" && nodeType == "property_identifier") {
                                        if (source[Int64(endByte)..Int64(endByte+1)] == "(") {
                                            tsType = JAVASCRIPTTOKEN.FUNCTION
                                        }
                                    }
                                }

            case None => "none"
        }

        if (nodeType == "function" && this.tokenList.size > 2) {
            let isDotType = printJavascriptTOKEN(this.tokenList[this.tokenList.size-1].getTsType()) == "COLON"
            let isIdentifierType = printJavascriptTOKEN(this.tokenList[this.tokenList.size-2].getTsType()) == "IDENTIFIER"
            if (isDotType && isIdentifierType) {
                this.tokenList[this.tokenList.size-2].setTsType(JAVASCRIPTTOKEN.FUNCTION)
            }
        }

        let token = TokenInfo(startByte, endByte, nameStr, tsType)
        this.tokenList.append(token)

    }

    public override func getTokenInfoList(source: String, node: Node, parent: Option<Node>): Unit {
        if (node.isNull()) {
            return
        }

        let nodeIsMissing: Bool = node.isMissing()
        if (!node.hasError() && !nodeIsMissing) {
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
            let language = getLanguageFromStr("Javascript")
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