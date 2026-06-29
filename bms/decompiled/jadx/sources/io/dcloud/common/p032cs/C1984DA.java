package io.dcloud.common.p032cs;

import io.dcloud.common.DHInterface.DAI;

/* JADX INFO: renamed from: io.dcloud.common.cs.DA */
/* JADX INFO: loaded from: classes.dex */
public class C1984DA implements DAI {
    private static DAI mInstance;

    private native void arn(String str, Object obj);

    private native void atcn(String str, Object obj);

    public static DAI getInstance() {
        if (mInstance == null) {
            mInstance = new C1984DA();
        }
        return mInstance;
    }

    private native void scn();

    @Override // io.dcloud.common.DHInterface.DAI
    public void act(String str, Object obj) {
        atcn(str, obj);
    }

    @Override // io.dcloud.common.DHInterface.DAI
    /* JADX INFO: renamed from: ar */
    public void mo5238ar(String str, Object obj) {
        arn(str, obj);
    }

    @Override // io.dcloud.common.DHInterface.DAI
    /* JADX INFO: renamed from: sc */
    public void mo5239sc() {
        scn();
    }
}
