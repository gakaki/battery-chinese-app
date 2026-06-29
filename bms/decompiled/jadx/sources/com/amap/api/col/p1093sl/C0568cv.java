package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.col.p1093sl.C0567cu;
import com.amap.api.maps.MapsInitializer;
import com.autonavi.base.amap.mapcore.FileUtil;

/* JADX INFO: renamed from: com.amap.api.col.3sl.cv */
/* JADX INFO: compiled from: CustomStyleTextureTask.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0568cv extends AbstractRunnableC0821me {

    /* JADX INFO: renamed from: a */
    private Context f553a;

    /* JADX INFO: renamed from: b */
    private C0567cu f554b;

    /* JADX INFO: renamed from: c */
    private C0575db f555c;

    /* JADX INFO: renamed from: d */
    private a f556d;

    /* JADX INFO: renamed from: com.amap.api.col.3sl.cv$a */
    /* JADX INFO: compiled from: CustomStyleTextureTask.java */
    public interface a {
        /* JADX INFO: renamed from: a */
        void mo1294a(String str, C0575db c0575db);
    }

    /* JADX INFO: renamed from: a */
    public final void m1289a() {
        this.f553a = null;
        if (this.f554b != null) {
            this.f554b = null;
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1290a(a aVar) {
        this.f556d = aVar;
    }

    /* JADX INFO: renamed from: a */
    public final void m1291a(C0575db c0575db) {
        this.f555c = c0575db;
    }

    public C0568cv(Context context) {
        this.f553a = context;
        if (this.f554b == null) {
            this.f554b = new C0567cu(context, "");
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1292a(String str) {
        C0567cu c0567cu = this.f554b;
        if (c0567cu != null) {
            c0567cu.m1286b(str);
        }
    }

    @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
    public final void runTask() {
        String str;
        try {
            if (MapsInitializer.getNetWorkEnable()) {
                C0567cu c0567cu = this.f554b;
                if (c0567cu != null) {
                    C0567cu.a aVarD = c0567cu.m2343d();
                    if (aVarD == null || aVarD.f551a == null) {
                        str = null;
                    } else {
                        str = m1287a(this.f553a) + "/custom_texture_data";
                        m1288a(str, aVarD.f551a);
                    }
                    a aVar = this.f556d;
                    if (aVar != null) {
                        aVar.mo1294a(str, this.f555c);
                    }
                }
                C0759jx.m2885a(this.f553a, C0598dy.m1529a());
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "CustomStyleTask", "download customStyle");
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m1288a(String str, byte[] bArr) throws Throwable {
        FileUtil.writeDatasToFile(str, bArr);
    }

    /* JADX INFO: renamed from: a */
    private static String m1287a(Context context) {
        return FileUtil.getMapBaseStorage(context);
    }

    /* JADX INFO: renamed from: b */
    public final void m1293b() {
        C0596dw.m1505a().m1508a(this);
    }
}
