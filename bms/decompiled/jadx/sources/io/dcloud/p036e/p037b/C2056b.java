package io.dcloud.p036e.p037b;

import android.app.Application;
import io.dcloud.common.DHInterface.IConfusionMgr;
import io.dcloud.common.DHInterface.INativeAppInfo;
import io.dcloud.p036e.p038c.C2063b;
import java.lang.ref.SoftReference;

/* JADX INFO: renamed from: io.dcloud.e.b.b */
/* JADX INFO: loaded from: classes.dex */
public class C2056b implements INativeAppInfo {

    /* JADX INFO: renamed from: a */
    private IConfusionMgr f5316a;

    /* JADX INFO: renamed from: b */
    private SoftReference<Application> f5317b;

    public C2056b(Application application) {
        m5639a(application);
        m5640a(this.f5316a);
    }

    /* JADX INFO: renamed from: a */
    private void m5639a(Application application) {
        this.f5317b = new SoftReference<>(application);
    }

    @Override // io.dcloud.common.DHInterface.INativeAppInfo
    public IConfusionMgr getCofusionMgr() {
        return this.f5316a;
    }

    @Override // io.dcloud.common.DHInterface.INativeAppInfo
    public Application getApplication() {
        SoftReference<Application> softReference = this.f5317b;
        if (softReference != null) {
            return softReference.get();
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    private void m5640a(IConfusionMgr iConfusionMgr) {
        if (iConfusionMgr == null) {
            iConfusionMgr = C2063b.m5732c();
        }
        this.f5316a = iConfusionMgr;
    }
}
