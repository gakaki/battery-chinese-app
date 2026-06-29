package com.taobao.monitor.procedure;

/* JADX INFO: compiled from: ProcedureFactoryProxy.java */
/* JADX INFO: loaded from: classes2.dex */
class DefaultProcedureFactory implements IProcedureFactory {
    DefaultProcedureFactory() {
    }

    @Override // com.taobao.monitor.procedure.IProcedureFactory
    public IProcedure createProcedure(String str) {
        return IProcedure.DEFAULT;
    }

    @Override // com.taobao.monitor.procedure.IProcedureFactory
    public IProcedure createProcedure(String str, ProcedureConfig procedureConfig) {
        return IProcedure.DEFAULT;
    }
}
