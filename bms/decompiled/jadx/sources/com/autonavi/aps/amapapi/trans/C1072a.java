package com.autonavi.aps.amapapi.trans;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.AbstractC0792lc;
import com.amap.api.col.p1093sl.AbstractRunnableC0821me;
import com.amap.api.col.p1093sl.C0717ii;
import com.amap.api.col.p1093sl.C0784kv;
import com.amap.api.col.p1093sl.C0820md;
import com.autonavi.aps.amapapi.C1054d;
import com.autonavi.aps.amapapi.utils.C1078a;
import com.autonavi.aps.amapapi.utils.C1085h;
import com.autonavi.aps.amapapi.utils.C1086i;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.adapter.util.DeviceInfo;
import java.net.URL;
import java.util.ArrayList;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.trans.a */
/* JADX INFO: compiled from: AMapDnsManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1072a {

    /* JADX INFO: renamed from: a */
    public static int f4239a = 1;

    /* JADX INFO: renamed from: b */
    public static int f4240b = 2;

    /* JADX INFO: renamed from: e */
    private static C1072a f4241e;

    /* JADX INFO: renamed from: j */
    private Context f4248j;

    /* JADX INFO: renamed from: k */
    private String f4249k;

    /* JADX INFO: renamed from: c */
    private long f4242c = 0;

    /* JADX INFO: renamed from: d */
    private boolean f4243d = false;

    /* JADX INFO: renamed from: f */
    private ArrayList<String> f4244f = new ArrayList<>();

    /* JADX INFO: renamed from: g */
    private C1054d f4245g = new C1054d();

    /* JADX INFO: renamed from: h */
    private C1054d f4246h = new C1054d();

    /* JADX INFO: renamed from: i */
    private long f4247i = 120000;

    /* JADX INFO: renamed from: l */
    private boolean f4250l = false;

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public C1054d m4513b(int i) {
        return i == f4240b ? this.f4246h : this.f4245g;
    }

    /* JADX INFO: renamed from: c */
    private static String m4518c(int i) {
        return i == f4240b ? "last_ip_6" : "last_ip_4";
    }

    /* JADX INFO: renamed from: a */
    public static synchronized C1072a m4510a(Context context) {
        if (f4241e == null) {
            f4241e = new C1072a(context);
        }
        return f4241e;
    }

    private C1072a(Context context) {
        this.f4248j = context;
    }

    /* JADX INFO: renamed from: a */
    public final String m4523a(C1075d c1075d, int i) {
        try {
            if (C1078a.m4595q() && c1075d != null) {
                String url = c1075d.getURL();
                String host = new URL(url).getHost();
                if (!"http://abroad.apilocate.amap.com/mobile/binary".equals(url) && !"abroad.apilocate.amap.com".equals(host)) {
                    String str = "apilocate.amap.com".equalsIgnoreCase(host) ? "httpdns.apilocate.amap.com" : host;
                    if (!C0717ii.m2464g(str)) {
                        return null;
                    }
                    String strM4520e = m4520e(i);
                    if (!TextUtils.isEmpty(strM4520e)) {
                        c1075d.m4543c(url.replace(host, strM4520e));
                        c1075d.getRequestHead().put("host", str);
                        c1075d.m4545d(str);
                        c1075d.setIPV6Request(i == f4240b);
                        return strM4520e;
                    }
                }
            }
        } catch (Throwable unused) {
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    public final void m4524a(int i) {
        if (!m4513b(i).m4281e()) {
            this.f4244f.add(m4513b(i).m4276b());
            m4519d(i);
            m4515b(true, i);
            return;
        }
        m4519d(i);
    }

    /* JADX INFO: renamed from: a */
    public final void m4525a(boolean z, int i) {
        m4513b(i).m4278b(z);
        if (z) {
            String strM4279c = m4513b(i).m4279c();
            String strM4276b = m4513b(i).m4276b();
            if (TextUtils.isEmpty(strM4276b) || strM4276b.equals(strM4279c)) {
                return;
            }
            SharedPreferences.Editor editorM4690a = C1086i.m4690a(this.f4248j, "cbG9jaXA");
            C1086i.m4697a(editorM4690a, m4518c(i), strM4276b);
            C1086i.m4693a(editorM4690a);
        }
    }

    /* JADX INFO: renamed from: d */
    private void m4519d(int i) {
        if (m4513b(i).m4280d()) {
            SharedPreferences.Editor editorM4690a = C1086i.m4690a(this.f4248j, "cbG9jaXA");
            C1086i.m4694a(editorM4690a, m4518c(i));
            C1086i.m4693a(editorM4690a);
            m4513b(i).m4273a(false);
        }
    }

    /* JADX INFO: renamed from: e */
    private String m4520e(int i) {
        String str;
        int i2 = 0;
        m4515b(false, i);
        String[] strArrM4275a = m4513b(i).m4275a();
        if (strArrM4275a != null && strArrM4275a.length > 0) {
            int length = strArrM4275a.length;
            while (true) {
                if (i2 >= length) {
                    str = null;
                    break;
                }
                str = strArrM4275a[i2];
                if (!this.f4244f.contains(str)) {
                    break;
                }
                i2++;
            }
            if (TextUtils.isEmpty(str)) {
                return null;
            }
            m4513b(i).m4272a(str);
            return str;
        }
        m4522g(i);
        return m4513b(i).m4276b();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: f */
    public void m4521f(int i) {
        if (m4513b(i).m4275a() == null || m4513b(i).m4275a().length <= 0) {
            return;
        }
        String str = m4513b(i).m4275a()[0];
        if (str.equals(this.f4249k) || this.f4244f.contains(str)) {
            return;
        }
        this.f4249k = str;
        SharedPreferences.Editor editorM4690a = C1086i.m4690a(this.f4248j, "cbG9jaXA");
        C1086i.m4697a(editorM4690a, m4518c(i), str);
        C1086i.m4693a(editorM4690a);
    }

    /* JADX INFO: renamed from: g */
    private void m4522g(int i) {
        String strM4692a = C1086i.m4692a(this.f4248j, "cbG9jaXA", m4518c(i), (String) null);
        if (TextUtils.isEmpty(strM4692a) || this.f4244f.contains(strM4692a)) {
            return;
        }
        m4513b(i).m4272a(strM4692a);
        m4513b(i).m4277b(strM4692a);
        m4513b(i).m4273a(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public static boolean m4516b(String[] strArr, String[] strArr2) {
        if (strArr == null || strArr.length == 0 || strArr2 == null || strArr2.length == 0 || strArr.length != strArr2.length) {
            return false;
        }
        int length = strArr.length;
        for (int i = 0; i < length; i++) {
            if (!strArr[i].equals(strArr2[i])) {
                return false;
            }
        }
        return true;
    }

    /* JADX WARN: Removed duplicated region for block: B:12:0x0017 A[Catch: all -> 0x008e, TRY_LEAVE, TryCatch #0 {, blocks: (B:4:0x0003, B:6:0x0009, B:10:0x000f, B:12:0x0017, B:21:0x0031, B:23:0x004b, B:24:0x0080), top: B:32:0x0003 }] */
    /* JADX WARN: Removed duplicated region for block: B:23:0x004b A[Catch: all -> 0x008e, LOOP:0: B:22:0x0049->B:23:0x004b, LOOP_END, TryCatch #0 {, blocks: (B:4:0x0003, B:6:0x0009, B:10:0x000f, B:12:0x0017, B:21:0x0031, B:23:0x004b, B:24:0x0080), top: B:32:0x0003 }] */
    /* JADX INFO: renamed from: b */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private synchronized void m4515b(boolean z, final int i) {
        if (!z) {
            if (!C1078a.m4594p() && this.f4250l) {
                return;
            }
            if (this.f4242c != 0) {
                long jCurrentTimeMillis = System.currentTimeMillis();
                long j = this.f4242c;
                if (jCurrentTimeMillis - j < this.f4247i) {
                    return;
                }
                if (jCurrentTimeMillis - j < 60000) {
                    return;
                }
            }
            this.f4242c = System.currentTimeMillis();
            this.f4250l = true;
            StackTraceElement[] stackTrace = Thread.currentThread().getStackTrace();
            StringBuffer stringBuffer = new StringBuffer();
            for (StackTraceElement stackTraceElement : stackTrace) {
                stringBuffer.append(stackTraceElement.getClassName() + Operators.BRACKET_START_STR + stackTraceElement.getMethodName() + ":" + stackTraceElement.getLineNumber() + "),");
            }
            C0820md.m3332a().m3341a(new AbstractRunnableC0821me() { // from class: com.autonavi.aps.amapapi.trans.a.1
                @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
                public final void runTask() {
                    int i2;
                    StringBuilder sb = new StringBuilder(DeviceInfo.HTTP_PROTOCOL);
                    sb.append(C1078a.m4596r());
                    sb.append("?host=dualstack-a.apilocate.amap.com&query=");
                    sb.append(i == C1072a.f4240b ? 6 : 4);
                    String string = sb.toString();
                    C1073b c1073b = new C1073b();
                    c1073b.m4526a(string);
                    c1073b.m4529b(string);
                    c1073b.setDegradeAbility(AbstractC0792lc.a.SINGLE);
                    c1073b.setHttpProtocol(AbstractC0792lc.c.HTTP);
                    try {
                        C0784kv.m3055a();
                        JSONObject jSONObject = new JSONObject(new String(C0784kv.m3057a(c1073b).f2185a));
                        String[] strArrM4517b = C1072a.m4517b(jSONObject.optJSONArray("ips"), C1072a.f4239a);
                        if (strArrM4517b != null && strArrM4517b.length > 0 && !C1072a.m4516b(strArrM4517b, C1072a.this.m4513b(C1072a.f4239a).m4275a())) {
                            C1072a.this.m4513b(C1072a.f4239a).m4274a(strArrM4517b);
                            C1072a.this.m4521f(C1072a.f4239a);
                        }
                        String[] strArrM4517b2 = C1072a.m4517b(jSONObject.optJSONArray("ipsv6"), C1072a.f4240b);
                        if (strArrM4517b2 != null && strArrM4517b2.length > 0 && !C1072a.m4516b(strArrM4517b2, C1072a.this.m4513b(C1072a.f4240b).m4275a())) {
                            C1072a.this.m4513b(C1072a.f4240b).m4274a(strArrM4517b2);
                            C1072a.this.m4521f(C1072a.f4240b);
                        }
                        if ((jSONObject.has("ips") || jSONObject.has("ipsv6")) && jSONObject.has("ttl") && (i2 = jSONObject.getInt("ttl")) > 30) {
                            C1072a.this.f4247i = i2 * 1000;
                        }
                    } catch (Throwable th) {
                        JSONObject jSONObject2 = new JSONObject();
                        try {
                            jSONObject2.put(IApp.ConfigProperty.CONFIG_KEY, "dnsError");
                            jSONObject2.put("reason", th.getMessage());
                        } catch (Throwable unused) {
                        }
                        C1085h.m4673a(C1072a.this.f4248j, "O018", jSONObject2);
                    }
                }
            });
            return;
        }
        if (this.f4242c != 0) {
        }
        this.f4242c = System.currentTimeMillis();
        this.f4250l = true;
        StackTraceElement[] stackTrace2 = Thread.currentThread().getStackTrace();
        StringBuffer stringBuffer2 = new StringBuffer();
        while (i < r1) {
        }
        C0820md.m3332a().m3341a(new AbstractRunnableC0821me() { // from class: com.autonavi.aps.amapapi.trans.a.1
            @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
            public final void runTask() {
                int i2;
                StringBuilder sb = new StringBuilder(DeviceInfo.HTTP_PROTOCOL);
                sb.append(C1078a.m4596r());
                sb.append("?host=dualstack-a.apilocate.amap.com&query=");
                sb.append(i == C1072a.f4240b ? 6 : 4);
                String string = sb.toString();
                C1073b c1073b = new C1073b();
                c1073b.m4526a(string);
                c1073b.m4529b(string);
                c1073b.setDegradeAbility(AbstractC0792lc.a.SINGLE);
                c1073b.setHttpProtocol(AbstractC0792lc.c.HTTP);
                try {
                    C0784kv.m3055a();
                    JSONObject jSONObject = new JSONObject(new String(C0784kv.m3057a(c1073b).f2185a));
                    String[] strArrM4517b = C1072a.m4517b(jSONObject.optJSONArray("ips"), C1072a.f4239a);
                    if (strArrM4517b != null && strArrM4517b.length > 0 && !C1072a.m4516b(strArrM4517b, C1072a.this.m4513b(C1072a.f4239a).m4275a())) {
                        C1072a.this.m4513b(C1072a.f4239a).m4274a(strArrM4517b);
                        C1072a.this.m4521f(C1072a.f4239a);
                    }
                    String[] strArrM4517b2 = C1072a.m4517b(jSONObject.optJSONArray("ipsv6"), C1072a.f4240b);
                    if (strArrM4517b2 != null && strArrM4517b2.length > 0 && !C1072a.m4516b(strArrM4517b2, C1072a.this.m4513b(C1072a.f4240b).m4275a())) {
                        C1072a.this.m4513b(C1072a.f4240b).m4274a(strArrM4517b2);
                        C1072a.this.m4521f(C1072a.f4240b);
                    }
                    if ((jSONObject.has("ips") || jSONObject.has("ipsv6")) && jSONObject.has("ttl") && (i2 = jSONObject.getInt("ttl")) > 30) {
                        C1072a.this.f4247i = i2 * 1000;
                    }
                } catch (Throwable th) {
                    JSONObject jSONObject2 = new JSONObject();
                    try {
                        jSONObject2.put(IApp.ConfigProperty.CONFIG_KEY, "dnsError");
                        jSONObject2.put("reason", th.getMessage());
                    } catch (Throwable unused) {
                    }
                    C1085h.m4673a(C1072a.this.f4248j, "O018", jSONObject2);
                }
            }
        });
        return;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public static String[] m4517b(JSONArray jSONArray, int i) throws JSONException {
        if (jSONArray == null || jSONArray.length() == 0) {
            return new String[0];
        }
        int length = jSONArray.length();
        String[] strArr = new String[length];
        for (int i2 = 0; i2 < length; i2++) {
            String string = jSONArray.getString(i2);
            if (!TextUtils.isEmpty(string)) {
                if (i == f4240b) {
                    string = Operators.ARRAY_START_STR + string + Operators.ARRAY_END_STR;
                }
                strArr[i2] = string;
            }
        }
        return strArr;
    }
}
