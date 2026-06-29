package com.amap.api.col.p1093sl;

import android.content.Context;
import io.dcloud.common.DHInterface.IApp;
import java.io.ByteArrayOutputStream;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.kw */
/* JADX INFO: compiled from: BinaryRequest.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0785kw extends AbstractC0723io {

    /* JADX INFO: renamed from: a */
    protected Context f2036a;

    /* JADX INFO: renamed from: b */
    protected C0728it f2037b;

    /* JADX INFO: renamed from: c */
    protected byte[] f2038c;

    /* JADX INFO: renamed from: c */
    public abstract byte[] mo2470c();

    /* JADX INFO: renamed from: d */
    public abstract byte[] mo2471d();

    /* JADX INFO: renamed from: e */
    protected String mo2472e() {
        return "2.1";
    }

    /* JADX INFO: renamed from: f */
    public boolean mo3071f() {
        return true;
    }

    /* JADX INFO: renamed from: h */
    protected boolean mo3073h() {
        return false;
    }

    public AbstractC0785kw(Context context, C0728it c0728it) {
        if (context != null) {
            this.f2036a = context.getApplicationContext();
        }
        this.f2037b = c0728it;
        setBinary(true);
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public Map<String, String> getParams() {
        String strM2415f = C0716ih.m2415f(this.f2036a);
        String strM2481a = C0719ik.m2481a();
        String strM2483a = C0719ik.m2483a(this.f2036a, strM2481a, "key=".concat(String.valueOf(strM2415f)));
        HashMap map = new HashMap();
        map.put("ts", strM2481a);
        map.put(IApp.ConfigProperty.CONFIG_KEY, strM2415f);
        map.put("scode", strM2483a);
        return map;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final byte[] getEntityBytes() {
        byte[] bArr = this.f2038c;
        if (bArr != null) {
            return bArr;
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        try {
            byteArrayOutputStream.write(m3067i());
            byteArrayOutputStream.write(m3068j());
            byteArrayOutputStream.write(m3069k());
            byteArrayOutputStream.write(m3070l());
            byte[] byteArray = byteArrayOutputStream.toByteArray();
            this.f2038c = byteArray;
            return byteArray;
        } catch (Throwable th) {
            try {
                C0756ju.m2870a(th, "bre", "geb");
                try {
                    byteArrayOutputStream.close();
                    return null;
                } catch (Throwable th2) {
                    C0756ju.m2870a(th2, "bre", "geb");
                    return null;
                }
            } finally {
                try {
                    byteArrayOutputStream.close();
                } catch (Throwable th3) {
                    C0756ju.m2870a(th3, "bre", "geb");
                }
            }
        }
    }

    /* JADX INFO: renamed from: i */
    private static byte[] m3067i() {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        try {
            byteArrayOutputStream.write(C0729iu.m2664a("PANDORA$"));
            byteArrayOutputStream.write(new byte[]{1});
            byteArrayOutputStream.write(new byte[]{0});
            return byteArrayOutputStream.toByteArray();
        } catch (Throwable th) {
            try {
                C0756ju.m2870a(th, "bre", "gbh");
                try {
                    byteArrayOutputStream.close();
                    return null;
                } catch (Throwable th2) {
                    C0756ju.m2870a(th2, "bre", "gbh");
                    return null;
                }
            } finally {
                try {
                    byteArrayOutputStream.close();
                } catch (Throwable th3) {
                    C0756ju.m2870a(th3, "bre", "gbh");
                }
            }
        }
    }

    /* JADX INFO: renamed from: j */
    private byte[] m3068j() {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        try {
            byteArrayOutputStream.write(new byte[]{3});
            if (mo3071f()) {
                Context context = this.f2036a;
                boolean zMo3073h = mo3073h();
                C0728it c0728it = this.f2037b;
                byte[] bArrM2486a = C0719ik.m2486a(context, zMo3073h, c0728it != null && "navi".equals(c0728it.m2633a()));
                byteArrayOutputStream.write(m3066a(bArrM2486a));
                byteArrayOutputStream.write(bArrM2486a);
            } else {
                byteArrayOutputStream.write(new byte[]{0, 0});
            }
            byte[] bArrM2664a = C0729iu.m2664a(mo2472e());
            if (bArrM2664a != null && bArrM2664a.length > 0) {
                byteArrayOutputStream.write(m3066a(bArrM2664a));
                byteArrayOutputStream.write(bArrM2664a);
            } else {
                byteArrayOutputStream.write(new byte[]{0, 0});
            }
            byte[] bArrM2664a2 = C0729iu.m2664a(mo3072g());
            if (bArrM2664a2 != null && bArrM2664a2.length > 0) {
                byteArrayOutputStream.write(m3066a(bArrM2664a2));
                byteArrayOutputStream.write(bArrM2664a2);
            } else {
                byteArrayOutputStream.write(new byte[]{0, 0});
            }
            return byteArrayOutputStream.toByteArray();
        } catch (Throwable th) {
            try {
                C0756ju.m2870a(th, "bre", "gpd");
                try {
                    byteArrayOutputStream.close();
                } catch (Throwable th2) {
                    C0756ju.m2870a(th2, "bre", "gred");
                }
                return new byte[]{0};
            } finally {
                try {
                    byteArrayOutputStream.close();
                } catch (Throwable th3) {
                    C0756ju.m2870a(th3, "bre", "gred");
                }
            }
        }
    }

    /* JADX INFO: renamed from: g */
    public String mo3072g() {
        return String.format("platform=Android&sdkversion=%s&product=%s", this.f2037b.m2636c(), this.f2037b.m2633a());
    }

    /* JADX INFO: renamed from: a */
    protected static byte[] m3066a(byte[] bArr) {
        return C0729iu.m2663a(bArr.length);
    }

    /* JADX INFO: renamed from: k */
    private byte[] m3069k() {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        try {
            byte[] bArrMo2470c = mo2470c();
            if (bArrMo2470c != null && bArrMo2470c.length != 0) {
                byteArrayOutputStream.write(new byte[]{1});
                byteArrayOutputStream.write(m3066a(bArrMo2470c));
                byteArrayOutputStream.write(bArrMo2470c);
                return byteArrayOutputStream.toByteArray();
            }
            byteArrayOutputStream.write(new byte[]{0});
            byte[] byteArray = byteArrayOutputStream.toByteArray();
            try {
                byteArrayOutputStream.close();
            } catch (Throwable th) {
                C0756ju.m2870a(th, "bre", "grrd");
            }
            return byteArray;
        } catch (Throwable th2) {
            try {
                C0756ju.m2870a(th2, "bre", "grrd");
                try {
                    byteArrayOutputStream.close();
                } catch (Throwable th3) {
                    C0756ju.m2870a(th3, "bre", "grrd");
                }
                return new byte[]{0};
            } finally {
                try {
                    byteArrayOutputStream.close();
                } catch (Throwable th4) {
                    C0756ju.m2870a(th4, "bre", "grrd");
                }
            }
        }
    }

    /* JADX INFO: renamed from: l */
    private byte[] m3070l() {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        try {
            byte[] bArrMo2471d = mo2471d();
            if (bArrMo2471d != null && bArrMo2471d.length != 0) {
                byteArrayOutputStream.write(new byte[]{1});
                byte[] bArrM2487a = C0719ik.m2487a(bArrMo2471d);
                byteArrayOutputStream.write(m3066a(bArrM2487a));
                byteArrayOutputStream.write(bArrM2487a);
                return byteArrayOutputStream.toByteArray();
            }
            byteArrayOutputStream.write(new byte[]{0});
            byte[] byteArray = byteArrayOutputStream.toByteArray();
            try {
                byteArrayOutputStream.close();
            } catch (Throwable th) {
                C0756ju.m2870a(th, "bre", "gred");
            }
            return byteArray;
        } catch (Throwable th2) {
            try {
                C0756ju.m2870a(th2, "bre", "gred");
                try {
                    byteArrayOutputStream.close();
                } catch (Throwable th3) {
                    C0756ju.m2870a(th3, "bre", "gred");
                }
                return new byte[]{0};
            } finally {
                try {
                    byteArrayOutputStream.close();
                } catch (Throwable th4) {
                    C0756ju.m2870a(th4, "bre", "gred");
                }
            }
        }
    }
}
