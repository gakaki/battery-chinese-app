package io.dcloud.p;

import android.app.Activity;
import android.content.Context;
import android.content.pm.ActivityInfo;
import android.content.pm.ApplicationInfo;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.widget.LinearLayout;
import android.widget.TextView;
import io.dcloud.common.adapter.util.CanvasHelper;
import io.dcloud.common.util.AESUtil;
import io.dcloud.common.util.Base64;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.language.LanguageUtil;
import io.dcloud.feature.internal.sdk.SDK;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class b {
    private static b d;
    private volatile Context a;
    private boolean b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Handler f734c = new a();

    /* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
    class a extends Handler {
        a() {
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            try {
                b.this.a();
            } catch (Exception unused) {
            }
            sendEmptyMessageDelayed(1, Double.valueOf((Math.random() + 1.0d) * 1000.0d * 60.0d).longValue());
        }
    }

    /* JADX INFO: renamed from: io.dcloud.p.b$b, reason: collision with other inner class name */
    /* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
    class HandlerC0135b extends Handler {
        HandlerC0135b() {
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            try {
                b.this.a();
            } catch (Exception e) {
                e.printStackTrace();
            }
            sendEmptyMessageDelayed(1, Double.valueOf((Math.random() + 1.0d) * 1000.0d * 60.0d).longValue());
        }
    }

    private b() {
        if (d != null) {
            throw new IllegalStateException();
        }
    }

    private String b(String str) {
        Bundle bundle;
        try {
            ApplicationInfo applicationInfo = this.a.getPackageManager().getPackageInfo(this.a.getPackageName(), 128).applicationInfo;
            return (applicationInfo == null || (bundle = applicationInfo.metaData) == null) ? "" : bundle.getString(str);
        } catch (Exception unused) {
            return "";
        }
    }

    private String c() {
        byte[] bArrDecode2bytes = Base64.decode2bytes(p4.a(2));
        if (bArrDecode2bytes == null) {
            a(4);
            return "";
        }
        String strDecrypt = AESUtil.decrypt(d1.e(), d1.b(), bArrDecode2bytes);
        if (strDecrypt == null) {
            a(4);
            return "";
        }
        for (List list : p4.b()) {
            try {
                Class<?> cls = Class.forName(d1.b((String) list.get(0)));
                return (String) cls.getMethod(d1.b((String) list.get(2)), null).invoke(cls.getDeclaredMethod(d1.b((String) list.get(1)), null).invoke(null, null), null);
            } catch (Exception unused) {
            }
        }
        try {
            Class<?> cls2 = Class.forName(strDecrypt);
            Object objInvoke = cls2.getMethod("getAppStatus", null).invoke(cls2.getMethod("getInstance", null).invoke(null, null), null);
            if (objInvoke != null) {
                return (String) objInvoke.getClass().getMethod("getAPPID", null).invoke(objInvoke, null);
            }
        } catch (Exception unused2) {
        }
        return "";
    }

    private String d() {
        byte[] bArrDecode2bytes = Base64.decode2bytes(p4.a(10));
        if (bArrDecode2bytes == null) {
            a(4);
            return "";
        }
        String strDecrypt = AESUtil.decrypt(d1.e(), d1.b(), bArrDecode2bytes);
        if (strDecrypt == null) {
            a(4);
            return "";
        }
        try {
            return (String) Class.forName(strDecrypt).getMethod("getAppId", null).invoke(null, null);
        } catch (Exception unused) {
            return "";
        }
    }

    private String e() {
        try {
            for (List list : p4.c()) {
                try {
                    Class<?> cls = Class.forName(d1.b((String) list.get(0)));
                    Method declaredMethod = cls.getDeclaredMethod(d1.b((String) list.get(1)), null);
                    declaredMethod.setAccessible(true);
                    return (String) cls.getMethod(d1.b((String) list.get(2)), null).invoke(declaredMethod.invoke(null, null), null);
                } catch (Exception unused) {
                }
            }
            return "";
        } catch (Exception unused2) {
            return "";
        }
    }

    public static b g() {
        if (d == null) {
            synchronized (b.class) {
                if (d == null) {
                    d = new b();
                }
            }
        }
        return d;
    }

    public List f() {
        ArrayList arrayList = new ArrayList();
        try {
            ActivityInfo[] activityInfoArr = this.a.getPackageManager().getPackageInfo(this.a.getPackageName(), 1).activities;
            if (activityInfoArr != null) {
                for (ActivityInfo activityInfo : activityInfoArr) {
                    arrayList.add(activityInfo.name);
                }
            }
        } catch (Exception unused) {
        }
        return arrayList;
    }

    public void h() {
        Handler handler = this.f734c;
        if (handler != null) {
            this.b = false;
            handler.removeMessages(1);
            this.f734c = null;
        }
    }

    public void a(Context context) {
        Handler handler;
        if (!PdrUtil.checkIntl() || LanguageUtil.getDeviceDefCountry().equalsIgnoreCase(d1.b("KF"))) {
            this.a = context;
            try {
                if (SDK.isUniMPSDK()) {
                    return;
                }
                if (Math.abs(Math.random() * 5.0d) == 5.0d && (handler = this.f734c) != null) {
                    handler.removeMessages(1);
                    this.f734c = null;
                }
                if (this.f734c == null) {
                    this.f734c = new HandlerC0135b();
                }
                if (this.f734c.hasMessages(1)) {
                    return;
                }
                this.f734c.sendEmptyMessage(1);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:18:0x0079 A[Catch: Exception -> 0x007e, TRY_LEAVE, TryCatch #1 {Exception -> 0x007e, blocks: (B:3:0x000d, B:5:0x0018, B:7:0x001c, B:9:0x002a, B:13:0x0033, B:16:0x005e, B:18:0x0079), top: B:22:0x000d }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private java.util.Map b() {
        /*
            r6 = this;
            java.util.HashMap r0 = new java.util.HashMap
            r0.<init>()
            java.lang.String r1 = ""
            java.lang.String r2 = "app_id"
            r0.put(r2, r1)
            r1 = 1
            java.lang.String r1 = io.dcloud.p.p4.a(r1)     // Catch: java.lang.Exception -> L7e
            byte[] r1 = io.dcloud.common.util.Base64.decode2bytes(r1)     // Catch: java.lang.Exception -> L7e
            r3 = 4
            if (r1 != 0) goto L1c
            r6.a(r3)     // Catch: java.lang.Exception -> L7e
            return r0
        L1c:
            java.lang.String r4 = io.dcloud.p.d1.e()     // Catch: java.lang.Exception -> L7e
            java.lang.String r5 = io.dcloud.p.d1.b()     // Catch: java.lang.Exception -> L7e
            java.lang.String r1 = io.dcloud.common.util.AESUtil.decrypt(r4, r5, r1)     // Catch: java.lang.Exception -> L7e
            if (r1 != 0) goto L2e
            r6.a(r3)     // Catch: java.lang.Exception -> L7e
            return r0
        L2e:
            r3 = 0
            java.lang.Class r1 = java.lang.Class.forName(r1)     // Catch: java.lang.Exception -> L44
            java.lang.Object r2 = r1.newInstance()     // Catch: java.lang.Exception -> L7e
            java.lang.String r4 = "NM_getCustomInfo"
            java.lang.reflect.Method r1 = r1.getMethod(r4, r3)     // Catch: java.lang.Exception -> L7e
            java.lang.Object r1 = r1.invoke(r2, r3)     // Catch: java.lang.Exception -> L7e
            java.util.Map r1 = (java.util.Map) r1     // Catch: java.lang.Exception -> L7e
            return r1
        L44:
            java.lang.String r1 = io.dcloud.p.d1.e()     // Catch: java.lang.Exception -> L5e
            java.lang.String r4 = io.dcloud.p.d1.b()     // Catch: java.lang.Exception -> L5e
            r5 = 9
            java.lang.String r5 = io.dcloud.p.p4.a(r5)     // Catch: java.lang.Exception -> L5e
            byte[] r5 = io.dcloud.common.util.Base64.decode2bytes(r5)     // Catch: java.lang.Exception -> L5e
            java.lang.String r1 = io.dcloud.common.util.AESUtil.decrypt(r1, r4, r5)     // Catch: java.lang.Exception -> L5e
            java.lang.Class r3 = java.lang.Class.forName(r1)     // Catch: java.lang.Exception -> L5e
        L5e:
            java.lang.String r1 = io.dcloud.p.d1.e()     // Catch: java.lang.Exception -> L7e
            java.lang.String r4 = io.dcloud.p.d1.b()     // Catch: java.lang.Exception -> L7e
            r5 = 8
            java.lang.String r5 = io.dcloud.p.p4.a(r5)     // Catch: java.lang.Exception -> L7e
            byte[] r5 = io.dcloud.common.util.Base64.decode2bytes(r5)     // Catch: java.lang.Exception -> L7e
            java.lang.String r1 = io.dcloud.common.util.AESUtil.decrypt(r1, r4, r5)     // Catch: java.lang.Exception -> L7e
            java.lang.Class.forName(r1)     // Catch: java.lang.Exception -> L7e
            if (r3 != 0) goto L7e
            java.lang.String r1 = "unknow"
            r0.put(r2, r1)     // Catch: java.lang.Exception -> L7e
        L7e:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: io.dcloud.p.b.b():java.util.Map");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Can't wrap try/catch for region: R(30:0|2|(1:10)(1:9)|11|(1:17)(1:16)|18|(1:24)(1:23)|25|(12:(32:27|(0)(1:30)|33|149|34|(1:48)(2:38|(5:(1:41)(1:43)|151|44|(1:46)|47)(0))|167|49|(1:58)(2:53|(4:55|157|56|57)(0))|155|59|(4:61|(5:63|165|64|(7:66|159|67|68|147|69|70)|73)(1:71)|72|73)(0)|171|76|(3:78|(4:80|153|81|(4:83|161|84|85)(1:87))(1:89)|90)(0)|93|(6:177|95|96|175|97|(2:99|(5:101|163|102|103|(11:173|117|(1:(2:119|(2:180|121)(1:122))(2:179|123))|124|(2:169|126)|(1:128)|(1:130)|(1:132)|(1:134)|135|136)(1:182))))(1:107)|108|109|(0)|115|173|117|(2:(0)(0)|122)|124|(0)|(0)|(0)|(0)|(0)|135|136)(1:31)|173|117|(2:(0)(0)|122)|124|(0)|(0)|(0)|(0)|(0)|135|136)|32|33|149|34|(2:36|48)(0)|167|49|(2:51|58)(0)|155|59|(0)(0)|171|76|(0)(0)|93|(0)(0)|108|109|(0)|115|(1:(0))) */
    /* JADX WARN: Code restructure failed: missing block: B:74:0x01b8, code lost:
    
        r12 = r18;
     */
    /* JADX WARN: Code restructure failed: missing block: B:91:0x0205, code lost:
    
        r19 = r9;
        r9 = io.dcloud.sdk.core.util.Const.TYPE_PG;
        r15 = r3;
        r20 = r11;
     */
    /* JADX WARN: Removed duplicated region for block: B:107:0x026a  */
    /* JADX WARN: Removed duplicated region for block: B:111:0x0273 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:119:0x02a0 A[Catch: Exception -> 0x0304, TryCatch #13 {Exception -> 0x0304, blocks: (B:117:0x027f, B:119:0x02a0, B:124:0x02b3, B:135:0x02e8, B:122:0x02af), top: B:173:0x027f }] */
    /* JADX WARN: Removed duplicated region for block: B:128:0x02d2 A[Catch: Exception -> 0x02e8, TryCatch #11 {Exception -> 0x02e8, blocks: (B:126:0x02c8, B:128:0x02d2, B:130:0x02d7, B:132:0x02dc, B:134:0x02e1), top: B:169:0x02c8 }] */
    /* JADX WARN: Removed duplicated region for block: B:130:0x02d7 A[Catch: Exception -> 0x02e8, TryCatch #11 {Exception -> 0x02e8, blocks: (B:126:0x02c8, B:128:0x02d2, B:130:0x02d7, B:132:0x02dc, B:134:0x02e1), top: B:169:0x02c8 }] */
    /* JADX WARN: Removed duplicated region for block: B:132:0x02dc A[Catch: Exception -> 0x02e8, TryCatch #11 {Exception -> 0x02e8, blocks: (B:126:0x02c8, B:128:0x02d2, B:130:0x02d7, B:132:0x02dc, B:134:0x02e1), top: B:169:0x02c8 }] */
    /* JADX WARN: Removed duplicated region for block: B:134:0x02e1 A[Catch: Exception -> 0x02e8, TRY_LEAVE, TryCatch #11 {Exception -> 0x02e8, blocks: (B:126:0x02c8, B:128:0x02d2, B:130:0x02d7, B:132:0x02dc, B:134:0x02e1), top: B:169:0x02c8 }] */
    /* JADX WARN: Removed duplicated region for block: B:169:0x02c8 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:177:0x0225 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:179:0x02b2 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:48:0x014c  */
    /* JADX WARN: Removed duplicated region for block: B:58:0x0179  */
    /* JADX WARN: Removed duplicated region for block: B:61:0x0180 A[Catch: Exception -> 0x01b8, TRY_LEAVE, TryCatch #4 {Exception -> 0x01b8, blocks: (B:59:0x017a, B:61:0x0180), top: B:155:0x017a }] */
    /* JADX WARN: Removed duplicated region for block: B:71:0x01b0  */
    /* JADX WARN: Removed duplicated region for block: B:78:0x01c3 A[Catch: Exception -> 0x0205, TRY_LEAVE, TryCatch #12 {Exception -> 0x0205, blocks: (B:76:0x01bd, B:78:0x01c3), top: B:171:0x01bd }] */
    /* JADX WARN: Removed duplicated region for block: B:89:0x01fb  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void a() {
        /*
            Method dump skipped, instruction units count: 773
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: io.dcloud.p.b.a():void");
    }

    private boolean a(String str, JSONArray jSONArray) {
        if (jSONArray != null && jSONArray.length() > 0) {
            for (int i = 0; i < jSONArray.length(); i++) {
                if (str.equals(jSONArray.optString(i))) {
                    return true;
                }
            }
        }
        return false;
    }

    private String a(String str, String str2) {
        byte[] bArrDecode2bytes = Base64.decode2bytes(p4.a(3));
        if (bArrDecode2bytes == null) {
            a(4);
            return "";
        }
        String strDecrypt = AESUtil.decrypt(d1.e(), d1.b(), bArrDecode2bytes);
        if (strDecrypt == null) {
            a(4);
            return "";
        }
        try {
            return (String) Class.forName(strDecrypt).getMethod("da", String.class, String.class).invoke(null, str, str2);
        } catch (Exception unused) {
            return "";
        }
    }

    private JSONArray a(String str) {
        byte[] bArrDecode2bytes = Base64.decode2bytes(p4.a(3));
        if (bArrDecode2bytes == null) {
            a(4);
            return null;
        }
        String strDecrypt = AESUtil.decrypt(d1.e(), d1.b(), bArrDecode2bytes);
        if (strDecrypt == null) {
            a(4);
            return null;
        }
        try {
            return (JSONArray) Class.forName(strDecrypt).getMethod("dah", String.class).invoke(null, str);
        } catch (Exception unused) {
            return null;
        }
    }

    private void a(int i) {
        if (this.a == null) {
            return;
        }
        g0 g0Var = new g0((Activity) this.a, "");
        TextView textView = new TextView(this.a);
        textView.setAutoLinkMask(1);
        textView.setClickable(true);
        textView.setText(z3.a(this.a).a(AESUtil.decrypt(d1.e(), d1.b(), Base64.decode2bytes(p4.a(i)))));
        LinearLayout linearLayout = new LinearLayout(this.a);
        linearLayout.addView(textView);
        g0Var.a(linearLayout, textView);
        g0Var.setDuration(1);
        g0Var.setGravity(80, g0Var.getXOffset(), g0Var.getYOffset());
        int iDip2px = CanvasHelper.dip2px(this.a, 10.0f);
        int iDip2px2 = CanvasHelper.dip2px(this.a, 8.0f);
        linearLayout.setPadding(iDip2px, iDip2px2, iDip2px, iDip2px2);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(iDip2px2);
        gradientDrawable.setShape(0);
        gradientDrawable.setColor(-1308622848);
        linearLayout.setBackground(gradientDrawable);
        textView.setGravity(17);
        textView.setTextColor(Color.parseColor("#ffffffff"));
        g0Var.show();
    }
}
