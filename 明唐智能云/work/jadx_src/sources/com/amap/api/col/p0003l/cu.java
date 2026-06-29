package com.amap.api.col.p0003l;

import android.content.Context;
import com.amap.api.col.p0003l.ct;
import com.amap.api.maps.MapsInitializer;
import com.autonavi.base.amap.mapcore.FileUtil;

/* JADX INFO: compiled from: CustomStyleTextureTask.java */
/* JADX INFO: loaded from: classes.dex */
public final class cu extends je {
    private Context a;
    private ct b;
    private da c;
    private a d;

    /* JADX INFO: compiled from: CustomStyleTextureTask.java */
    public interface a {
        void a(String str, da daVar);
    }

    public cu(Context context) {
        this.a = context;
        if (this.b == null) {
            this.b = new ct(context, "");
        }
    }

    public final void a(String str) {
        ct ctVar = this.b;
        if (ctVar != null) {
            ctVar.b(str);
        }
    }

    @Override // com.amap.api.col.p0003l.je
    public final void runTask() {
        try {
            if (MapsInitializer.getNetWorkEnable()) {
                if (this.b != null) {
                    ct.a aVarD = this.b.d();
                    String str = null;
                    if (aVarD != null && aVarD.a != null) {
                        str = a(this.a) + "/custom_texture_data";
                        a(str, aVarD.a);
                    }
                    if (this.d != null) {
                        this.d.a(str, this.c);
                    }
                }
                gy.a(this.a, dx.a());
            }
        } catch (Throwable th) {
            gy.b(th, "CustomStyleTask", "download customStyle");
            th.printStackTrace();
        }
    }

    private static void a(String str, byte[] bArr) throws Throwable {
        FileUtil.writeDatasToFile(str, bArr);
    }

    private static String a(Context context) {
        return FileUtil.getMapBaseStorage(context);
    }

    public final void a() {
        this.a = null;
        if (this.b != null) {
            this.b = null;
        }
    }

    public final void b() {
        dv.a().a(this);
    }

    public final void a(a aVar) {
        this.d = aVar;
    }

    public final void a(da daVar) {
        this.c = daVar;
    }
}
