/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.treesitter

public class Node {
    private let node: TSNode

    public init(node: TSNode) {
        this.node = node
    }

    public func isNull(): Bool {
        cjtsNodeIsNull(this.node)
    }

    public func getChild(child_index: UInt32): Node {
        let child = cjtsNodeChild(this.node, child_index)
        Node(child)
    }

    public func getChildCount(): UInt32 {
        cjtsNodeChildCount(this.node)
    }

    public func getStartByte(): UInt32 {
        cjtsNodeStartByte(this.node)
    }

    public func getEndByte(): UInt32 {
        cjtsNodeEndByte(this.node)
    }

    public func getNodeType(): String {
        cjtsNodeType(this.node)
    }

    public func hasError(): Bool {
        cjtsNodeHasError(this.node)
    }

    public func isMissing(): Bool {
        cjtsNodeIsMissing(this.node)
    }

    public func walk(): TreeCursor {
        let cursor = cjtsTreeCursorNew(this.node)
        TreeCursor(cursor);
    }

    public func getNode() {
        this.node
    }
}