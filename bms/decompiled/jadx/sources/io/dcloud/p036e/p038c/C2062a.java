package io.dcloud.p036e.p038c;

import android.app.Activity;
import android.content.Context;
import android.content.pm.ActivityInfo;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Message;
import android.text.TextUtils;
import android.widget.LinearLayout;
import android.widget.TextView;
import io.dcloud.common.adapter.util.CanvasHelper;
import io.dcloud.common.p033ui.C1996b;
import io.dcloud.common.util.AESUtil;
import io.dcloud.common.util.Base64;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.language.LanguageUtil;
import io.dcloud.feature.internal.sdk.SDK;
import io.dcloud.feature.p054ui.nativeui.C2285b;
import io.dcloud.p036e.p040d.C2075b;
import io.dcloud.p044f.C2084a;
import io.dcloud.sdk.core.util.Const;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.e.c.a */
/* JADX INFO: loaded from: classes2.dex */
public class C2062a {

    /* JADX INFO: renamed from: a */
    private static C2062a f5489a;

    /* JADX INFO: renamed from: b */
    private volatile Context f5490b;

    /* JADX INFO: renamed from: c */
    private boolean f5491c = false;

    /* JADX INFO: renamed from: d */
    private Handler f5492d = new a();

    /* JADX INFO: renamed from: io.dcloud.e.c.a$a */
    class a extends Handler {
        a() {
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            try {
                C2062a.this.m5717a();
            } catch (Exception unused) {
            }
            sendEmptyMessageDelayed(1, Double.valueOf((Math.random() + 1.0d) * 1000.0d * 60.0d).longValue());
        }
    }

    /* JADX INFO: renamed from: io.dcloud.e.c.a$b */
    class b extends Handler {
        b() {
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            try {
                C2062a.this.m5717a();
            } catch (Exception e) {
                e.printStackTrace();
            }
            sendEmptyMessageDelayed(1, Double.valueOf((Math.random() + 1.0d) * 1000.0d * 60.0d).longValue());
        }
    }

