/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_haskell.lexer

internal import std.collection.*
internal import editorkit.language_base.processor.*
internal import editorkit.language_base.common.*
internal import editorkit.language_base.model.*
internal import editorkit.treesitter.*

public class HaskellProcessor <: LanguageProcessor {
    private var tokenList = ArrayList<TokenInfo<HASKELLTOKEN>>()
    private let methodArray = ["import_name", "signature", "export"] //yellow
    private let operatorArray = ["prefix_id"] //yellow
    private let variableArray = ["prefix", "quantified_variables", "annotated", "function", "list", "field_name"] //qingse
    private let leafNodeTypes = ["comment", "string"]
    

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

        var tsType = getHaskellTokenFromStr(nodeType, nameStr)
        match(parent) {
            case Some(pNode) => let pNodeIsMissing: Bool = pNode.isMissing()
                                if (!pNodeIsMissing) {
                                    if (methodArray.contains(pNode.getNodeType().toString()) && nodeType == "variable") {
                                        tsType = HASKELLTOKEN.FUNCTION
                                    } else if (variableArray.contains(pNode.getNodeType().toString()) && nodeType == "variable") {
                                        tsType = HASKELLTOKEN.QUANTIFIED_VARIABLES
                                    } else if (operatorArray.contains(pNode.getNodeType().toString()) && nodeType == "operator") {
                                        tsType = HASKELLTOKEN.SPECIFIED_OPERATORS
                                    } else if (pNode.getNodeType().toString() == "apply" && nodeType == "constructor") {
                                        tsType = HASKELLTOKEN.PRIMITIVE_TYPE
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
            let language = getLanguageFromStr("Haskell")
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