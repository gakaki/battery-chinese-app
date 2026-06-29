package com.autonavi.aps.amapapi.utils;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.C0717ii;
import com.amap.api.col.p1093sl.C0728it;
import com.amap.api.col.p1093sl.C0729iu;
import com.amap.api.col.p1093sl.C0759jx;
import com.amap.api.col.p1093sl.C0800lk;
import com.amap.api.col.p1093sl.C0802lm;
import com.taobao.weex.common.WXRequest;
import io.dcloud.feature.p054ui.nativeui.C2286c;
import java.util.ArrayList;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.utils.a */
/* JADX INFO: compiled from: AuthUtil.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1078a {

    /* JADX INFO: renamed from: i */
    private static volatile boolean f4346i = false;

    /* JADX INFO: renamed from: j */
    private static boolean f4347j = true;

    /* JADX INFO: renamed from: k */
    private static int f4348k = 1000;

    /* JADX INFO: renamed from: l */
    private static int f4349l = 200;

    /* JADX INFO: renamed from: m */
    private static boolean f4350m = false;

    /* JADX INFO: renamed from: n */
    private static int f4351n = 20;

    /* JADX INFO: renamed from: o */
    private static int f4352o = 0;

    /* JADX INFO: renamed from: p */
    private static volatile int f4353p = 0;

    /* JADX INFO: renamed from: q */
    private static boolean f4354q = true;

    /* JADX INFO: renamed from: r */
    private static boolean f4355r = false;

    /* JADX INFO: renamed from: s */
    private static int f4356s = -1;

    /* JADX INFO: renamed from: t */
    private static long f4357t;

    /* JADX INFO: renamed from: u */
    private static ArrayList<String> f4358u = new ArrayList<>();

    /* JADX INFO: renamed from: v */
    private static ArrayList<String> f4359v = new ArrayList<>();

    /* JADX INFO: renamed from: w */
    private static volatile boolean f4360w = false;

    /* JADX INFO: renamed from: x */
    private static boolean f4361x = true;

    /* JADX INFO: renamed from: y */
    private static long f4362y = 300000;

    /* JADX INFO: renamed from: z */
    private static boolean f4363z = false;

    /* JADX INFO: renamed from: A */
    private static double f4322A = 0.618d;

    /* JADX INFO: renamed from: B */
    private static boolean f4323B = true;

    /* JADX INFO: renamed from: C */
    private static int f4324C = 80;

    /* JADX INFO: renamed from: D */
    private static int f4325D = 5;

    /* JADX INFO: renamed from: a */
    static long f4338a = 3600000;

    /* JADX INFO: renamed from: E */
    private static boolean f4326E = false;

    /* JADX INFO: renamed from: F */
    private static boolean f4327F = true;

    /* JADX INFO: renamed from: G */
    private static boolean f4328G = false;

    /* JADX INFO: renamed from: b */
    public static volatile long f4339b = 0;

    /* JADX INFO: renamed from: c */
    static boolean f4340c = false;

    /* JADX INFO: renamed from: H */
    private static boolean f4329H = true;

    /* JADX INFO: renamed from: I */
    private static long f4330I = -1;

    /* JADX INFO: renamed from: J */
    private static boolean f4331J = true;

    /* JADX INFO: renamed from: K */
    private static int f4332K = 1;

    /* JADX INFO: renamed from: L */
    private static boolean f4333L = false;

    /* JADX INFO: renamed from: M */
    private static int f4334M = 5;

    /* JADX INFO: renamed from: N */
    private static boolean f4335N = false;

    /* JADX INFO: renamed from: O */
    private static String f4336O = "CMjAzLjEwNy4xLjEvMTU0MDgxL2Q";

    /* JADX INFO: renamed from: P */
    private static long f4337P = 0;

    /* JADX INFO: renamed from: d */
    public static boolean f4341d = false;

    /* JADX INFO: renamed from: e */
    public static boolean f4342e = false;

    /* JADX INFO: renamed from: f */
    public static int f4343f = 20480;

    /* JADX INFO: renamed from: g */
    public static int f4344g = 10800000;

    /* JADX INFO: renamed from: h */
    public static boolean f4345h = false;

    /* JADX INFO: renamed from: a */
    public static boolean m4566a() {
        return f4347j;
    }

    /* JADX INFO: renamed from: b */
    public static int m4570b() {
        return f4349l;
    }

    /* JADX INFO: renamed from: c */
    public static int m4573c() {
        if (f4353p < 0) {
            f4353p = 0;
        }
        return f4353p;
    }

    /* JADX INFO: renamed from: d */
    public static long m4576d() {
        return f4362y;
    }

    /* JADX INFO: renamed from: e */
    public static boolean m4579e() {
        return f4361x;
    }

    /* JADX INFO: renamed from: f */
    public static boolean m4581f() {
        return f4363z;
    }

    /* JADX INFO: renamed from: g */
    public static double m4582g() {
        return f4322A;
    }

    /* JADX INFO: renamed from: h */
    public static boolean m4585h() {
        return f4323B;
    }

    /* JADX INFO: renamed from: i */
    public static int m4586i() {
        return f4324C;
    }

    /* JADX INFO: renamed from: j */
    public static int m4588j() {
        return f4325D;
    }

    /* JADX INFO: renamed from: k */
    public static boolean m4589k() {
        return f4327F;
    }

    /* JADX INFO: renamed from: l */
    public static boolean m4590l() {
        return f4328G;
    }

    /* JADX INFO: renamed from: m */
    public static boolean m4591m() {
        return f4340c;
    }

    /* JADX INFO: renamed from: n */
    public static boolean m4592n() {
        return f4329H;
    }

    /* JADX INFO: renamed from: o */
    public static long m4593o() {
        return f4330I;
    }

    /* JADX INFO: renamed from: p */
    public static boolean m4594p() {
        return f4335N;
    }

    /* JADX INFO: renamed from: q */
    public static boolean m4595q() {
        return f4333L;
    }

    /* JADX INFO: renamed from: s */
    public static boolean m4597s() {
        return f4331J && f4332K > 0;
    }

    /* JADX INFO: renamed from: t */
    public static int m4598t() {
        return f4332K;
    }

    /* JADX INFO: renamed from: u */
    public static long m4599u() {
        return f4337P;
    }

    /* JADX INFO: renamed from: a */
    public static void m4562a(final Context context) {
        if (f4346i) {
            return;
        }
        f4346i = true;
        C0717ii.m2426a(context, C1079b.m4616c(), C1079b.m4618d(), new C0717ii.a() { // from class: com.autonavi.aps.amapapi.utils.a.1
            @Override // com.amap.api.col.p1093sl.C0717ii.a
            /* JADX INFO: renamed from: a */
            public final void mo2039a(C0717ii.b bVar) {
                C1078a.m4568a(context, bVar);
            }
        });
    }

    /* JADX INFO: renamed from: a */
    private static void m4564a(C0717ii.b bVar, SharedPreferences.Editor editor) {
        try {
            C0717ii.b.a aVar = bVar.f1512g;
            if (aVar != null) {
                boolean z = aVar.f1515a;
                f4347j = z;
                C1086i.m4698a(editor, "exception", z);
                JSONObject jSONObject = aVar.f1517c;
                if (jSONObject != null) {
                    f4348k = jSONObject.optInt("fn", f4348k);
                    int iOptInt = jSONObject.optInt("mpn", f4349l);
                    f4349l = iOptInt;
                    if (iOptInt > 500) {
                        f4349l = 500;
                    }
                    if (f4349l < 30) {
                        f4349l = 30;
                    }
                    f4350m = C0717ii.m2441a(jSONObject.optString("igu"), false);
                    f4351n = jSONObject.optInt("ms", f4351n);
                    f4353p = jSONObject.optInt("rot", 0);
                    f4352o = jSONObject.optInt("pms", 0);
                }
                C0800lk.m3194a(f4348k, f4350m, f4351n, f4352o);
                C0802lm.m3207a(f4350m, f4352o);
                C1086i.m4695a(editor, "fn", f4348k);
                C1086i.m4695a(editor, "mpn", f4349l);
                C1086i.m4698a(editor, "igu", f4350m);
                C1086i.m4695a(editor, "ms", f4351n);
                C1086i.m4695a(editor, "rot", f4353p);
                C1086i.m4695a(editor, "pms", f4352o);
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "AuthUtil", "loadConfigDataUploadException");
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m4565a(JSONObject jSONObject, SharedPreferences.Editor editor) {
        try {
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("11G");
            if (jSONObjectOptJSONObject != null) {
                boolean zM2441a = C0717ii.m2441a(jSONObjectOptJSONObject.optString("able"), true);
                f4361x = zM2441a;
                if (zM2441a) {
                    f4362y = jSONObjectOptJSONObject.optInt(C2286c.f6186a, 300) * 1000;
                }
                f4363z = C0717ii.m2441a(jSONObjectOptJSONObject.optString("fa"), false);
                f4322A = Math.min(1.0d, Math.max(0.2d, jSONObjectOptJSONObject.optDouble("ms", 0.618d)));
                C1086i.m4698a(editor, "ca", f4361x);
                C1086i.m4696a(editor, "ct", f4362y);
                C1086i.m4698a(editor, "11G_fa", f4363z);
                C1086i.m4697a(editor, "11G_ms", String.valueOf(f4322A));
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "AuthUtil", "loadConfigDataCacheAble");
        }
    }

    /* JADX INFO: renamed from: a */
    static boolean m4568a(Context context, C0717ii.b bVar) {
        SharedPreferences.Editor editorM4690a;
        try {
            editorM4690a = C1086i.m4690a(context, "pref");
            try {
                m4564a(bVar, editorM4690a);
                m4574c(context);
                JSONObject jSONObject = bVar.f1511f;
                if (jSONObject == null) {
                    if (editorM4690a != null) {
                        try {
                            C1086i.m4693a(editorM4690a);
                        } catch (Throwable unused) {
                        }
                    }
                    return true;
                }
                m4563a(context, jSONObject, editorM4690a);
                m4565a(jSONObject, editorM4690a);
                m4577d(jSONObject, editorM4690a);
                m4580f(jSONObject, editorM4690a);
                m4584h(jSONObject, editorM4690a);
                m4583g(jSONObject, editorM4690a);
                m4587i(jSONObject, editorM4690a);
                m4572b(jSONObject, editorM4690a);
                m4575c(jSONObject, editorM4690a);
                if (editorM4690a != null) {
                    try {
                        C1086i.m4693a(editorM4690a);
                    } catch (Throwable unused2) {
                    }
                }
                return true;
            } catch (Throwable unused3) {
                if (editorM4690a == null) {
                    return false;
                }
                try {
                    C1086i.m4693a(editorM4690a);
                    return false;
                } catch (Throwable unused4) {
                    return false;
                }
            }
        } catch (Throwable unused5) {
            editorM4690a = null;
        }
    }

    /* JADX INFO: renamed from: b */
    private static void m4572b(JSONObject jSONObject, SharedPreferences.Editor editor) {
        if (jSONObject == null) {
            return;
        }
        try {
            JSONObject jSONObject2 = jSONObject.getJSONObject("197");
            if (jSONObject2 != null) {
                boolean zM2441a = C0717ii.m2441a(jSONObject2.optString("able"), false);
                C1086i.m4698a(editor, "197a", zM2441a);
                if (zM2441a) {
                    C1086i.m4697a(editor, "197dv", jSONObject2.optString("sv", ""));
                    C1086i.m4697a(editor, "197tv", jSONObject2.optString("tv", ""));
                } else {
                    C1086i.m4697a(editor, "197dv", "");
                    C1086i.m4697a(editor, "197tv", "");
                }
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: c */
    private static void m4575c(JSONObject jSONObject, SharedPreferences.Editor editor) {
        if (jSONObject == null) {
            return;
        }
        try {
            JSONObject jSONObject2 = jSONObject.getJSONObject("1A6");
            if (jSONObject2 != null) {
                boolean zM2441a = C0717ii.m2441a(jSONObject2.optString("ic"), false);
                C1086i.m4698a(editor, "1A6", zM2441a);
                f4345h = zM2441a;
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: b */
    public static void m4571b(Context context) {
        if (f4360w) {
            return;
        }
        f4360w = true;
        try {
            f4347j = C1086i.m4699a(context, "pref", "exception", f4347j);
            m4574c(context);
        } catch (Throwable th) {
            C1079b.m4607a(th, "AuthUtil", "loadLastAbleState p1");
        }
        try {
            f4348k = C1086i.m4688a(context, "pref", "fn", f4348k);
            f4349l = C1086i.m4688a(context, "pref", "mpn", f4349l);
            f4350m = C1086i.m4699a(context, "pref", "igu", f4350m);
            f4351n = C1086i.m4688a(context, "pref", "ms", f4351n);
            f4353p = C1086i.m4688a(context, "pref", "rot", 0);
            int iM4688a = C1086i.m4688a(context, "pref", "pms", 0);
            f4352o = iM4688a;
            C0800lk.m3194a(f4348k, f4350m, f4351n, iM4688a);
            C0802lm.m3207a(f4350m, f4352o);
        } catch (Throwable th2) {
            C1079b.m4607a(th2, "AuthUtil", "loadLastAbleState p2");
        }
        try {
            f4361x = C1086i.m4699a(context, "pref", "ca", f4361x);
            f4362y = C1086i.m4689a(context, "pref", "ct", f4362y);
            f4363z = C1086i.m4699a(context, "pref", "11G_fa", f4363z);
            double dDoubleValue = Double.valueOf(C1086i.m4692a(context, "pref", "11G_ms", String.valueOf(f4322A))).doubleValue();
            f4322A = dDoubleValue;
            f4322A = Math.max(0.2d, dDoubleValue);
        } catch (Throwable th3) {
            C1079b.m4607a(th3, "AuthUtil", "loadLastAbleState p3");
        }
        try {
            f4340c = C1086i.m4699a(context, "pref", "fr", f4340c);
        } catch (Throwable th4) {
            C1079b.m4607a(th4, "AuthUtil", "loadLastAbleState p4");
        }
        try {
            f4329H = C1086i.m4699a(context, "pref", "asw", f4329H);
        } catch (Throwable th5) {
            C1079b.m4607a(th5, "AuthUtil", "loadLastAbleState p5");
        }
        try {
            f4330I = C1086i.m4689a(context, "pref", "awsi", f4330I);
        } catch (Throwable th6) {
            C1079b.m4607a(th6, "AuthUtil", "loadLastAbleState p6");
        }
        try {
            f4331J = C1086i.m4699a(context, "pref", "15ua", f4331J);
            f4332K = C1086i.m4688a(context, "pref", "15un", f4332K);
            f4337P = C1086i.m4689a(context, "pref", "15ust", f4337P);
        } catch (Throwable th7) {
            C1079b.m4607a(th7, "AuthUtil", "loadLastAbleState p7");
        }
        try {
            f4333L = C1086i.m4699a(context, "pref", "ok9", f4333L);
            f4334M = C1086i.m4688a(context, "pref", "ok10", f4334M);
            f4336O = C1086i.m4692a(context, "pref", "ok11", f4336O);
        } catch (Throwable th8) {
            C1079b.m4607a(th8, "AuthUtil", "loadLastAbleState p8");
        }
        try {
            f4341d = C1086i.m4699a(context, "pref", "17ya", false);
            f4342e = C1086i.m4699a(context, "pref", "17ym", false);
            f4344g = C1086i.m4688a(context, "pref", "17yi", 2) * 3600000;
            f4343f = C1086i.m4688a(context, "pref", "17yx", 100) * 1024;
        } catch (Throwable th9) {
            C1079b.m4607a(th9, "AuthUtil", "loadLastAbleState p9");
        }
        try {
            f4339b = C1087j.m4727b();
            f4338a = C1086i.m4689a(context, "pref", "13S_at", f4338a);
            f4327F = C1086i.m4699a(context, "pref", "13S_nla", f4327F);
            f4323B = C1086i.m4699a(context, "pref", "13J_able", f4323B);
            f4324C = C1086i.m4688a(context, "pref", "13J_c", f4324C);
            f4325D = C1086i.m4688a(context, "pref", "13J_t", f4325D);
        } catch (Throwable th10) {
            C1079b.m4607a(th10, "AuthUtil", "loadLastAbleState p10");
        }
        C0717ii.m2447b(context);
        try {
            String strM4692a = C1086i.m4692a(context, "pref", "13S_mlpl", (String) null);
            if (!TextUtils.isEmpty(strM4692a)) {
                f4328G = m4569a(context, new JSONArray(C0729iu.m2670c(strM4692a)));
            }
        } catch (Throwable th11) {
            C1079b.m4607a(th11, "AuthUtil", "loadLastAbleState p11");
        }
        try {
            boolean zM4699a = C1086i.m4699a(context, "pref", "197a", false);
            String strM4692a2 = C1086i.m4692a(context, "pref", "197dv", "");
            String strM4692a3 = C1086i.m4692a(context, "pref", "197tv", "");
            if (zM4699a && C1079b.f4365a.equals(strM4692a2)) {
                for (String str : C1079b.f4366b) {
                    if (str.equals(strM4692a3)) {
                        C1079b.f4365a = strM4692a3;
                    }
                }
            }
        } catch (Throwable th12) {
            C1079b.m4607a(th12, "AuthUtil", "loadLastAbleState p12");
        }
        try {
            f4345h = C1086i.m4699a(context, "pref", "1A6", f4345h);
        } catch (Throwable th13) {
            C1079b.m4607a(th13, "AuthUtil", "loadSdkEnableConfig p13");
        }
    }

    /* JADX INFO: renamed from: a */
    public static boolean m4567a(long j) {
        if (!f4361x) {
            return false;
        }
        long jM4706a = C1087j.m4706a() - j;
        long j2 = f4362y;
        return j2 < 0 || jM4706a < j2;
    }

    /* JADX INFO: renamed from: c */
    public static void m4574c(Context context) {
        try {
            C0728it c0728itM4616c = C1079b.m4616c();
            c0728itM4616c.m2634a(f4347j);
            C0759jx.m2885a(context, c0728itM4616c);
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: d */
    private static void m4577d(JSONObject jSONObject, SharedPreferences.Editor editor) {
        try {
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("13J");
            if (jSONObjectOptJSONObject != null) {
                boolean zM2441a = C0717ii.m2441a(jSONObjectOptJSONObject.optString("able"), true);
                f4323B = zM2441a;
                if (zM2441a) {
                    f4324C = jSONObjectOptJSONObject.optInt(C2286c.f6186a, f4324C);
                    f4325D = jSONObjectOptJSONObject.optInt("t", f4325D);
                }
                C1086i.m4698a(editor, "13J_able", f4323B);
                C1086i.m4695a(editor, "13J_c", f4324C);
                C1086i.m4695a(editor, "13J_t", f4325D);
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "AuthUtil", "loadConfigDataGpsGeoAble");
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m4563a(Context context, JSONObject jSONObject, SharedPreferences.Editor editor) {
        try {
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("13S");
            if (jSONObjectOptJSONObject != null) {
                try {
                    long jOptInt = jSONObjectOptJSONObject.optInt("at", 123) * WXRequest.DEFAULT_TIMEOUT_MS;
                    f4338a = jOptInt;
                    C1086i.m4696a(editor, "13S_at", jOptInt);
                } catch (Throwable th) {
                    C1079b.m4607a(th, "AuthUtil", "requestSdkAuthInterval");
                }
                m4578e(jSONObjectOptJSONObject, editor);
                try {
                    boolean zM2441a = C0717ii.m2441a(jSONObjectOptJSONObject.optString("nla"), true);
                    f4327F = zM2441a;
                    C1086i.m4698a(editor, "13S_nla", zM2441a);
                } catch (Throwable unused) {
                }
                try {
                    boolean zM2441a2 = C0717ii.m2441a(jSONObjectOptJSONObject.optString("asw"), true);
                    f4329H = zM2441a2;
                    C1086i.m4698a(editor, "asw", zM2441a2);
                } catch (Throwable unused2) {
                }
                try {
                    JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("mlpl");
                    if (jSONArrayOptJSONArray != null && jSONArrayOptJSONArray.length() > 0 && context != null) {
                        C1086i.m4697a(editor, "13S_mlpl", C0729iu.m2666b(jSONArrayOptJSONArray.toString()));
                        f4328G = m4569a(context, jSONArrayOptJSONArray);
                    } else {
                        f4328G = false;
                        C1086i.m4694a(editor, "13S_mlpl");
                    }
                } catch (Throwable unused3) {
                }
            }
        } catch (Throwable th2) {
            C1079b.m4607a(th2, "AuthUtil", "loadConfigAbleStatus");
        }
    }

    /* JADX INFO: renamed from: a */
    private static boolean m4569a(Context context, JSONArray jSONArray) {
        if (jSONArray != null) {
            try {
                if (jSONArray.length() > 0 && context != null) {
                    for (int i = 0; i < jSONArray.length(); i++) {
                        if (C1087j.m4731b(context, jSONArray.getString(i))) {
                            return true;
                        }
                    }
                }
            } catch (Throwable unused) {
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: e */
    private static void m4578e(JSONObject jSONObject, SharedPreferences.Editor editor) {
        if (jSONObject == null) {
            return;
        }
        try {
            boolean zM2441a = C0717ii.m2441a(jSONObject.optString("re"), false);
            f4340c = zM2441a;
            C1086i.m4698a(editor, "fr", zM2441a);
        } catch (Throwable th) {
            C1079b.m4607a(th, "AuthUtil", "checkReLocationAble");
        }
    }

    /* JADX INFO: renamed from: f */
    private static void m4580f(JSONObject jSONObject, SharedPreferences.Editor editor) {
        JSONArray jSONArrayOptJSONArray;
        try {
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("15O");
            if (jSONObjectOptJSONObject != null) {
                if (C0717ii.m2441a(jSONObjectOptJSONObject.optString("able"), false) && ((jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("fl")) == null || jSONArrayOptJSONArray.length() <= 0 || jSONArrayOptJSONArray.toString().contains(Build.MANUFACTURER))) {
                    f4330I = jSONObjectOptJSONObject.optInt("iv", 30) * 1000;
                } else {
                    f4330I = -1L;
                }
                C1086i.m4696a(editor, "awsi", f4330I);
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: r */
    public static String m4596r() {
        return C0729iu.m2670c(f4336O);
    }

    /* JADX INFO: renamed from: g */
    private static void m4583g(JSONObject jSONObject, SharedPreferences.Editor editor) {
        if (jSONObject == null) {
            return;
        }
        try {
            JSONObject jSONObject2 = jSONObject.getJSONObject("17Y");
            if (jSONObject2 != null) {
                boolean zM2441a = C0717ii.m2441a(jSONObject2.optString("able"), false);
                f4341d = zM2441a;
                C1086i.m4698a(editor, "17ya", zM2441a);
                boolean zM2441a2 = C0717ii.m2441a(jSONObject2.optString("mup"), false);
                f4342e = zM2441a2;
                C1086i.m4698a(editor, "17ym", zM2441a2);
                int iOptInt = jSONObject2.optInt("max", 20);
                if (iOptInt > 0) {
                    C1086i.m4695a(editor, "17yx", iOptInt);
                    f4343f = iOptInt * 1024;
                }
                int iOptInt2 = jSONObject2.optInt("inv", 3);
                if (iOptInt2 > 0) {
                    C1086i.m4695a(editor, "17yi", iOptInt2);
                    f4344g = iOptInt2 * 3600000;
                }
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: h */
    private static void m4584h(JSONObject jSONObject, SharedPreferences.Editor editor) {
        try {
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("15U");
            if (jSONObjectOptJSONObject != null) {
                boolean zM2441a = C0717ii.m2441a(jSONObjectOptJSONObject.optString("able"), true);
                int iOptInt = jSONObjectOptJSONObject.optInt("yn", f4332K);
                f4337P = jSONObjectOptJSONObject.optLong("sysTime", f4337P);
                C1086i.m4698a(editor, "15ua", zM2441a);
                C1086i.m4695a(editor, "15un", iOptInt);
                C1086i.m4696a(editor, "15ust", f4337P);
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: i */
    private static void m4587i(JSONObject jSONObject, SharedPreferences.Editor editor) {
        int i;
        if (jSONObject == null) {
            return;
        }
        try {
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("17J");
            if (jSONObjectOptJSONObject != null) {
                boolean zM2441a = C0717ii.m2441a(jSONObjectOptJSONObject.optString("able"), false);
                f4333L = zM2441a;
                C1086i.m4698a(editor, "ok9", zM2441a);
                if (zM2441a) {
                    String strOptString = jSONObjectOptJSONObject.optString("auth");
                    String strOptString2 = jSONObjectOptJSONObject.optString("ht");
                    f4336O = strOptString2;
                    C1086i.m4697a(editor, "ok11", strOptString2);
                    C0717ii.m2441a(strOptString, false);
                    f4335N = C0717ii.m2441a(jSONObjectOptJSONObject.optString("nr"), false);
                    String strOptString3 = jSONObjectOptJSONObject.optString("tm");
                    if (TextUtils.isEmpty(strOptString3) || (i = Integer.parseInt(strOptString3)) <= 0 || i >= 20) {
                        return;
                    }
                    f4334M = i;
                    C1086i.m4695a(editor, "ok10", i);
                }
            }
        } catch (Throwable unused) {
        }
    }
}