    private C2062a() {
        if (f5489a != null) {
            throw new IllegalStateException();
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:21:0x007f A[Catch: Exception -> 0x0084, TRY_LEAVE, TryCatch #1 {Exception -> 0x0084, blocks: (B:3:0x000d, B:5:0x0018, B:7:0x001c, B:9:0x002a, B:12:0x0032, B:14:0x0039, B:19:0x0064, B:21:0x007f), top: B:26:0x000d }] */
    /* JADX INFO: renamed from: b */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private Map<String, Object> m5721b() {
        Class<?> cls;
        HashMap map = new HashMap();
        map.put("app_id", "");
        try {
            byte[] bArrDecode2bytes = Base64.decode2bytes(C2075b.m5807a(1));
            if (bArrDecode2bytes == null) {
                m5718a(4);
                return map;
            }
            String strDecrypt = AESUtil.decrypt(C2084a.m5885e(), C2084a.m5880b(), bArrDecode2bytes);
            if (strDecrypt == null) {
                m5718a(4);
                return map;
            }
            try {
                try {
                    Class<?> cls2 = Class.forName(strDecrypt);
                    return (Map) cls2.getMethod("NM_getCustomInfo", new Class[0]).invoke(cls2.newInstance(), new Object[0]);
                } catch (Exception unused) {
                    cls = Class.forName(AESUtil.decrypt(C2084a.m5885e(), C2084a.m5880b(), Base64.decode2bytes(C2075b.m5807a(9))));
                    Class.forName(AESUtil.decrypt(C2084a.m5885e(), C2084a.m5880b(), Base64.decode2bytes(C2075b.m5807a(8))));
                    if (cls == null) {
                        map.put("app_id", "unknow");
                    }
                    return map;
                }
            } catch (Exception unused2) {
                cls = null;
                Class.forName(AESUtil.decrypt(C2084a.m5885e(), C2084a.m5880b(), Base64.decode2bytes(C2075b.m5807a(8))));
                if (cls == null) {
                }
                return map;
            }
        } catch (Exception unused3) {
        }
    }

    /* JADX INFO: renamed from: c */
    private String m5722c() {
        byte[] bArrDecode2bytes = Base64.decode2bytes(C2075b.m5807a(2));
        if (bArrDecode2bytes == null) {
            m5718a(4);
            return "";
        }
        String strDecrypt = AESUtil.decrypt(C2084a.m5885e(), C2084a.m5880b(), bArrDecode2bytes);
        if (strDecrypt == null) {
            m5718a(4);
            return "";
        }
        for (List<String> list : C2075b.m5809b()) {
            try {
                Class<?> cls = Class.forName(C2084a.m5881b(list.get(0)));
                return (String) cls.getMethod(C2084a.m5881b(list.get(2)), new Class[0]).invoke(cls.getDeclaredMethod(C2084a.m5881b(list.get(1)), new Class[0]).invoke(null, new Object[0]), new Object[0]);
            } catch (Exception unused) {
            }
        }
        try {
            Class<?> cls2 = Class.forName(strDecrypt);
            Object objInvoke = cls2.getMethod("getAppStatus", new Class[0]).invoke(cls2.getMethod("getInstance", new Class[0]).invoke(null, new Object[0]), new Object[0]);
            if (objInvoke != null) {
                return (String) objInvoke.getClass().getMethod("getAPPID", new Class[0]).invoke(objInvoke, new Object[0]);
            }
        } catch (Exception unused2) {
        }
        return "";
    }

    /* JADX INFO: renamed from: d */
    private String m5723d() {
        byte[] bArrDecode2bytes = Base64.decode2bytes(C2075b.m5807a(10));
        if (bArrDecode2bytes == null) {
            m5718a(4);
            return "";
        }
        String strDecrypt = AESUtil.decrypt(C2084a.m5885e(), C2084a.m5880b(), bArrDecode2bytes);
        if (strDecrypt == null) {
            m5718a(4);
            return "";
        }
        try {
            return (String) Class.forName(strDecrypt).getMethod("getAppId", new Class[0]).invoke(null, new Object[0]);
        } catch (Exception unused) {
            return "";
        }
    }

    /* JADX INFO: renamed from: e */
    public List<String> m5726e() {
        ArrayList arrayList = new ArrayList();
        try {
            ActivityInfo[] activityInfoArr = this.f5490b.getPackageManager().getPackageInfo(this.f5490b.getPackageName(), 1).activities;
            if (activityInfoArr != null) {
                for (ActivityInfo activityInfo : activityInfoArr) {
                    arrayList.add(activityInfo.name);
                }
            }
        } catch (Exception unused) {
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: f */
    public static C2062a m5724f() {
        if (f5489a == null) {
            synchronized (C2062a.class) {
                if (f5489a == null) {
                    f5489a = new C2062a();
                }
            }
        }
        return f5489a;
    }

    /* JADX INFO: renamed from: a */
    public void m5725a(Context context) {
        Handler handler;
        if (!PdrUtil.checkIntl() || LanguageUtil.getDeviceDefCountry().equalsIgnoreCase(C2084a.m5881b("KF"))) {
            this.f5490b = context;
            try {
                if (SDK.isUniMPSDK()) {
                    return;
                }
                if (Math.abs(Math.random() * 5.0d) == 5.0d && (handler = this.f5492d) != null) {
                    handler.removeMessages(1);
                    this.f5492d = null;
                }
                if (this.f5492d == null) {
                    this.f5492d = new b();
                }
                if (this.f5492d.hasMessages(1)) {
                    return;
                }
                this.f5492d.sendEmptyMessage(1);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: g */
    public void m5727g() {
        Handler handler = this.f5492d;
        if (handler != null) {
            this.f5491c = false;
            handler.removeMessages(1);
            this.f5492d = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:103:0x01d0 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:117:0x01b9 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:38:0x0104  */
    /* JADX WARN: Removed duplicated region for block: B:49:0x0133  */
    /* JADX WARN: Removed duplicated region for block: B:69:0x017e A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:75:0x01a7 A[Catch: Exception -> 0x0201, TryCatch #6 {Exception -> 0x0201, blocks: (B:73:0x0186, B:75:0x01a7, B:80:0x01ba, B:82:0x01c2, B:90:0x01e6, B:78:0x01b6), top: B:111:0x0186 }] */
    /* JADX WARN: Removed duplicated region for block: B:86:0x01da A[Catch: Exception -> 0x01e4, TryCatch #2 {Exception -> 0x01e4, blocks: (B:84:0x01d0, B:86:0x01da, B:88:0x01df), top: B:103:0x01d0 }] */
    /* JADX WARN: Removed duplicated region for block: B:88:0x01df A[Catch: Exception -> 0x01e4, TRY_LEAVE, TryCatch #2 {Exception -> 0x01e4, blocks: (B:84:0x01d0, B:86:0x01da, B:88:0x01df), top: B:103:0x01d0 }] */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void m5717a() {
        Map<String, Object> mapM5721b;
        String str;
        boolean zEquals;
        String strM5715a;
        String strM5722c;
        String strM5715a2;
        String strM5723d;
        String strM5715a3;
        boolean z;
        JSONObject jSONObject;
        boolean z2;
        JSONObject jSONObject2;
        boolean z3;
        int length;
        int i;
        Method method;
        JSONArray jSONArrayM5716a;
        List<String> listM5726e = m5726e();
        List<String> listM5808a = C2075b.m5808a();
        if (listM5726e.size() == 0 || listM5726e.contains(C2084a.m5881b(listM5808a.get(1))) || listM5726e.contains(C2084a.m5881b(listM5808a.get(4)))) {
            mapM5721b = m5721b();
            str = (String) mapM5721b.remove("app_id");
            zEquals = "unknow".equals(str);
            strM5715a = m5715a("UNIAD_CSJ_APPID", Const.TYPE_CSJ);
        } else {
            mapM5721b = null;
            str = null;
            zEquals = true;
            strM5715a = null;
        }
        if (listM5726e.size() == 0 || listM5726e.contains(C2084a.m5881b(listM5808a.get(0)))) {
            strM5722c = m5722c();
            strM5715a2 = m5715a("UNIAD_GDT_APPID", Const.TYPE_GDT);
        } else {
            strM5722c = null;
            strM5715a2 = null;
        }
        if (listM5726e.size() == 0 || listM5726e.contains(C2084a.m5881b(listM5808a.get(2)))) {
            strM5723d = m5723d();
            strM5715a3 = m5715a("UNIAD_KS_APPID", Const.TYPE_KS);
        } else {
            strM5723d = null;
            strM5715a3 = null;
        }
        JSONObject jSONObject3 = new JSONObject();
        JSONObject jSONObject4 = new JSONObject();
        HashMap map = new HashMap();
        String str2 = Const.TYPE_KS;
        String strM5881b = C2084a.m5881b("kWixxal");
        String str3 = strM5715a3;
        String strM5881b2 = C2084a.m5881b("{Wixxal");
        String str4 = strM5723d;
        String strM5881b3 = C2084a.m5881b("{WixxalW`");
        if (TextUtils.isEmpty(str) || str.equals(strM5715a)) {
            z = true;
        } else {
            JSONArray jSONArrayM5716a2 = m5716a(Const.TYPE_CSJ);
            if (!m5720a(str, jSONArrayM5716a2)) {
                if (zEquals) {
                    m5718a(6);
                }
                try {
                    map.put("r", "1");
                    map.put(strM5881b, str);
                    map.put(strM5881b2, String.valueOf(strM5715a));
                    map.put(strM5881b3, jSONArrayM5716a2);
                    if (mapM5721b != null) {
                        map.putAll(mapM5721b);
                    }
                } catch (Exception unused) {
                }
                z = false;
            }
        }
        if (TextUtils.isEmpty(strM5722c) || strM5722c.equals(strM5715a2)) {
            jSONObject = jSONObject3;
            z2 = true;
        } else {
            JSONArray jSONArrayM5716a3 = m5716a(Const.TYPE_GDT);
            if (!m5720a(strM5722c, jSONArrayM5716a3)) {
                m5718a(6);
                jSONObject = jSONObject3;
                try {
                    jSONObject.put("r", "1");
                    jSONObject.put(strM5881b, strM5722c);
                    jSONObject.put(strM5881b2, String.valueOf(strM5715a2));
                    jSONObject.put(strM5881b3, jSONArrayM5716a3);
                } catch (Exception unused2) {
                }
                z2 = false;
            }
        }
        try {
            if (!TextUtils.isEmpty(str4) && !str4.equals(str3)) {
                try {
                    jSONArrayM5716a = m5716a(str2);
                } catch (Exception unused3) {
                    str2 = str2;
                    jSONObject2 = jSONObject4;
                }
                if (!m5720a(str4, jSONArrayM5716a)) {
                    str2 = str2;
                    m5718a(6);
                    jSONObject2 = jSONObject4;
                    try {
                        jSONObject2.put("r", "1");
                        jSONObject2.put(strM5881b, str4);
                        jSONObject2.put(strM5881b2, String.valueOf(str3));
                        jSONObject2.put(strM5881b3, jSONArrayM5716a);
                    } catch (Exception unused4) {
                    }
                    z3 = false;
                    if ((!z && z2 && z3) || this.f5491c) {
                        return;
                    }
                    Method[] declaredMethods = Class.forName(AESUtil.decrypt(C2084a.m5885e(), C2084a.m5880b(), Base64.decode2bytes(C2075b.m5807a(7)))).getDeclaredMethods();
                    length = declaredMethods.length;
                    i = 0;
                    while (true) {
                        if (i >= length) {
                            method = null;
                            break;
                        }
                        method = declaredMethods[i];
                        if (method.getName().equals("pr")) {
                            break;
                        } else {
                            i++;
                        }
                    }
                    HashMap map2 = new HashMap();
                    map2.put("t", 1);
                    JSONObject jSONObject5 = new JSONObject();
                    if (!z) {
                        try {
                            jSONObject5.put(Const.TYPE_CSJ, new JSONObject(map));
                        } catch (Exception unused5) {
                        }
                    }
                    if (!z2) {
                        jSONObject5.put(Const.TYPE_GDT, jSONObject);
                    }
                    if (!z3) {
                        jSONObject5.put(str2, jSONObject2);
                    }
                    map2.put("rad", jSONObject5.toString());
                    method.setAccessible(true);
                    method.invoke(null, this.f5490b, map2);
                    this.f5491c = true;
                    return;
                }
                str2 = str2;
                jSONObject2 = jSONObject4;
                z3 = true;
                if (!z) {
                }
                Method[] declaredMethods2 = Class.forName(AESUtil.decrypt(C2084a.m5885e(), C2084a.m5880b(), Base64.decode2bytes(C2075b.m5807a(7)))).getDeclaredMethods();
                length = declaredMethods2.length;
                i = 0;
                while (true) {
                    if (i >= length) {
                    }
                    i++;
                }
                HashMap map22 = new HashMap();
                map22.put("t", 1);
                JSONObject jSONObject52 = new JSONObject();
                if (!z) {
                }
                if (!z2) {
                }
                if (!z3) {
                }
                map22.put("rad", jSONObject52.toString());
                method.setAccessible(true);
                method.invoke(null, this.f5490b, map22);
                this.f5491c = true;
                return;
            }
            Method[] declaredMethods22 = Class.forName(AESUtil.decrypt(C2084a.m5885e(), C2084a.m5880b(), Base64.decode2bytes(C2075b.m5807a(7)))).getDeclaredMethods();
            length = declaredMethods22.length;
            i = 0;
            while (true) {
                if (i >= length) {
                }
                i++;
            }
            HashMap map222 = new HashMap();
            map222.put("t", 1);
            JSONObject jSONObject522 = new JSONObject();
            if (!z) {
            }
            if (!z2) {
            }
            if (!z3) {
            }
            map222.put("rad", jSONObject522.toString());
            method.setAccessible(true);
            method.invoke(null, this.f5490b, map222);
            this.f5491c = true;
            return;
        } catch (Exception unused6) {
            return;
        }
        jSONObject2 = jSONObject4;
        z3 = true;
        if (!z) {
        }
    }

    /* JADX INFO: renamed from: a */
    private boolean m5720a(String str, JSONArray jSONArray) {
        if (jSONArray != null && jSONArray.length() > 0) {
            for (int i = 0; i < jSONArray.length(); i++) {
                if (str.equals(jSONArray.optString(i))) {
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: a */
    private String m5715a(String str, String str2) {
        byte[] bArrDecode2bytes = Base64.decode2bytes(C2075b.m5807a(3));
        if (bArrDecode2bytes == null) {
            m5718a(4);
            return "";
        }
        String strDecrypt = AESUtil.decrypt(C2084a.m5885e(), C2084a.m5880b(), bArrDecode2bytes);
        if (strDecrypt == null) {
            m5718a(4);
            return "";
        }
        try {
            return (String) Class.forName(strDecrypt).getMethod("da", String.class, String.class).invoke(null, str, str2);
        } catch (Exception unused) {
            return "";
        }
    }

    /* JADX INFO: renamed from: a */
    private JSONArray m5716a(String str) {
        byte[] bArrDecode2bytes = Base64.decode2bytes(C2075b.m5807a(3));
        if (bArrDecode2bytes == null) {
            m5718a(4);
            return null;
        }
        String strDecrypt = AESUtil.decrypt(C2084a.m5885e(), C2084a.m5880b(), bArrDecode2bytes);
        if (strDecrypt == null) {
            m5718a(4);
            return null;
        }
        try {
            return (JSONArray) Class.forName(strDecrypt).getMethod("dah", String.class).invoke(null, str);
        } catch (Exception unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    private void m5718a(int i) {
        if (this.f5490b == null) {
            return;
        }
        C2285b c2285b = new C2285b((Activity) this.f5490b, "");
        TextView textView = new TextView(this.f5490b);
        textView.setAutoLinkMask(1);
        textView.setClickable(true);
        textView.setText(C1996b.m5589a(this.f5490b).m5591a(AESUtil.decrypt(C2084a.m5885e(), C2084a.m5880b(), Base64.decode2bytes(C2075b.m5807a(i)))));
        LinearLayout linearLayout = new LinearLayout(this.f5490b);
        linearLayout.addView(textView);
        c2285b.m6355a(linearLayout, textView);
        c2285b.setDuration(1);
        c2285b.setGravity(80, c2285b.getXOffset(), c2285b.getYOffset());
        int iDip2px = CanvasHelper.dip2px(this.f5490b, 10.0f);
        int iDip2px2 = CanvasHelper.dip2px(this.f5490b, 8.0f);
        linearLayout.setPadding(iDip2px, iDip2px2, iDip2px, iDip2px2);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(iDip2px2);
        gradientDrawable.setShape(0);
        gradientDrawable.setColor(-1308622848);
        linearLayout.setBackground(gradientDrawable);
        textView.setGravity(17);
        textView.setTextColor(Color.parseColor("#ffffffff"));
        c2285b.show();
    }
}
