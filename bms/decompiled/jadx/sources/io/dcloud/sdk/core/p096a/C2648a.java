package io.dcloud.sdk.core.p096a;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import io.dcloud.p058h.p066c.C2482a;
import io.dcloud.p058h.p066c.p070c.p076c.InterfaceC2508c;
import io.dcloud.sdk.core.DCloudAOLManager;
import io.dcloud.sdk.core.p097b.C2649a;

/* JADX INFO: renamed from: io.dcloud.sdk.core.a.a */
/* JADX INFO: loaded from: classes.dex */
public class C2648a extends DCloudAOLManager {
    /* JADX INFO: renamed from: a */
    public static void m7403a(Context context, DCloudAOLManager.InitConfig initConfig, InterfaceC2508c interfaceC2508c) {
        if (context == null || initConfig == null) {
            throw new NullPointerException("context or config is null");
        }
        if (((context instanceof Activity) || (context instanceof Application)) && !DCloudAOLManager.f7082c.get()) {
            DCloudAOLManager.f7082c.set(true);
            if (DCloudAOLManager.f7081b == null) {
                C2482a c2482aM6616d = C2482a.m6616d();
                c2482aM6616d.m6622b(context);
                c2482aM6616d.m6620a(initConfig);
                c2482aM6616d.m6619a(interfaceC2508c);
                DCloudAOLManager.f7081b = c2482aM6616d;
                c2482aM6616d.m6624e();
                c2482aM6616d.m6618a(context);
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public static boolean m7404a() {
        return C2649a.m7407b().m7413c().size() > 1;
    }
}
