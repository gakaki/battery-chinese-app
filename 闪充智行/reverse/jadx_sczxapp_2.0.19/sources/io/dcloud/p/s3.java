package io.dcloud.p;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import io.dcloud.sdk.core.DCloudAOLManager;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public abstract class s3 extends DCloudAOLManager {
    public static void a(Context context, DCloudAOLManager.InitConfig initConfig, s1 s1Var) {
        if (context == null || initConfig == null) {
            throw new NullPointerException("context or config is null");
        }
        if (((context instanceof Activity) || (context instanceof Application)) && !DCloudAOLManager.f839c.get()) {
            DCloudAOLManager.f839c.set(true);
            if (DCloudAOLManager.b == null) {
                r0 r0VarD = r0.d();
                r0VarD.b(context);
                r0VarD.a(initConfig);
                r0VarD.a(s1Var);
                DCloudAOLManager.b = r0VarD;
                r0VarD.e();
                r0VarD.a(context);
            }
        }
    }

    public static boolean a() {
        return e.b().c().size() > 1;
    }
}
