package io.dcloud.p058h.p059a.p061d.p062b;

import android.content.Context;
import android.net.ConnectivityManager;
import android.os.Build;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import android.webkit.WebSettings;
import android.webkit.WebView;
import androidx.core.content.ContextCompat;
import com.amap.api.col.p1093sl.C0757jv;
import com.amap.api.services.district.DistrictSearchQuery;
import com.amap.api.services.geocoder.GeocodeSearch;
import com.taobao.weex.common.WXConfig;
import com.taobao.weex.p024ui.component.WXComponent;
import com.taobao.weex.utils.tools.TimeCalculator;
import io.dcloud.p058h.p059a.p064e.C2477e;
import io.dcloud.p058h.p066c.p070c.p072b.C2491a;
import io.dcloud.p058h.p066c.p070c.p072b.p075d.C2500c;
import io.dcloud.sdk.poly.base.utils.PrivacyManager;
import java.util.Locale;
import java.util.TimeZone;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.h.a.d.b.i */
/* JADX INFO: loaded from: classes.dex */
public class C2469i {

    /* JADX INFO: renamed from: a */
    private static String f6322a = "0";

    /* JADX INFO: renamed from: b */
    private static String f6323b = "1";

    /* JADX INFO: renamed from: c */
    private static String f6324c = "3";

    /* JADX INFO: renamed from: d */
    private static String f6325d = "4";

    /* JADX INFO: renamed from: e */
    private static String f6326e = "5";

    /* JADX INFO: renamed from: f */
    private static String f6327f = "6";

    /* JADX INFO: renamed from: g */
    private static String f6328g = "7";

    /* JADX INFO: renamed from: h */
    private static boolean f6329h = false;

    /* JADX INFO: renamed from: i */
    private static String f6330i = "1";

