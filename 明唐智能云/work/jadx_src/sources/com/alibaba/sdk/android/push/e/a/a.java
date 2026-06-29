package com.alibaba.sdk.android.push.e.a;

import android.content.Context;
import android.content.SharedPreferences;
import com.alibaba.sdk.android.ams.common.util.StringUtil;
import com.alibaba.sdk.android.man.util.MANConfig;
import com.alibaba.sdk.android.push.common.util.AppInfoUtil;
import com.alibaba.sdk.android.push.common.util.a.d;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class a implements com.alibaba.sdk.android.ams.common.b.b {
    private String b = null;
    private String c = null;
    private String d = null;
    private SharedPreferences a = com.alibaba.sdk.android.ams.common.a.a.j();

    private static int a(Context context, String str) {
        return context.getResources().getIdentifier(str, "string", context.getPackageName());
    }

    private static String b(Context context, String str) {
        try {
            return context.getResources().getString(a(context, str));
        } catch (Exception unused) {
            return null;
        }
    }

    private String f() {
        return "mps_deviceId_" + a();
    }

    @Override // com.alibaba.sdk.android.ams.common.b.b
    public String a() {
        if (!StringUtil.isEmpty(this.b)) {
            return this.b;
        }
        String strA = com.alibaba.sdk.android.ams.common.a.a.a(MANConfig.MAN_APPKEY_META_DATA_KEY);
        this.b = strA;
        if (!StringUtil.isEmpty(strA)) {
            return this.b;
        }
        String strB = b(com.alibaba.sdk.android.ams.common.a.a.b(), "ams_appKey");
        this.b = strB;
        return strB;
    }

    @Override // com.alibaba.sdk.android.ams.common.b.b
    public String a(Map<String, String> map, String str) {
        StringBuilder sb = new StringBuilder();
        ArrayList<String> arrayList = new ArrayList(map.keySet());
        arrayList.add(com.heytap.mcssdk.constant.b.A);
        Collections.sort(arrayList);
        for (String str2 : arrayList) {
            if (!str2.equals(d.u)) {
                boolean zEquals = com.heytap.mcssdk.constant.b.A.equals(str2);
                sb.append(str2);
                sb.append(zEquals ? d() : map.get(str2));
            }
        }
        if (map.containsKey(d.u)) {
            int i = Integer.parseInt(map.get(d.u));
            map.remove(d.u);
            if (i > d.b()) {
                return com.alibaba.sdk.android.ams.common.util.b.a().a(sb.toString());
            }
        }
        return com.alibaba.sdk.android.ams.common.util.b.a().b(sb.toString());
    }

    @Override // com.alibaba.sdk.android.ams.common.b.b
    public void a(String str) {
        this.d = str;
        this.a.edit().putString(f(), str).putLong("mps_device_store_time", System.currentTimeMillis()).commit();
    }

    @Override // com.alibaba.sdk.android.ams.common.b.b
    public void a(String str, String str2) {
        this.a.edit().putString(str, str2).commit();
    }

    @Override // com.alibaba.sdk.android.ams.common.b.b
    public String b() {
        String str = this.d;
        if (str != null) {
            return str;
        }
        String string = this.a.getString(f(), "");
        if (System.currentTimeMillis() - this.a.getLong("mps_device_store_time", 0L) > 604800000) {
            return "";
        }
        this.d = string;
        return string;
    }

    @Override // com.alibaba.sdk.android.ams.common.b.b
    public void b(String str) {
        this.a.edit().putString("mps_utdid", str).commit();
    }

    @Override // com.alibaba.sdk.android.ams.common.b.b
    public String c() {
        return this.a.getString("mps_utdid", "");
    }

    @Override // com.alibaba.sdk.android.ams.common.b.b
    public String c(String str) {
        return this.a.getString(str, "");
    }

    @Override // com.alibaba.sdk.android.ams.common.b.b
    public String d() {
        if (!StringUtil.isEmpty(this.c)) {
            return this.c;
        }
        String strA = com.alibaba.sdk.android.ams.common.a.a.a(MANConfig.MAN_APPSECRET_META_DATA_KEY);
        this.c = strA;
        if (!StringUtil.isEmpty(strA)) {
            return this.c;
        }
        String strB = b(com.alibaba.sdk.android.ams.common.a.a.b(), "ams_appSecret");
        this.c = strB;
        return strB;
    }

    @Override // com.alibaba.sdk.android.ams.common.b.b
    public void d(String str) {
        this.b = str;
    }

    @Override // com.alibaba.sdk.android.ams.common.b.b
    public String e() {
        return AppInfoUtil.getAppVersionName(com.alibaba.sdk.android.ams.common.a.a.b());
    }

    @Override // com.alibaba.sdk.android.ams.common.b.b
    public void e(String str) {
        this.c = str;
    }
}
