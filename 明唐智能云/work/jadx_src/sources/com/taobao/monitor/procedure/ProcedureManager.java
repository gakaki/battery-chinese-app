package com.taobao.monitor.procedure;

/* JADX INFO: loaded from: classes2.dex */
public class ProcedureManager implements IProcedureManager {
    private volatile IProcedure activityProcedure;
    private volatile IProcedure fragmentProcedure;
    private final IProcedure root = IProcedure.DEFAULT;
    private final IProcedure applicationProcedure = IProcedure.DEFAULT;
    private volatile IProcedure launcherProcedure = IProcedure.DEFAULT;

    public IProcedure setCurrentActivityProcedure(IProcedure iProcedure) {
        this.activityProcedure = iProcedure;
        return iProcedure;
    }

    @Override // com.taobao.monitor.procedure.IProcedureManager
    public IProcedure getCurrentActivityProcedure() {
        return this.activityProcedure;
    }

    public IProcedure setCurrentFragmentProcedure(IProcedure iProcedure) {
        this.fragmentProcedure = iProcedure;
        return iProcedure;
    }

    @Override // com.taobao.monitor.procedure.IProcedureManager
    public IProcedure getCurrentFragmentProcedure() {
        return this.fragmentProcedure;
    }

    @Override // com.taobao.monitor.procedure.IProcedureManager
    public IProcedure getCurrentProcedure() {
        if (this.launcherProcedure != null && this.launcherProcedure.isAlive()) {
            return this.launcherProcedure;
        }
        if (this.activityProcedure != null) {
            return this.activityProcedure;
        }
        if (this.fragmentProcedure != null) {
            return this.fragmentProcedure;
        }
        return this.applicationProcedure;
    }

    @Override // com.taobao.monitor.procedure.IProcedureManager
    public IProcedure getRootProcedure() {
        return this.root;
    }

    @Override // com.taobao.monitor.procedure.IProcedureManager
    public IProcedure getLauncherProcedure() {
        return this.launcherProcedure;
    }

    public IProcedure setLauncherProcedure(IProcedure iProcedure) {
        if (iProcedure == null) {
            this.launcherProcedure = IProcedure.DEFAULT;
        } else {
            this.launcherProcedure = iProcedure;
        }
        return this.launcherProcedure;
    }
}