    /* JADX INFO: renamed from: a */
    public static JSONObject m6523a(Context context) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("device", m6524b(context));
            jSONObject.put("net", m6525c(context));
            jSONObject.put(GeocodeSearch.GPS, C2466f.m6508a(context));
        } catch (Exception unused) {
        }
        return jSONObject;
    }

    /* JADX INFO: renamed from: b */
    public static JSONObject m6524b(Context context) {
        String strM6455a;
        String strM6462c = C2464d.m6462c(context);
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("type", 1);
            jSONObject.put(WXConfig.f4647os, TimeCalculator.PLATFORM_ANDROID);
            jSONObject.put("osv", Build.VERSION.RELEASE);
            jSONObject.put("vendor", Build.MANUFACTURER);
            jSONObject.put("model", Build.MODEL);
            jSONObject.put(WXComponent.PROP_FS_WRAP_CONTENT, context.getResources().getDisplayMetrics().widthPixels);
            jSONObject.put(C0757jv.f1886g, context.getResources().getDisplayMetrics().heightPixels);
            try {
                jSONObject.put("ip", C2465e.m6506a(context));
            } catch (Exception unused) {
            }
            String strM6464e = C2464d.m6464e(context);
            String str = "";
            if (TextUtils.isEmpty(strM6464e)) {
                strM6464e = "";
            }
            jSONObject.put("mac", strM6464e);
            jSONObject.put("dpi", context.getResources().getDisplayMetrics().densityDpi);
            jSONObject.put("density", context.getResources().getDisplayMetrics().density);
            jSONObject.put("lan", Locale.getDefault().getLanguage());
            jSONObject.put(DistrictSearchQuery.KEYWORDS_COUNTRY, C2500c.m6792b());
            jSONObject.put("_nl", Locale.getDefault().getCountry());
            jSONObject.put("tz", TimeZone.getDefault().getDisplayName(false, 0));
            jSONObject.put("iccid", strM6462c);
            String[] strArrM6465f = C2464d.m6465f(context);
            jSONObject.put("imei", (strArrM6465f == null || strArrM6465f.length <= 0) ? "" : TextUtils.join(",", strArrM6465f));
            String strM6514c = PrivacyManager.getInstance().m7465d() ? C2467g.m6510a().m6514c(context) : "";
            jSONObject.put("oaid", strM6514c);
            try {
                strM6455a = C2463c.m6454a().m6455a(context);
            } catch (Exception unused2) {
                strM6455a = "";
            }
            jSONObject.put("gaid", strM6455a);
            String strM6458a = C2464d.m6458a(context);
            if (TextUtils.isEmpty(strM6458a)) {
                strM6458a = "";
            }
            jSONObject.put("aid", strM6458a);
            String strM6463d = C2464d.m6463d(context);
            if (!TextUtils.isEmpty(strM6463d)) {
                str = strM6463d;
            }
            jSONObject.put("imsi", str);
            jSONObject.put("ua", m6527e(context));
        } catch (Exception e) {
            e.printStackTrace();
        }
        return jSONObject;
    }

    /* JADX INFO: renamed from: c */
    public static JSONObject m6525c(Context context) {
        String strSubstring = "460";
        String strSubstring2 = "10";
        if (C2491a.m6744a().m6755a(context) && PrivacyManager.getInstance().m7465d()) {
            try {
                String networkOperator = ((TelephonyManager) context.getSystemService("phone")).getNetworkOperator();
                if (!TextUtils.isEmpty(networkOperator) && networkOperator.length() == 5) {
                    strSubstring = networkOperator.substring(0, 3);
                    strSubstring2 = networkOperator.substring(3);
                }
            } catch (Exception unused) {
            }
        }
        JSONObject jSONObject = new JSONObject(C2466f.m6507a(context, strSubstring2));
        try {
            jSONObject.put("type", m6526d(context));
            jSONObject.put("mcc", strSubstring);
            jSONObject.put("mnc", strSubstring2);
        } catch (Exception unused2) {
        }
        return jSONObject;
    }

    /* JADX INFO: renamed from: d */
    public static String m6526d(Context context) {
        if (C2491a.m6744a().m6755a(context) && PrivacyManager.getInstance().m7465d() && ContextCompat.checkSelfPermission(context, "android.permission.ACCESS_NETWORK_STATE") == 0 && !f6329h) {
            String str = f6323b;
            ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
            if (connectivityManager != null && connectivityManager.getActiveNetworkInfo() != null) {
                str = f6322a;
                if (connectivityManager.getActiveNetworkInfo().getType() != 1) {
                    if (connectivityManager.getActiveNetworkInfo().getType() == 0) {
                        int subtype = connectivityManager.getActiveNetworkInfo().getSubtype();
                        switch (subtype) {
                            case 1:
                            case 2:
                            case 4:
                            case 7:
                                str = f6325d;
                                break;
                            case 3:
                            case 8:
                                str = f6326e;
                                break;
                            case 5:
                            case 6:
                            case 12:
                            case 14:
                                str = f6326e;
                                break;
                            case 9:
                            case 10:
                            case 11:
                            case 13:
                            case 15:
                                str = f6327f;
                                break;
                            case 16:
                            case 19:
                            default:
                                str = "" + subtype;
                                break;
                            case 17:
                            case 18:
                                str = f6326e;
                                break;
                            case 20:
                                str = f6328g;
                                break;
                        }
                    }
                } else {
                    str = f6324c;
                }
            }
            f6330i = str;
            f6329h = true;
            return str;
        }
        return f6330i;
    }

    /* JADX INFO: renamed from: e */
    public static String m6527e(Context context) {
        String strM6555a = C2477e.m6555a(context, "dcloud-ads", "u-a");
        if (!TextUtils.isEmpty(strM6555a) || !C2491a.m6744a().m6755a(context) || !PrivacyManager.getInstance().m7465d()) {
            return strM6555a;
        }
        try {
            WebView webView = new WebView(context);
            WebSettings settings = webView.getSettings();
            settings.setSavePassword(false);
            strM6555a = settings.getUserAgentString();
            webView.destroy();
            C2477e.m6556a(context, "dcloud-ads", "u-a", strM6555a);
            return strM6555a;
        } catch (Throwable unused) {
            return strM6555a;
        }
    }
}
