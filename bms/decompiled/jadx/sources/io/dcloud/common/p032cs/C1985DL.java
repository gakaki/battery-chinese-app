package io.dcloud.common.p032cs;

import io.dcloud.common.DHInterface.DCI;

/* JADX INFO: renamed from: io.dcloud.common.cs.DL */
/* JADX INFO: loaded from: classes2.dex */
public class C1985DL implements DCI {
    private static DCI mInstance;

    private native boolean cfn(String a, String f);

    private native boolean dtn(String a, byte[] f);

    private native byte[] lfn(String a, String f, byte[] fd);

    public static DCI getInstance() {
        if (mInstance == null) {
            mInstance = new C1985DL();
        }
        return mInstance;
    }

    @Override // io.dcloud.common.DHInterface.DCI
    /* JADX INFO: renamed from: dt */
    public boolean mo5241dt(String a, byte[] f) {
        return dtn(a, f);
    }

    @Override // io.dcloud.common.DHInterface.DCI
    /* JADX INFO: renamed from: lf */
    public byte[] mo5242lf(String a, String f, byte[] fd) {
        return lfn(a, f, fd);
    }

    @Override // io.dcloud.common.DHInterface.DCI
    /* JADX INFO: renamed from: cf */
    public boolean mo5240cf(String a, String f) {
        return cfn(a, f);
    }
}
