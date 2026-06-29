package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.col.p1093sl.C0565cs;
import com.amap.api.maps.MapsInitializer;
import com.autonavi.base.amap.api.mapcore.IAMapDelegate;
import com.autonavi.base.amap.mapcore.FileUtil;
import java.io.File;
import java.util.Arrays;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ct */
/* JADX INFO: compiled from: CustomStyleTask.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0566ct extends AbstractRunnableC0821me {

    /* JADX INFO: renamed from: a */
    private Context f543a;

    /* JADX INFO: renamed from: b */
    private IAMapDelegate f544b;

    /* JADX INFO: renamed from: c */
    private C0565cs f545c;

    /* JADX INFO: renamed from: d */
    private String f546d;

    /* JADX INFO: renamed from: e */
    private String f547e;

    /* JADX INFO: renamed from: g */
    private String f548g;

    /* JADX INFO: renamed from: h */
    private a f549h;

    /* JADX INFO: renamed from: i */
    private int f550i;

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ct$a */
    /* JADX INFO: compiled from: CustomStyleTask.java */
    public interface a {
        /* JADX INFO: renamed from: a */
        void mo1283a(byte[] bArr, int i);

        /* JADX INFO: renamed from: b */
        void mo1284b(byte[] bArr, int i);
    }

    /* JADX INFO: renamed from: a */
    public final void m1280a() {
        this.f543a = null;
        if (this.f545c != null) {
            this.f545c = null;
        }
    }

    public C0566ct(Context context, a aVar, int i, String str) {
        this.f546d = null;
        this.f547e = null;
        this.f548g = null;
        this.f543a = context;
        this.f549h = aVar;
        this.f550i = i;
        if (this.f545c == null) {
            this.f545c = new C0565cs(context, "", i != 0);
        }
        this.f545c.m1272b(str);
        StringBuilder sb = new StringBuilder();
        sb.append(i);
        sb.append(str == null ? "" : str);
        sb.append(".amapstyle");
        this.f546d = sb.toString();
        this.f547e = context.getCacheDir().getPath();
    }

    public C0566ct(Context context, IAMapDelegate iAMapDelegate) {
        this.f546d = null;
        this.f547e = null;
        this.f548g = null;
        this.f550i = 0;
        this.f543a = context;
        this.f544b = iAMapDelegate;
        if (this.f545c == null) {
            this.f545c = new C0565cs(context, "");
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1281a(String str) {
        C0565cs c0565cs = this.f545c;
        if (c0565cs != null) {
            c0565cs.m1274c(str);
        }
        this.f548g = str;
    }

    /* JADX INFO: renamed from: b */
    private byte[] m1278b(String str) {
        if (str == null || this.f547e == null) {
            return null;
        }
        return FileUtil.readFileContents(this.f547e + File.separator + str);
    }

    /* JADX INFO: renamed from: a */
    private void m1277a(String str, byte[] bArr) {
        if (str == null || bArr == null || this.f547e == null) {
            return;
        }
        FileUtil.saveFileContents(this.f547e + File.separator + str, bArr);
    }

    /* JADX INFO: renamed from: c */
    private String m1279c(String str) {
        if (str == null) {
            return null;
        }
        Object objM1483b = C0594du.m1483b(this.f543a, "amap_style_config", "lastModified".concat(String.valueOf(str)), "");
        if (!(objM1483b instanceof String) || objM1483b == "") {
            return null;
        }
        return (String) objM1483b;
    }

    /* JADX INFO: renamed from: a */
    private void m1276a(String str, String str2) {
        if (str == null || str2 == null) {
            return;
        }
        C0594du.m1482a(this.f543a, "amap_style_config", "lastModified".concat(String.valueOf(str)), str2);
    }

    @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
    public final void runTask() {
        JSONObject jSONObject;
        try {
            if (MapsInitializer.getNetWorkEnable()) {
                if (this.f545c != null) {
                    String str = this.f548g + this.f546d;
                    String strM1279c = m1279c(str);
                    if (strM1279c != null) {
                        this.f545c.m1275d(strM1279c);
                    }
                    byte[] bArrM1278b = m1278b(str);
                    a aVar = this.f549h;
                    if (aVar != null && bArrM1278b != null) {
                        aVar.mo1283a(bArrM1278b, this.f550i);
                    }
                    C0565cs.a aVarD = this.f545c.m2343d();
                    if (aVarD != null && aVarD.f539a != null) {
                        try {
                            jSONObject = new JSONObject(new String(aVarD.f539a));
                        } catch (JSONException unused) {
                            jSONObject = null;
                        }
                        if (jSONObject == null) {
                            if (this.f549h == null) {
                                IAMapDelegate iAMapDelegate = this.f544b;
                                if (iAMapDelegate != null) {
                                    iAMapDelegate.setCustomMapStyle(iAMapDelegate.getMapConfig().isCustomStyleEnable(), aVarD.f539a);
                                }
                            } else if (!Arrays.equals(aVarD.f539a, bArrM1278b)) {
                                this.f549h.mo1284b(aVarD.f539a, this.f550i);
                            }
                            m1277a(str, aVarD.f539a);
                            m1276a(str, aVarD.f541c);
                        }
                    }
                }
                C0759jx.m2885a(this.f543a, C0598dy.m1529a());
                IAMapDelegate iAMapDelegate2 = this.f544b;
                if (iAMapDelegate2 != null) {
                    iAMapDelegate2.setRunLowFrame(false);
                }
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "CustomStyleTask", "download customStyle");
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m1282b() {
        C0596dw.m1505a().m1508a(this);
    }
}
