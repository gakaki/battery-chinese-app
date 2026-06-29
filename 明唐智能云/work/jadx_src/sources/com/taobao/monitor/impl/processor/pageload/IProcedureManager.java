package com.taobao.monitor.impl.processor.pageload;

import com.taobao.monitor.procedure.IProcedure;

/* JADX INFO: loaded from: classes2.dex */
public interface IProcedureManager {
    void setCurrentActivityProcedure(IProcedure iProcedure);

    void setCurrentFragmentProcedure(IProcedure iProcedure);

    void setCurrentLauncherProcedure(IProcedure iProcedure);
}
