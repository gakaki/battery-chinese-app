package com.taobao.monitor.performance;

/* JADX INFO: loaded from: classes2.dex */
public class APMAdapterFactoryProxy implements IApmAdapterFactory {
    private static final APMAdapterFactoryProxy INSTANCE = new APMAdapterFactoryProxy();
    private IApmAdapterFactory remoteFactory = new DefaultApmAdapterFactory();

    private APMAdapterFactoryProxy() {
    }

    @Override // com.taobao.monitor.performance.IApmAdapterFactory
    public IWXApmAdapter createApmAdapter() {
        return this.remoteFactory.createApmAdapter();
    }

    @Override // com.taobao.monitor.performance.IApmAdapterFactory
    public IWXApmAdapter createApmAdapterByType(String str) {
        return this.remoteFactory.createApmAdapterByType(str);
    }

    public void setFactory(IApmAdapterFactory iApmAdapterFactory) {
        this.remoteFactory = iApmAdapterFactory;
    }

    public static APMAdapterFactoryProxy instance() {
        return INSTANCE;
    }
}
