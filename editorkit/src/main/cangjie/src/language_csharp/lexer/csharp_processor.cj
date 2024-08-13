/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_csharp.lexer

internal import editorkit.language_base.processor.LanguageProcessor
internal import editorkit.language_base.common.getLanguageFromStr
internal import editorkit.language_base.common.getProcessedContent
internal import editorkit.language_base.model.TokenInfo
internal import editorkit.treesitter.Node
internal import editorkit.treesitter.Parser

public class CSharpProcessor <: LanguageProcessor {
    private var tokenList = ArrayList<TokenInfo<CSHARPTOKEN>>()
    private let methodArray = ["constructor_declaration", "local_function_statement", "method_declaration",
                               "object_creation_expression"]
    private let attrMethodArray = ["member_access_expression", "qualified_name"]
    private let leafNodeTypes = ["string_literal", "character_literal", "comment"]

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

        var tsType = getCSharpTokenFromStr(nodeType)
        match(parent) {
            case Some(pNode) => let pNodeIsMissing: Bool = pNode.isMissing()
                                if (!pNode.hasError() && !pNodeIsMissing) {
                                    let isIfProcessor: Bool = pNode.getNodeType().toString() == "if_directive" && nodeType == "if"
                                    let isElseProcessor: Bool = pNode.getNodeType().toString() == "else_directive" && nodeType == "else"
                                    let isElifProcessor: Bool = pNode.getNodeType().toString() == "elif_directive" && nodeType == "elif"
                                    if (isIfProcessor || isElseProcessor || isElifProcessor) {
                                        tsType = CSHARPTOKEN.PREPROCESSOR
                                    } else if (methodArray.contains(pNode.getNodeType().toString()) && nodeType == "identifier") {
                                        tsType = CSHARPTOKEN.FUNCTION
                                    } else if (["array_type", "variable_declaration"].contains(pNode.getNodeType().toString()) && nodeType == "identifier") {
                                        tsType = CSHARPTOKEN.PREDEFINED_TYPE
                                    } else if (attrMethodArray.contains(pNode.getNodeType().toString()) && nodeType == "identifier") {
                                        if (source[Int64(endByte)..Int64(endByte+1)] == "(") {
                                            tsType = CSHARPTOKEN.FUNCTION
                                        }
                                    }
                                }

            case None => "none"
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
            let language = getLanguageFromStr("C#")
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