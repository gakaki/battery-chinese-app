package com.taobao.monitor.procedure;

/* JADX INFO: loaded from: classes2.dex */
public interface IProcedureFactory {
    IProcedure createProcedure(String str);

    IProcedure createProcedure(String str, ProcedureConfig procedureConfig);
}
