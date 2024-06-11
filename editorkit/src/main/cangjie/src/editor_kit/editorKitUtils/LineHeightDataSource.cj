package editor_kit.editorKitUtils

from ohos import component.*
from std import collection.*

public class LineHeightDataSource <: IDataSource<Float64> {
    public LineHeightDataSource(var data_: ArrayList<Float64>) {}
    public var listenerOp: Option<DataChangeListener> = None

    public func totalCount(): Int64 {
        return data_.size
    }

    public func getData(): ArrayList<Float64> {
        return data_
    }

    public func getData(index: Int64): Float64 {
        return data_[index]
    }

    public func setData(data: ArrayList<Float64>): Unit {
        data_ = data
    }

    public func onRegisterDataChangeListener(listener: DataChangeListener): Unit {
        listenerOp = listener
    }

    public func onUnregisterDataChangeListener(listener: DataChangeListener): Unit {
        listenerOp = None
    }

    public func notifyChange(): Unit {
        let listener: DataChangeListener = listenerOp.getOrThrow()
        listener.onDataReloaded()
    }
}

public func getLineHeightDS(): LineHeightDataSource
{
    let dataSourceLineHeight: LineHeightDataSource = LineHeightDataSource(ArrayList<Float64>())
    return dataSourceLineHeight
}