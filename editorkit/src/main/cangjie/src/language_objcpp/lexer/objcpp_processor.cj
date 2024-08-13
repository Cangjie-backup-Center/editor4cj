 /* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_objcpp.lexer

internal import editorkit.language_base.processor.LanguageProcessor
internal import editorkit.language_base.common.getLanguageFromStr
internal import editorkit.language_base.common.getProcessedContent
internal import editorkit.language_base.model.TokenInfo
internal import editorkit.treesitter.Node
internal import editorkit.treesitter.Parser

public class ObjCppProcessor <: LanguageProcessor {
    private var tokenList = ArrayList<TokenInfo<OBJCPPTOKEN>>()
    private let methodArray = ["method_declaration", "call_expression", "qualified_identifier",
                               "method_definition", "function_declarator"]
    private let attrMethodArray = ["field_expression", "qualified_identifier"]
    private let typeArray = ["class_interface", "protocol_declaration", "superclass_reference",
                             "class_implementation"]
    private let leafNodeTypes = ["comment", "string_literal", "char_literal", "user_defined_literal"]
    private var typeTokenArray = ArrayList<String>()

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

        var tsType = getObjCppTokenFromStr(nodeType, nameStr)
        match(parent) {
            case Some(pNode) => let pNodeIsMissing: Bool = pNode.isMissing()
                                if (!pNodeIsMissing) {
                                    if (methodArray.contains(pNode.getNodeType().toString()) && nodeType == "identifier") {
                                        tsType = OBJCPPTOKEN.FUNCTION
                                    } else if (pNode.getNodeType().toString() == "function_declarator" && nodeType == "field_identifier") {
                                        tsType = OBJCPPTOKEN.FUNCTION
                                    } else if (attrMethodArray.contains(pNode.getNodeType().toString()) && nodeType == "field_identifier") {
                                        if (Int64(endByte+1) < source.size && source[Int64(endByte)..Int64(endByte+1)] == "(") {
                                            tsType = OBJCPPTOKEN.FUNCTION
                                        }
                                    } else if (typeArray.contains(pNode.getNodeType().toString()) && nodeType == "identifier") {
                                        tsType = OBJCPPTOKEN.TYPE_IDENTIFIER
                                    }
                                }
            case None => "none"
        }
        if (printObjCppTOKEN(tsType) == "TYPE_IDENTIFIER") {
            this.typeTokenArray.append(nameStr)
        } else if (printObjCppTOKEN(tsType) == "IDENTIFIER") {
            if (this.typeTokenArray.contains(nameStr)) {
                tsType = OBJCPPTOKEN.TYPE_IDENTIFIER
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
            let language = getLanguageFromStr("Objective-C++")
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