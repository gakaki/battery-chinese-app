package io.dcloud.p058h.p066c.p070c.p072b.p073b;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import com.amap.api.services.geocoder.GeocodeSearch;
import com.facebook.common.callercontext.ContextChain;
import com.taobao.weex.common.WXConfig;
import com.taobao.weex.p023el.parse.Operators;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.common.util.JSUtil;
import io.dcloud.p058h.p059a.p061d.p062b.C2466f;
import io.dcloud.p058h.p059a.p061d.p062b.C2469i;
import io.dcloud.p058h.p066c.C2482a;
import io.dcloud.p058h.p066c.p070c.p072b.C2491a;
import io.dcloud.p058h.p066c.p070c.p072b.p075d.C2499b;
import io.dcloud.p058h.p066c.p070c.p072b.p075d.C2500c;
import io.dcloud.p058h.p066c.p070c.p072b.p075d.C2501d;
import io.dcloud.p058h.p066c.p070c.p072b.p075d.C2505h;
import io.dcloud.sdk.core.p097b.C2649a;
import io.dcloud.sdk.poly.base.utils.PrivacyManager;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.InputStreamReader;
import java.text.SimpleDateFormat;
import java.util.HashMap;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.h.c.c.b.b.e */
/* JADX INFO: loaded from: classes.dex */
public final class C2496e {
    /* JADX INFO: renamed from: a */
    static HashMap<String, Object> m6777a(Context context) {
        String str;
        HashMap<String, Object> map = new HashMap<>();
        map.put(ContextChain.TAG_PRODUCT, "a");
        map.put("appid", C2482a.m6616d().m6621b().getAppId());
        try {
            map.put("pname", context.getApplicationInfo().loadLabel(context.getPackageManager()));
        } catch (Exception unused) {
        }
        map.put("pn", context.getPackageName());
        try {
            str = context.getPackageManager().getPackageInfo(context.getPackageName(), 1).versionName;
        } catch (Exception e) {
            e.printStackTrace();
            str = null;
        }
        map.put("pv", str);
        map.put("imei", C2505h.m6823a(context, true, true));
        map.put("md", Build.MODEL);
        map.put("vd", Build.MANUFACTURER);
        map.put(WXConfig.f4647os, Integer.valueOf(Build.VERSION.SDK_INT));
        map.put("vb", C2500c.m6790a());
        map.put("net", C2469i.m6526d(context));
        map.put("mc", C2500c.m6791a(context));
        map.put("paid", C2482a.m6616d().m6621b().getAdId());
        map.put("dw", Integer.valueOf(context.getResources().getDisplayMetrics().widthPixels));
        map.put("dh", Integer.valueOf(context.getResources().getDisplayMetrics().heightPixels));
        map.put("psap", "dcloud,wanka,youdao,common");
        map.put("psas", "");
        map.put("ps", 0);
        map.put("psd", 0);
        map.put("data", m6779b(context));
        map.put("pap", "1");
        map.put("papi", "1");
        map.put("psp", TextUtils.join(",", C2649a.m7407b().m7413c()));
        map.put("psaf", WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
        map.put("psdk", Integer.valueOf(C2500c.m6793c()));
        map.put("mpap", "1");
        map.put("dpsp", "1");
        map.put("bm", m6780c(context));
        map.put("um", m6781d(context));
        map.put("aws", m6778a() ? "1" : WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
        map.put("root", C2499b.m6786a() ? "1" : WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
        map.put("ud", C2499b.m6788b(context) ? "1" : WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
        map.put("wp", C2499b.m6789c(context) ? "1" : WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
        map.put("acc", C2499b.m6787a(context) ? "1" : WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
        map.put("emu", C2501d.m6806i().m6807a(context) ? "1" : WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
        while (map.values().remove(null)) {
        }
        while (map.values().remove("null")) {
        }
        return map;
    }

    /* JADX INFO: renamed from: b */
    private static String m6779b(Context context) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("net", C2469i.m6525c(context));
            jSONObject.put("device", C2469i.m6524b(context));
            jSONObject.put(GeocodeSearch.GPS, C2466f.m6508a(context));
        } catch (Exception unused) {
        }
        return jSONObject.toString();
    }

    /* JADX INFO: renamed from: c */
    private static String m6780c(Context context) {
        if (C2491a.m6744a().m6755a(context) && PrivacyManager.getInstance().m7465d()) {
            try {
                File file = new File("/proc/sys/kernel/random/boot_id");
                if (file.exists()) {
                    FileInputStream fileInputStream = new FileInputStream(file);
                    byte[] bArr = new byte[37];
                    fileInputStream.read(bArr);
                    String str = new String(bArr);
                    try {
                        fileInputStream.close();
                        return str;
                    } catch (Exception unused) {
                        return str;
                    }
                }
            } catch (Exception unused2) {
            }
        }
        return "";
    }

    /* JADX INFO: renamed from: d */
    private static String m6781d(Context context) {
        if (!C2491a.m6744a().m6755a(context) || !PrivacyManager.getInstance().m7465d()) {
            return "";
        }
        try {
            Process processExec = Runtime.getRuntime().exec("stat -c \"%x\" /data/data");
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(processExec.getInputStream()));
            StringBuffer stringBuffer = new StringBuffer();
            char[] cArr = new char[256];
            while (true) {
                int i = bufferedReader.read(cArr);
                if (i <= 0) {
                    break;
                }
                stringBuffer.append(cArr, 0, i);
            }
            bufferedReader.close();
            processExec.waitFor();
            String[] strArrSplit = stringBuffer.toString().replace(JSUtil.QUOTE, "").split("\\.");
            long time = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").parse(strArrSplit[0]).getTime();
            String strSubstring = strArrSplit[1];
            if (strSubstring.contains(Operators.PLUS)) {
                strSubstring = strSubstring.substring(0, strSubstring.indexOf(Operators.PLUS));
            }
            return (time / 1000) + Operators.DOT_STR + Long.parseLong(strSubstring.trim());
        } catch (Exception unused) {
            return Operators.DOT_STR;
        }
    }

    /* JADX INFO: renamed from: a */
    private static boolean m6778a() {
        try {
            Class.forName("com.tencent.mm.opensdk.openapi.IWXAPI");
            return true;
        } catch (ClassNotFoundException unused) {
            return false;
        }
    }
}
