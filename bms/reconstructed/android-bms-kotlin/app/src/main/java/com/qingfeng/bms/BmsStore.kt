package com.qingfeng.bms

import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow

object BmsStore {
    private val mutableState = MutableStateFlow(BmsUiState())
    val state: StateFlow<BmsUiState> = mutableState.asStateFlow()

    fun update(reducer: (BmsUiState) -> BmsUiState) {
        mutableState.value = reducer(mutableState.value)
    }

    fun resetConnection(status: String = "已断开") {
        update {
            it.copy(
                isScanning = false,
                isConnected = false,
                currentDeviceName = "",
                statusLine = status,
                serviceId = "",
                notifyCharacteristicId = "",
                writeCharacteristicId = "",
            )
        }
    }
}
