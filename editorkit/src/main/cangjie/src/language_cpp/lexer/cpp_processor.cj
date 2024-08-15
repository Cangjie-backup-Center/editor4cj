/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_cpp.lexer

internal import editorkit.language_base.processor.LanguageProcessor
internal import editorkit.language_base.model.TokenInfo
internal import editorkit.treesitter.Node
internal import editorkit.treesitter.Parser

public class CppProcessor <: LanguageProcessor {
    private var tokenList = ArrayList<TokenInfo<CPPTOKEN>>()
    private let methodArray = ["function_declarator", "call_expression"]
    private let attrMethodArray = ["field_initializer", "field_expression"]
    private let leafNodeTypes = ["raw_string_literal", "string_literal", "comment"]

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

        var tsType = getCppTokenFromStr(nodeType, nameStr)
        match(parent) {
            case Some(pNode) => let pNodeIsMissing: Bool = pNode.isMissing()
                                if (!pNode.hasError() && !pNodeIsMissing) {
                                    if (methodArray.contains(pNode.getNodeType().toString()) && nodeType == "identifier") {
                                        tsType = CPPTOKEN.FUNCTION
                                    } else if (pNode.getNodeType().toString() == "function_declarator" && nodeType == "field_identifier") {
                                        tsType = CPPTOKEN.FUNCTION
                                    } else if (attrMethodArray.contains(pNode.getNodeType().toString()) && nodeType == "field_identifier") {
                                        if (source[Int64(endByte)..Int64(endByte+1)] == "(") {
                                            tsType = CPPTOKEN.FUNCTION
                                        }
                                    } else if (pNode.getNodeType().toString() == "init_declarator" && nodeType == "identifier") {
                                        if (source[Int64(endByte)..Int64(endByte+1)] == "(") {
                                            tsType = CPPTOKEN.FUNCTION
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

    public func lexer(spansValue: String, oldTree: Tree, languageName: String): Unit {
        this.tokenList.clear()
        if (!super.execute(spansValue, oldTree, languageName)) {
            this.tokenList.clear()
        }
    }
}