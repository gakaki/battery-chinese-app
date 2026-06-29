package com.autonavi.aps.amapapi.storage;

import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.C0721im;
import com.amap.api.location.AMapLocation;
import com.amap.api.location.AMapLocationClientOption;
import com.amap.api.services.geocoder.GeocodeSearch;
import com.autonavi.aps.amapapi.model.C1056a;
import com.autonavi.aps.amapapi.restruct.C1060d;
import com.autonavi.aps.amapapi.restruct.C1061e;
import com.autonavi.aps.amapapi.restruct.C1067k;
import com.autonavi.aps.amapapi.security.C1068a;
import com.autonavi.aps.amapapi.utils.C1078a;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.autonavi.aps.amapapi.utils.C1087j;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.DHInterface.IApp;
import java.util.ArrayList;
import java.util.Hashtable;
import java.util.Iterator;
import java.util.Set;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.storage.a */
/* JADX INFO: compiled from: Cache.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1069a {

    /* JADX INFO: renamed from: a */
    Hashtable<String, ArrayList<a>> f4219a = new Hashtable<>();

    /* JADX INFO: renamed from: i */
    private long f4227i = 0;

    /* JADX INFO: renamed from: j */
    private boolean f4228j = false;

    /* JADX INFO: renamed from: k */
    private String f4229k = "2.0.201501131131".replace(Operators.DOT_STR, "");

    /* JADX INFO: renamed from: l */
    private String f4230l = null;

    /* JADX INFO: renamed from: b */
    boolean f4220b = true;

    /* JADX INFO: renamed from: c */
    long f4221c = 0;

    /* JADX INFO: renamed from: d */
    String f4222d = null;

    /* JADX INFO: renamed from: e */
    C1060d f4223e = null;

    /* JADX INFO: renamed from: m */
    private String f4231m = null;

    /* JADX INFO: renamed from: n */
    private long f4232n = 0;

    /* JADX INFO: renamed from: f */
    boolean f4224f = true;

    /* JADX INFO: renamed from: g */
    boolean f4225g = true;

    /* JADX INFO: renamed from: h */
    String f4226h = String.valueOf(AMapLocationClientOption.GeoLanguage.DEFAULT);

    /* JADX INFO: renamed from: a */
    public final void m4488a() {
        this.f4221c = 0L;
        this.f4222d = null;
    }

    /* JADX INFO: renamed from: a */
    public final void m4491a(C1060d c1060d) {
        this.f4223e = c1060d;
    }

    /* JADX INFO: renamed from: a */
    public final void m4492a(String str) {
        this.f4222d = str;
    }

    /* JADX INFO: renamed from: a */
    public final void m4493a(String str, StringBuilder sb, C1056a c1056a, Context context, boolean z) {
        try {
            if (C1087j.m4717a(c1056a)) {
                String str2 = str + "&" + c1056a.isOffset() + "&" + c1056a.m4309i() + "&" + c1056a.m4310j();
                if (!m4479a(str2, c1056a) || c1056a.m4301e().equals("mem") || c1056a.m4301e().equals("file") || c1056a.m4301e().equals("wifioff") || "-3".equals(c1056a.m4299d())) {
                    return;
                }
                if (m4483b()) {
                    m4484c();
                }
                JSONObject jSONObjectM4303f = c1056a.m4303f();
                if (C1087j.m4720a(jSONObjectM4303f, "offpct")) {
                    jSONObjectM4303f.remove("offpct");
                    c1056a.m4292a(jSONObjectM4303f);
                }
                if (str2.contains("wifi")) {
                    if (TextUtils.isEmpty(sb)) {
                        return;
                    }
                    if (c1056a.getAccuracy() >= 300.0f) {
                        int i = 0;
                        for (String str3 : sb.toString().split("#")) {
                            if (str3.contains(",")) {
                                i++;
                            }
                        }
                        if (i >= 8) {
                            return;
                        }
                    } else if (c1056a.getAccuracy() <= 3.0f) {
                        return;
                    }
                    if (str2.contains("cgiwifi") && !TextUtils.isEmpty(c1056a.m4305g())) {
                        String strReplace = str2.replace("cgiwifi", "cgi");
                        C1056a c1056aM4307h = c1056a.m4307h();
                        if (C1087j.m4717a(c1056aM4307h)) {
                            m4493a(strReplace, new StringBuilder(), c1056aM4307h, context, true);
                        }
                    }
                } else if (str2.contains("cgi") && ((sb != null && sb.indexOf(",") != -1) || "4".equals(c1056a.m4299d()))) {
                    return;
                }
                C1056a c1056aM4472a = m4472a(str2, sb, false);
                if (C1087j.m4717a(c1056aM4472a) && c1056aM4472a.toStr().equals(c1056a.toStr(3))) {
                    return;
                }
                this.f4227i = C1087j.m4727b();
                a aVar = new a();
                aVar.m4496a(c1056a);
                aVar.m4497a(TextUtils.isEmpty(sb) ? null : sb.toString());
                if (this.f4219a.containsKey(str2)) {
                    this.f4219a.get(str2).add(aVar);
                } else {
                    ArrayList<a> arrayList = new ArrayList<>();
                    arrayList.add(aVar);
                    this.f4219a.put(str2, arrayList);
                }
                if (z) {
                    try {
                        m4476a(str2, c1056a, sb, context);
                    } catch (Throwable th) {
                        C1079b.m4607a(th, "Cache", "add");
                    }
                }
            }
        } catch (Throwable th2) {
            C1079b.m4607a(th2, "Cache", "add");
        }
    }

    /* JADX INFO: renamed from: a */
    public final C1056a m4486a(Context context, String str, StringBuilder sb, boolean z, boolean z2) {
        if (TextUtils.isEmpty(str) || !C1078a.m4579e()) {
            return null;
        }
        String str2 = str + "&" + this.f4224f + "&" + this.f4225g + "&" + this.f4226h;
        if (str2.contains(GeocodeSearch.GPS) || !C1078a.m4579e() || sb == null) {
            return null;
        }
        if (m4483b()) {
            m4484c();
            return null;
        }
        if (z && !this.f4228j) {
            try {
                String strM4474a = m4474a(str2, sb, context);
                m4484c();
                m4475a(context, strM4474a, z2);
            } catch (Throwable unused) {
            }
        }
        if (this.f4219a.isEmpty()) {
            return null;
        }
        return m4472a(str2, sb, z2);
    }

    /* JADX INFO: renamed from: a */
    private C1056a m4472a(String str, StringBuilder sb, boolean z) {
        a aVarM4473a;
        try {
            if (str.contains("cgiwifi") || str.contains("wifi")) {
                aVarM4473a = m4473a(sb, str);
            } else {
                aVarM4473a = (str.contains("cgi") && this.f4219a.containsKey(str) && this.f4219a.get(str).size() > 0) ? this.f4219a.get(str).get(0) : null;
            }
            if (aVarM4473a != null && C1087j.m4717a(aVarM4473a.m4495a())) {
                C1056a c1056aM4495a = aVarM4473a.m4495a();
                c1056aM4495a.m4302e("mem");
                c1056aM4495a.m4308h(aVarM4473a.m4498b());
                if (!z && !C1078a.m4567a(c1056aM4495a.getTime())) {
                    Hashtable<String, ArrayList<a>> hashtable = this.f4219a;
                    if (hashtable != null && hashtable.containsKey(str)) {
                        this.f4219a.get(str).remove(aVarM4473a);
                    }
                }
                if (C1087j.m4717a(c1056aM4495a)) {
                    this.f4221c = 0L;
                }
                c1056aM4495a.setLocationType(4);
                return c1056aM4495a;
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "Cache", "get1");
        }
        return null;
    }

    /* JADX INFO: renamed from: b */
    private boolean m4483b() {
        long jM4727b = C1087j.m4727b();
        long j = this.f4227i;
        long j2 = jM4727b - j;
        if (j == 0) {
            return false;
        }
        return this.f4219a.size() > 360 || j2 > 172800000;
    }

    /* JADX INFO: renamed from: a */
    private static boolean m4479a(String str, C1056a c1056a) {
        if (TextUtils.isEmpty(str) || !C1087j.m4717a(c1056a) || str.startsWith("#")) {
            return false;
        }
        return str.contains("network");
    }

    /* JADX INFO: renamed from: c */
    private void m4484c() {
        this.f4227i = 0L;
        if (!this.f4219a.isEmpty()) {
            this.f4219a.clear();
        }
        this.f4228j = false;
    }

    /* JADX INFO: renamed from: a */
    private a m4473a(StringBuilder sb, String str) {
        a aVar;
        boolean z;
        a aVar2;
        if (this.f4219a.isEmpty() || TextUtils.isEmpty(sb)) {
            return null;
        }
        if (!this.f4219a.containsKey(str)) {
            return null;
        }
        Hashtable hashtable = new Hashtable();
        Hashtable hashtable2 = new Hashtable();
        Hashtable hashtable3 = new Hashtable();
        ArrayList<a> arrayList = this.f4219a.get(str);
        char c = 1;
        int size = arrayList.size() - 1;
        while (size >= 0) {
            a aVar3 = arrayList.get(size);
            if (!TextUtils.isEmpty(aVar3.m4498b())) {
                if (!m4480a(aVar3.m4498b(), sb)) {
                    z = false;
                } else {
                    if (C1087j.m4719a(aVar3.m4498b(), sb.toString())) {
                        aVar2 = aVar3;
                        aVar = aVar2;
                        break;
                    }
                    z = true;
                }
                m4477a(aVar3.m4498b(), (Hashtable<String, String>) hashtable);
                m4477a(sb.toString(), (Hashtable<String, String>) hashtable2);
                hashtable3.clear();
                Iterator it = hashtable.keySet().iterator();
                while (it.hasNext()) {
                    hashtable3.put((String) it.next(), "");
                }
                Iterator it2 = hashtable2.keySet().iterator();
                while (it2.hasNext()) {
                    hashtable3.put((String) it2.next(), "");
                }
                Set setKeySet = hashtable3.keySet();
                double[] dArr = new double[setKeySet.size()];
                double[] dArr2 = new double[setKeySet.size()];
                Iterator it3 = setKeySet.iterator();
                int i = 0;
                while (it3 != null && it3.hasNext()) {
                    String str2 = (String) it3.next();
                    double d = 1.0d;
                    dArr[i] = hashtable.containsKey(str2) ? 1.0d : 0.0d;
                    if (!hashtable2.containsKey(str2)) {
                        d = 0.0d;
                    }
                    dArr2[i] = d;
                    i++;
                }
                setKeySet.clear();
                double[] dArrM4482a = m4482a(dArr, dArr2);
                if (dArrM4482a[0] < 0.800000011920929d) {
                    aVar2 = aVar3;
                    if (dArrM4482a[c] >= Math.min(C1078a.m4582g(), 0.618d) || (z && dArrM4482a[0] >= Math.min(C1078a.m4582g(), 0.618d))) {
                        aVar = aVar2;
                        break;
                    }
                } else {
                    aVar2 = aVar3;
                    aVar = aVar2;
                    break;
                }
            }
            size--;
            c = 1;
        }
        aVar = null;
        hashtable.clear();
        hashtable2.clear();
        hashtable3.clear();
        return aVar;
    }

    /* JADX INFO: renamed from: a */
    private static boolean m4480a(String str, StringBuilder sb) {
        String strSubstring;
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(sb) || !str.contains(",access") || sb.indexOf(",access") == -1) {
            return false;
        }
        String[] strArrSplit = str.split(",access");
        if (strArrSplit[0].contains("#")) {
            String str2 = strArrSplit[0];
            strSubstring = str2.substring(str2.lastIndexOf("#") + 1);
        } else {
            strSubstring = strArrSplit[0];
        }
        if (TextUtils.isEmpty(strSubstring)) {
            return false;
        }
        return sb.toString().contains(strSubstring + ",access");
    }

    /* JADX INFO: renamed from: a */
    private static void m4477a(String str, Hashtable<String, String> hashtable) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        hashtable.clear();
        for (String str2 : str.split("#")) {
            if (!TextUtils.isEmpty(str2) && !str2.contains("|")) {
                hashtable.put(str2, "");
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private static double[] m4482a(double[] dArr, double[] dArr2) {
        double[] dArr3 = new double[3];
        double d = 0.0d;
        double d2 = 0.0d;
        double d3 = 0.0d;
        int i = 0;
        int i2 = 0;
        for (int i3 = 0; i3 < dArr.length; i3++) {
            double d4 = dArr[i3];
            d2 += d4 * d4;
            double d5 = dArr2[i3];
            d3 += d5 * d5;
            d += d4 * d5;
            if (d5 == 1.0d) {
                i2++;
                if (d4 == 1.0d) {
                    i++;
                }
            }
        }
        dArr3[0] = d / (Math.sqrt(d2) * Math.sqrt(d3));
        double d6 = i;
        Double.isNaN(d6);
        double d7 = i2;
        Double.isNaN(d7);
        dArr3[1] = (d6 * 1.0d) / d7;
        dArr3[2] = d6;
        for (int i4 = 0; i4 < 2; i4++) {
            if (dArr3[i4] > 1.0d) {
                dArr3[i4] = 1.0d;
            }
        }
        return dArr3;
    }

    /* JADX INFO: renamed from: a */
    public final void m4489a(Context context) {
        if (this.f4228j) {
            return;
        }
        try {
            m4484c();
            m4475a(context, (String) null, false);
        } catch (Throwable th) {
            C1079b.m4607a(th, "Cache", "loadDB");
        }
        this.f4228j = true;
    }

    /* JADX INFO: renamed from: com.autonavi.aps.amapapi.storage.a$a */
    /* JADX INFO: compiled from: Cache.java */
    static class a {

        /* JADX INFO: renamed from: a */
        private C1056a f4233a = null;

        /* JADX INFO: renamed from: b */
        private String f4234b = null;

        /* JADX INFO: renamed from: a */
        public final C1056a m4495a() {
            return this.f4233a;
        }

        /* JADX INFO: renamed from: a */
        public final void m4496a(C1056a c1056a) {
            this.f4233a = c1056a;
        }

        /* JADX INFO: renamed from: b */
        public final String m4498b() {
            return this.f4234b;
        }

        protected a() {
        }

        /* JADX INFO: renamed from: a */
        public final void m4497a(String str) {
            if (TextUtils.isEmpty(str)) {
                this.f4234b = null;
            } else {
                this.f4234b = str.replace("##", "#");
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private String m4474a(String str, StringBuilder sb, Context context) {
        String strSubstring;
        if (context == null) {
            return null;
        }
        JSONObject jSONObject = new JSONObject();
        try {
            this.f4230l = C1087j.m4756l(context);
            if (str.contains("&")) {
                str = str.substring(0, str.indexOf("&"));
            }
            String strSubstring2 = str.substring(str.lastIndexOf("#") + 1);
            if (strSubstring2.equals("cgi")) {
                jSONObject.put("cgi", str.substring(0, str.length() - 12));
            } else if (!TextUtils.isEmpty(sb) && sb.indexOf(",access") != -1) {
                jSONObject.put("cgi", str.substring(0, str.length() - (strSubstring2.length() + 9)));
                String[] strArrSplit = sb.toString().split(",access");
                if (strArrSplit[0].contains("#")) {
                    String str2 = strArrSplit[0];
                    strSubstring = str2.substring(str2.lastIndexOf("#") + 1);
                } else {
                    strSubstring = strArrSplit[0];
                }
                jSONObject.put("mmac", strSubstring);
            }
            return C0721im.m2568b(C1068a.m4467a(jSONObject.toString().getBytes("UTF-8"), this.f4230l));
        } catch (Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    private void m4476a(String str, AMapLocation aMapLocation, StringBuilder sb, Context context) throws Exception {
        if (context == null) {
            return;
        }
        if (this.f4230l == null) {
            this.f4230l = C1087j.m4756l(context);
        }
        String strM4474a = m4474a(str, sb, context);
        StringBuilder sb2 = new StringBuilder();
        SQLiteDatabase sQLiteDatabaseOpenOrCreateDatabase = null;
        try {
            sQLiteDatabaseOpenOrCreateDatabase = context.openOrCreateDatabase("hmdb", 0, null);
            sb2.append("CREATE TABLE IF NOT EXISTS hist");
            sb2.append(this.f4229k);
            sb2.append(" (feature VARCHAR PRIMARY KEY, nb VARCHAR, loc VARCHAR, time VARCHAR);");
            sQLiteDatabaseOpenOrCreateDatabase.execSQL(sb2.toString());
            sb2.delete(0, sb2.length());
            sb2.append("REPLACE INTO ");
            sb2.append("hist");
            sb2.append(this.f4229k);
            sb2.append(" VALUES (?, ?, ?, ?)");
            Object[] objArr = new Object[4];
            objArr[0] = strM4474a;
            byte[] bArrM4467a = C1068a.m4467a(sb.toString().getBytes("UTF-8"), this.f4230l);
            objArr[1] = bArrM4467a;
            objArr[2] = C1068a.m4467a(aMapLocation.toStr().getBytes("UTF-8"), this.f4230l);
            objArr[3] = Long.valueOf(aMapLocation.getTime());
            for (int i = 1; i < 3; i++) {
                objArr[i] = C0721im.m2568b((byte[]) objArr[i]);
            }
            sQLiteDatabaseOpenOrCreateDatabase.execSQL(sb2.toString(), objArr);
            sb2.delete(0, sb2.length());
        } catch (Throwable th) {
            try {
                C1079b.m4607a(th, "DB", "updateHist");
                sb2.delete(0, sb2.length());
                if (sQLiteDatabaseOpenOrCreateDatabase == null || !sQLiteDatabaseOpenOrCreateDatabase.isOpen()) {
                    return;
                }
                sQLiteDatabaseOpenOrCreateDatabase.close();
            } finally {
                sb2.delete(0, sb2.length());
                if (sQLiteDatabaseOpenOrCreateDatabase != null && sQLiteDatabaseOpenOrCreateDatabase.isOpen()) {
                    sQLiteDatabaseOpenOrCreateDatabase.close();
                }
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:107:0x02b4 A[DONT_GENERATE] */
    /* JADX WARN: Removed duplicated region for block: B:109:0x02b9 A[DONT_GENERATE] */
    /* JADX WARN: Removed duplicated region for block: B:136:0x0276 A[EDGE_INSN: B:136:0x0276->B:85:0x0276 BREAK  A[LOOP:0: B:40:0x00d8->B:87:0x0286], SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:141:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:87:0x0286 A[LOOP:0: B:40:0x00d8->B:87:0x0286, LOOP_END] */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void m4475a(Context context, String str, boolean z) throws Exception {
        Cursor cursorQuery;
        SQLiteDatabase sQLiteDatabase;
        JSONObject jSONObject;
        JSONObject jSONObject2;
        StringBuilder sb;
        String str2;
        if (C1078a.m4579e() && context != null) {
            SQLiteDatabase sQLiteDatabase2 = null;
            try {
                int i = 0;
                SQLiteDatabase sQLiteDatabaseOpenOrCreateDatabase = context.openOrCreateDatabase("hmdb", 0, null);
                try {
                    try {
                        if (!C1087j.m4714a(sQLiteDatabaseOpenOrCreateDatabase, "hist")) {
                            if (sQLiteDatabaseOpenOrCreateDatabase == null || !sQLiteDatabaseOpenOrCreateDatabase.isOpen()) {
                                return;
                            }
                            sQLiteDatabaseOpenOrCreateDatabase.close();
                            return;
                        }
                        StringBuilder sb2 = new StringBuilder();
                        if (!z) {
                            long jM4706a = C1087j.m4706a() - C1078a.m4576d();
                            sb2.append("time >");
                            sb2.append(jM4706a);
                            if (str != null) {
                                sb2.append(" and feature = '");
                                sb2.append(str + "'");
                            }
                        } else {
                            long jM4706a2 = C1087j.m4706a() - 172800000;
                            sb2.append("time >");
                            sb2.append(jM4706a2);
                            if (str != null) {
                                sb2.append(" and feature = '");
                                sb2.append(str + "'");
                            }
                        }
                        int i2 = 1;
                        cursorQuery = sQLiteDatabaseOpenOrCreateDatabase.query("hist" + this.f4229k, new String[]{IApp.ConfigProperty.CONFIG_FEATURE, " nb", "loc"}, sb2.toString(), null, null, null, "time ASC", null);
                        try {
                            StringBuilder sb3 = new StringBuilder();
                            if (this.f4230l == null) {
                                try {
                                    this.f4230l = C1087j.m4756l(context);
                                } catch (Throwable th) {
                                    th = th;
                                    sQLiteDatabase2 = sQLiteDatabaseOpenOrCreateDatabase;
                                    C1079b.m4607a(th, "DB", "fetchHist p2");
                                }
                            }
                            if (cursorQuery == null || !cursorQuery.moveToFirst()) {
                                sQLiteDatabase = sQLiteDatabaseOpenOrCreateDatabase;
                            } else {
                                while (true) {
                                    if (cursorQuery.getString(i).startsWith(Operators.BLOCK_START_STR)) {
                                        jSONObject = new JSONObject(cursorQuery.getString(i));
                                        sb3.delete(i, sb3.length());
                                        if (!TextUtils.isEmpty(cursorQuery.getString(i2))) {
                                            sb3.append(cursorQuery.getString(i2));
                                        } else if (C1087j.m4720a(jSONObject, "mmac")) {
                                            sb3.append("#");
                                            sb3.append(jSONObject.getString("mmac"));
                                            sb3.append(",access");
                                        }
                                        jSONObject2 = new JSONObject(cursorQuery.getString(2));
                                        if (C1087j.m4720a(jSONObject2, "type")) {
                                            jSONObject2.put("type", "new");
                                        }
                                    } else {
                                        JSONObject jSONObject3 = new JSONObject(new String(C1068a.m4470b(C0721im.m2569b(cursorQuery.getString(i)), this.f4230l), "UTF-8"));
                                        sb3.delete(0, sb3.length());
                                        if (!TextUtils.isEmpty(cursorQuery.getString(1))) {
                                            sb3.append(new String(C1068a.m4470b(C0721im.m2569b(cursorQuery.getString(1)), this.f4230l), "UTF-8"));
                                        } else if (C1087j.m4720a(jSONObject3, "mmac")) {
                                            sb3.append("#");
                                            sb3.append(jSONObject3.getString("mmac"));
                                            sb3.append(",access");
                                        }
                                        JSONObject jSONObject4 = new JSONObject(new String(C1068a.m4470b(C0721im.m2569b(cursorQuery.getString(2)), this.f4230l), "UTF-8"));
                                        if (C1087j.m4720a(jSONObject4, "type")) {
                                            jSONObject4.put("type", "new");
                                        }
                                        jSONObject = jSONObject3;
                                        jSONObject2 = jSONObject4;
                                    }
                                    C1056a c1056a = new C1056a("");
                                    c1056a.m4296b(jSONObject2);
                                    try {
                                        if (C1087j.m4720a(jSONObject, "mmac") && C1087j.m4720a(jSONObject, "cgi")) {
                                            String str3 = (jSONObject.getString("cgi") + "#") + "network#";
                                            if (jSONObject.getString("cgi").contains("#")) {
                                                str2 = str3 + "cgiwifi";
                                            } else {
                                                str2 = str3 + "wifi";
                                            }
                                        } else {
                                            if (C1087j.m4720a(jSONObject, "cgi")) {
                                                String str4 = (jSONObject.getString("cgi") + "#") + "network#";
                                                if (jSONObject.getString("cgi").contains("#")) {
                                                    str2 = str4 + "cgi";
                                                }
                                            }
                                            sb = sb2;
                                            sQLiteDatabase = sQLiteDatabaseOpenOrCreateDatabase;
                                            if (cursorQuery.moveToNext()) {
                                                break;
                                            }
                                            sb2 = sb;
                                            sQLiteDatabaseOpenOrCreateDatabase = sQLiteDatabase;
                                            i2 = 1;
                                            i = 0;
                                        }
                                        m4493a(str2, sb3, c1056a, context, false);
                                        if (cursorQuery.moveToNext()) {
                                        }
                                    } catch (Throwable th2) {
                                        th = th2;
                                    }
                                    sb = sb2;
                                    sQLiteDatabase = sQLiteDatabaseOpenOrCreateDatabase;
                                }
                                sb3.delete(0, sb3.length());
                                sb.delete(0, sb.length());
                            }
                            if (cursorQuery != null) {
                                cursorQuery.close();
                            }
                            if (sQLiteDatabase == null || !sQLiteDatabase.isOpen()) {
                                return;
                            }
                            sQLiteDatabase.close();
                            return;
                        } catch (Throwable th3) {
                            th = th3;
                            sQLiteDatabase = sQLiteDatabaseOpenOrCreateDatabase;
                        }
                    } catch (Throwable th4) {
                        th = th4;
                        cursorQuery = null;
                    }
                } catch (Throwable th5) {
                    th = th5;
                    sQLiteDatabase = sQLiteDatabaseOpenOrCreateDatabase;
                    cursorQuery = null;
                }
                sQLiteDatabase2 = sQLiteDatabase;
            } catch (Throwable th6) {
                th = th6;
                cursorQuery = null;
            }
            try {
                C1079b.m4607a(th, "DB", "fetchHist p2");
            } finally {
                if (cursorQuery != null) {
                    cursorQuery.close();
                }
                if (sQLiteDatabase2 != null && sQLiteDatabase2.isOpen()) {
                    sQLiteDatabase2.close();
                }
            }
        }
    }

    /* JADX INFO: renamed from: c */
    private void m4485c(Context context) throws Exception {
        boolean zIsOpen;
        if (context == null) {
            return;
        }
        SQLiteDatabase sQLiteDatabaseOpenOrCreateDatabase = null;
        try {
            sQLiteDatabaseOpenOrCreateDatabase = context.openOrCreateDatabase("hmdb", 0, null);
            if (!C1087j.m4714a(sQLiteDatabaseOpenOrCreateDatabase, "hist")) {
                if (sQLiteDatabaseOpenOrCreateDatabase != null) {
                    if (zIsOpen) {
                        return;
                    } else {
                        return;
                    }
                }
                return;
            }
            try {
                sQLiteDatabaseOpenOrCreateDatabase.delete("hist" + this.f4229k, "time<?", new String[]{String.valueOf(C1087j.m4706a() - 172800000)});
            } catch (Throwable th) {
                C1079b.m4607a(th, "DB", "clearHist");
                String message = th.getMessage();
                if (!TextUtils.isEmpty(message)) {
                    message.contains("no such table");
                }
            }
            if (sQLiteDatabaseOpenOrCreateDatabase == null || !sQLiteDatabaseOpenOrCreateDatabase.isOpen()) {
                return;
            }
            sQLiteDatabaseOpenOrCreateDatabase.close();
        } catch (Throwable th2) {
            try {
                C1079b.m4607a(th2, "DB", "clearHist p2");
                if (sQLiteDatabaseOpenOrCreateDatabase == null || !sQLiteDatabaseOpenOrCreateDatabase.isOpen()) {
                    return;
                }
                sQLiteDatabaseOpenOrCreateDatabase.close();
            } finally {
                if (sQLiteDatabaseOpenOrCreateDatabase != null && sQLiteDatabaseOpenOrCreateDatabase.isOpen()) {
                    sQLiteDatabaseOpenOrCreateDatabase.close();
                }
            }
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m4494b(Context context) {
        try {
            m4484c();
            m4485c(context);
            this.f4228j = false;
            this.f4222d = null;
            this.f4232n = 0L;
        } catch (Throwable th) {
            C1079b.m4607a(th, "Cache", "destroy part");
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m4490a(AMapLocationClientOption aMapLocationClientOption) {
        this.f4225g = aMapLocationClientOption.isNeedAddress();
        this.f4224f = aMapLocationClientOption.isOffset();
        this.f4220b = aMapLocationClientOption.isLocationCacheEnable();
        this.f4226h = String.valueOf(aMapLocationClientOption.getGeoLanguage());
    }

    /* JADX INFO: renamed from: a */
    private boolean m4478a(C1056a c1056a, boolean z) {
        if (m4481a(z)) {
            return c1056a == null || C1078a.m4567a(c1056a.getTime()) || z;
        }
        return false;
    }

    /* JADX INFO: renamed from: a */
    private boolean m4481a(boolean z) {
        if (C1078a.m4579e() || z) {
            return this.f4220b || C1078a.m4581f() || z;
        }
        return false;
    }

    /* JADX WARN: Removed duplicated region for block: B:63:0x00d5  */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final C1056a m4487a(C1061e c1061e, boolean z, C1056a c1056a, C1067k c1067k, StringBuilder sb, String str, Context context, boolean z2) {
        C1060d c1060d;
        boolean z3;
        String str2;
        C1056a c1056aM4486a;
        String str3;
        if (!m4478a(c1056a, z2)) {
            return null;
        }
        try {
            C1060d c1060dM4390e = c1061e.m4390e();
            boolean z4 = !(c1060dM4390e == null && this.f4223e == null) && ((c1060d = this.f4223e) == null || !c1060d.equals(c1060dM4390e));
            if (c1056a != null) {
                z3 = c1056a.getAccuracy() > 299.0f && c1067k.m4450e().size() > 5;
            } else {
                z3 = false;
            }
            if (c1056a != null && (str3 = this.f4222d) != null && !z3 && !z4) {
                boolean zM4719a = C1087j.m4719a(str3, sb.toString());
                boolean z5 = this.f4221c != 0 && C1087j.m4727b() - this.f4221c < 3000;
                if ((zM4719a || z5) && C1087j.m4717a(c1056a)) {
                    c1056a.m4302e("mem");
                    c1056a.setLocationType(2);
                    return c1056a;
                }
                if (zM4719a) {
                    this.f4221c = 0L;
                } else {
                    this.f4221c = C1087j.m4727b();
                }
            } else {
                this.f4221c = C1087j.m4727b();
            }
            String str4 = this.f4231m;
            if (str4 == null || str.equals(str4)) {
                if (this.f4231m == null) {
                    this.f4232n = C1087j.m4706a();
                    this.f4231m = str;
                } else {
                    this.f4232n = C1087j.m4706a();
                }
            } else if (C1087j.m4706a() - this.f4232n >= 3000) {
                this.f4232n = C1087j.m4706a();
                this.f4231m = str;
            } else {
                str2 = this.f4231m;
                c1056aM4486a = (!z3 || z) ? null : m4486a(context, str2, sb, false, false);
                if ((z && !C1087j.m4717a(c1056aM4486a)) || z3 || z) {
                    return null;
                }
                this.f4221c = 0L;
                c1056aM4486a.setLocationType(4);
                return c1056aM4486a;
            }
            str2 = str;
            if (z3) {
            }
            if (z) {
                this.f4221c = 0L;
                c1056aM4486a.setLocationType(4);
                return c1056aM4486a;
            }
            this.f4221c = 0L;
            c1056aM4486a.setLocationType(4);
            return c1056aM4486a;
            return null;
        } catch (Throwable unused) {
            return null;
        }
    }
}
