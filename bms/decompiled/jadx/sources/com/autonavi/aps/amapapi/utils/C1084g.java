package com.autonavi.aps.amapapi.utils;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.C0721im;
import com.amap.api.col.p1093sl.C0865nv;
import com.amap.api.location.AMapLocation;
import com.autonavi.aps.amapapi.security.C1068a;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.common.adapter.util.Logger;
import java.io.File;
import java.io.UnsupportedEncodingException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.utils.g */
/* JADX INFO: compiled from: ReportRecorder.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1084g {

    /* JADX INFO: renamed from: f */
    private static C1084g f4387f;

    /* JADX INFO: renamed from: i */
    private static long f4388i;

    /* JADX INFO: renamed from: d */
    private File f4392d;

    /* JADX INFO: renamed from: e */
    private String f4393e;

    /* JADX INFO: renamed from: g */
    private Context f4394g;

    /* JADX INFO: renamed from: h */
    private boolean f4395h;

    /* JADX INFO: renamed from: c */
    private LinkedHashMap<String, Long> f4391c = new LinkedHashMap<>();

    /* JADX INFO: renamed from: a */
    String f4389a = "";

    /* JADX INFO: renamed from: b */
    String f4390b = null;

    /* JADX INFO: renamed from: a */
    public static synchronized C1084g m4655a(Context context) {
        if (f4387f == null) {
            f4387f = new C1084g(context);
        }
        return f4387f;
    }

    private C1084g(Context context) {
        this.f4393e = null;
        Context applicationContext = context.getApplicationContext();
        this.f4394g = applicationContext;
        String path = applicationContext.getFilesDir().getPath();
        if (this.f4393e == null) {
            this.f4393e = C1087j.m4756l(this.f4394g);
        }
        try {
            this.f4392d = new File(path, "reportRecorder");
        } catch (Throwable th) {
            C0865nv.m3591a(th);
        }
        m4657c();
    }

    /* JADX INFO: renamed from: a */
    public final synchronized void m4659a() {
        if (this.f4395h) {
            m4658d();
            this.f4395h = false;
        }
    }

    /* JADX INFO: renamed from: a */
    public final synchronized void m4660a(AMapLocation aMapLocation) {
        try {
            if ((!this.f4391c.containsKey(this.f4389a) && this.f4391c.size() >= 8) || (this.f4391c.containsKey(this.f4389a) && this.f4391c.size() >= 9)) {
                ArrayList arrayList = new ArrayList();
                Iterator<Map.Entry<String, Long>> it = this.f4391c.entrySet().iterator();
                while (it.hasNext()) {
                    try {
                        arrayList.add(it.next().getKey());
                    } catch (Throwable th) {
                        th.printStackTrace();
                    }
                    if (arrayList.size() == this.f4391c.size() - 7) {
                        break;
                    }
                }
                Iterator it2 = arrayList.iterator();
                while (it2.hasNext()) {
                    this.f4391c.remove((String) it2.next());
                }
            }
            if (aMapLocation.getErrorCode() != 0) {
                return;
            }
            if (aMapLocation.getLocationType() != 6 && aMapLocation.getLocationType() != 5) {
                if (this.f4391c.containsKey(this.f4389a)) {
                    long jLongValue = this.f4391c.get(this.f4389a).longValue() + 1;
                    f4388i = jLongValue;
                    this.f4391c.put(this.f4389a, Long.valueOf(jLongValue));
                } else {
                    this.f4391c.put(this.f4389a, 1L);
                    f4388i = 1L;
                }
                long j = f4388i;
                if (j != 0 && j % 100 == 0) {
                    m4659a();
                }
                this.f4395h = true;
            }
        } catch (Throwable th2) {
            th2.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: b */
    public final synchronized void m4661b() {
        try {
            if (m4656b(this.f4394g)) {
                for (Map.Entry<String, Long> entry : this.f4391c.entrySet()) {
                    try {
                        if (!this.f4389a.equals(entry.getKey())) {
                            JSONObject jSONObject = new JSONObject();
                            jSONObject.put("param_long_first", entry.getKey());
                            jSONObject.put("param_long_second", entry.getValue());
                            C1085h.m4673a(this.f4394g, "O023", jSONObject);
                        }
                    } catch (Throwable th) {
                        th.printStackTrace();
                    }
                }
            }
        } catch (Throwable th2) {
            th2.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: b */
    private boolean m4656b(Context context) {
        if (this.f4390b == null) {
            this.f4390b = C1086i.m4692a(context, "pref", "lastavedate", WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
        }
        if (this.f4390b.equals(this.f4389a)) {
            return false;
        }
        SharedPreferences.Editor editorM4690a = C1086i.m4690a(context, "pref");
        C1086i.m4697a(editorM4690a, "lastavedate", this.f4389a);
        C1086i.m4693a(editorM4690a);
        this.f4390b = this.f4389a;
        return true;
    }

    /* JADX INFO: renamed from: c */
    private synchronized void m4657c() {
        LinkedHashMap<String, Long> linkedHashMap = this.f4391c;
        if (linkedHashMap == null || linkedHashMap.size() <= 0) {
            try {
                this.f4389a = new SimpleDateFormat(Logger.TIMESTAMP_YYYY_MM_DD).format(new Date(System.currentTimeMillis()));
                Iterator<String> it = C1087j.m4711a(this.f4392d).iterator();
                while (it.hasNext()) {
                    try {
                        try {
                            String[] strArrSplit = new String(C1068a.m4470b(C0721im.m2569b(it.next()), this.f4393e), "UTF-8").split(",");
                            if (strArrSplit != null && strArrSplit.length > 1) {
                                this.f4391c.put(strArrSplit[0], Long.valueOf(Long.parseLong(strArrSplit[1])));
                            }
                        } catch (Throwable th) {
                            th.printStackTrace();
                        }
                    } catch (UnsupportedEncodingException e) {
                        e.printStackTrace();
                    }
                }
            } catch (Throwable th2) {
                th2.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: d */
    private void m4658d() {
        try {
            StringBuilder sb = new StringBuilder();
            for (Map.Entry<String, Long> entry : this.f4391c.entrySet()) {
                try {
                    sb.append(C0721im.m2568b(C1068a.m4467a((entry.getKey() + "," + entry.getValue()).getBytes("UTF-8"), this.f4393e)) + "\n");
                } catch (UnsupportedEncodingException e) {
                    e.printStackTrace();
                }
            }
            String string = sb.toString();
            if (TextUtils.isEmpty(string)) {
                return;
            }
            C1087j.m4712a(this.f4392d, string);
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }
}
