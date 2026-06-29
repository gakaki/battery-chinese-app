package com.taobao.monitor.procedure;

/* JADX INFO: loaded from: classes2.dex */
public interface IProcedureManager {
    IProcedure getCurrentActivityProcedure();

    IProcedure getCurrentFragmentProcedure();

    IProcedure getCurrentProcedure();

    IProcedure getLauncherProcedure();

    IProcedure getRootProcedure();
}
