package io.dcloud.sdk.poly.base.utils;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.feature.p053gg.AolSplashUtil;
import io.dcloud.p058h.p059a.p064e.C2477e;
import io.dcloud.sdk.base.dcloud.C2630h;
import io.dcloud.sdk.core.adapter.IAdAdapter;
import io.dcloud.sdk.core.module.DCBaseAOL;
import io.dcloud.sdk.core.p097b.C2649a;
import java.io.File;
import java.util.ArrayList;
import java.util.GregorianCalendar;
import java.util.Iterator;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.sdk.poly.base.utils.a */
/* JADX INFO: loaded from: classes.dex */
public class C2664a {

    /* JADX INFO: renamed from: io.dcloud.sdk.poly.base.utils.a$a */
    public static class a {

        /* JADX INFO: renamed from: a */
        public boolean f7207a = true;

        /* JADX INFO: renamed from: b */
        public int f7208b;

        /* JADX INFO: renamed from: c */
        public int f7209c;

        /* JADX INFO: renamed from: d */
        public List<DCBaseAOL> f7210d;
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.poly.base.utils.a$b */
    static class b {

        /* JADX INFO: renamed from: a */
        private double f7211a;

        /* JADX INFO: renamed from: b */
        private double f7212b;

        /* JADX INFO: renamed from: c */
        private String f7213c;

        /* JADX INFO: renamed from: a */
        public String m7486a() {
            return this.f7213c;
        }

        /* JADX INFO: renamed from: a */
        public void m7487a(double d, double d2, String str) {
            this.f7211a = d;
            this.f7212b = d2;
            this.f7213c = str;
        }

        /* JADX INFO: renamed from: a */
        public boolean m7488a(double d) {
            return d >= this.f7211a && d < this.f7212b;
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m7474a(Context context, Boolean bool) {
        try {
            C2630h.m7322a((bool.booleanValue() ? "1" : WXInstanceApm.VALUE_ERROR_CODE_DEFAULT).getBytes(), 0, m7484e(context).replaceAll("/ad/", "/") + "AdEnable.dat");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: b */
    public static void m7481b(Context context, String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        m7474a(context, Boolean.valueOf(Integer.parseInt(str) == 1));
    }

    /* JADX INFO: renamed from: c */
    public static String m7482c(Context context) {
        return C2477e.m6555a(context, AolSplashUtil.showCountADReward, "servertime");
    }

    /* JADX INFO: renamed from: d */
    public static boolean m7483d(Context context) {
        try {
            String strM7485f = m7485f(context);
            return strM7485f == null ? m7479b(context).booleanValue() : "1".equals(strM7485f.replaceAll("\n", ""));
        } catch (Exception e) {
            e.printStackTrace();
            return true;
        }
    }

    /* JADX INFO: renamed from: e */
    private static String m7484e(Context context) {
        File externalCacheDir = context.getExternalCacheDir();
        if (externalCacheDir == null) {
            return "/sdcard/Android/data/" + context.getPackageName() + "/cache/ad/";
        }
        return externalCacheDir.getAbsolutePath() + "/ad/";
    }

    /* JADX INFO: renamed from: f */
    public static String m7485f(Context context) {
        String str = m7484e(context).replaceAll("/ad/", "/") + "AdEnable.dat";
        try {
            if (C2630h.m7324a(str)) {
                return new String(C2630h.m7330e(str));
            }
            return null;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: renamed from: b */
    private static Boolean m7479b(Context context) {
        try {
            return Boolean.valueOf(context.getPackageManager().getApplicationInfo(context.getPackageName(), 128).metaData.getBoolean("DCLOUD_AD_SPLASH", false));
        } catch (Exception e) {
            e.printStackTrace();
            return Boolean.FALSE;
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m7476a(Context context, String str, String str2) {
        JSONObject jSONObject;
        String strM6555a = C2477e.m6555a(context, AolSplashUtil.showCountADReward, str);
        try {
            if (TextUtils.isEmpty(strM6555a)) {
                jSONObject = new JSONObject();
            } else {
                jSONObject = new JSONObject(strM6555a);
            }
            if (jSONObject.has(str2)) {
                jSONObject.put(str2, jSONObject.optInt(str2) + 1);
            } else {
                jSONObject.put(str2, 1);
            }
            C2477e.m6556a(context, AolSplashUtil.showCountADReward, str, jSONObject.toString());
        } catch (JSONException unused) {
        }
    }

    /* JADX INFO: renamed from: b */
    public static String m7480b(DCBaseAOL dCBaseAOL) {
        IAdAdapter iAdAdapterM7411b;
        if (!dCBaseAOL.mo6895v() || (iAdAdapterM7411b = C2649a.m7407b().m7411b(dCBaseAOL.getType())) == null) {
            return null;
        }
        return iAdAdapterM7411b.getSDKVersion();
    }

    /* JADX INFO: renamed from: a */
    public static void m7473a(Context context) {
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(AolSplashUtil.showCountADReward, 0).edit();
        editorEdit.clear();
        editorEdit.apply();
    }

    /* JADX INFO: renamed from: a */
    public static void m7475a(Context context, String str) {
        C2477e.m6556a(context, AolSplashUtil.showCountADReward, "servertime", str);
    }

    /* JADX INFO: renamed from: a */
    public static boolean m7478a(long j, long j2) {
        GregorianCalendar gregorianCalendar = new GregorianCalendar();
        gregorianCalendar.setTimeInMillis(j);
        GregorianCalendar gregorianCalendar2 = new GregorianCalendar();
        gregorianCalendar2.setTimeInMillis(j2);
        return gregorianCalendar.get(1) == gregorianCalendar2.get(1) && gregorianCalendar.get(2) == gregorianCalendar2.get(2) && gregorianCalendar.get(5) == gregorianCalendar2.get(5);
    }

    /* JADX INFO: renamed from: a */
    public static List<String> m7471a(Context context, List<String> list, String str, JSONObject jSONObject, JSONObject jSONObject2) {
        JSONObject jSONObject3;
        String strOptString;
        int iOptInt;
        C2668e.m7492a(String.valueOf(str) + "---STA---" + list.toString());
        if (jSONObject != null && jSONObject.length() > 0 && list.size() > 1) {
            Iterator<String> itKeys = jSONObject.keys();
            while (itKeys.hasNext()) {
                String next = itKeys.next();
                if (!list.contains(next)) {
                    itKeys.remove();
                } else if (jSONObject.optInt(next) <= 0) {
                    itKeys.remove();
                }
            }
            ArrayList arrayList = new ArrayList(m7472a(jSONObject));
            if (list.size() != arrayList.size()) {
                for (String str2 : list) {
                    if (!arrayList.contains(str2)) {
                        arrayList.add(str2);
                    }
                }
            }
            list = arrayList;
        }
        C2668e.m7492a(String.valueOf(str) + "---PRE---" + list.toString());
        if (jSONObject2 != null && jSONObject2.length() > 0 && list.size() > 1) {
            try {
                jSONObject3 = new JSONObject(C2477e.m6555a(context, AolSplashUtil.showCountADReward, str));
            } catch (Exception unused) {
                jSONObject3 = null;
            }
            boolean z = true;
            int i = 0;
            while (jSONObject3 != null && z && i < list.size()) {
                i++;
                JSONArray jSONArrayOptJSONArray = jSONObject2.optJSONArray(list.get(0));
                if (jSONArrayOptJSONArray == null || jSONArrayOptJSONArray.length() <= 1) {
                    strOptString = "";
                    iOptInt = 0;
                } else {
                    strOptString = jSONArrayOptJSONArray.optString(0);
                    iOptInt = jSONArrayOptJSONArray.optInt(1);
                }
                if (iOptInt > jSONObject3.optInt(strOptString) || iOptInt == 0) {
                    z = false;
                } else {
                    list.add(list.remove(0));
                }
            }
        }
        C2668e.m7492a(String.valueOf(str) + "---AFT---" + list.toString());
        return list;
    }

    /* JADX INFO: renamed from: a */
    private static List<String> m7472a(JSONObject jSONObject) {
        ArrayList arrayList = new ArrayList();
        if (jSONObject != null && jSONObject.length() != 0) {
            if (jSONObject.length() == 1) {
                arrayList.add(jSONObject.keys().next());
                return arrayList;
            }
            ArrayList arrayList2 = new ArrayList();
            for (int i = 0; i < jSONObject.length(); i++) {
                arrayList2.add(new b());
            }
            while (arrayList2.size() > 1) {
                b bVarM7469a = m7469a((ArrayList<b>) arrayList2, m7467a(jSONObject, (ArrayList<b>) arrayList2));
                if (bVarM7469a != null) {
                    jSONObject.remove(bVarM7469a.m7486a());
                    arrayList2.remove(bVarM7469a);
                    arrayList.add(bVarM7469a.m7486a());
                }
            }
            arrayList.add(((b) arrayList2.get(0)).m7486a());
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: a */
    private static int m7467a(JSONObject jSONObject, ArrayList<b> arrayList) {
        Iterator<String> itKeys = jSONObject.keys();
        int iOptInt = 0;
        int i = 0;
        while (itKeys.hasNext()) {
            String next = itKeys.next();
            double d = iOptInt;
            iOptInt += jSONObject.optInt(next);
            arrayList.get(i).m7487a(d, iOptInt, next);
            i++;
        }
        return iOptInt;
    }

    /* JADX INFO: renamed from: a */
    private static b m7469a(ArrayList<b> arrayList, int i) {
        double dRandom = Math.random();
        double d = i;
        Double.isNaN(d);
        double d2 = dRandom * d;
        for (b bVar : arrayList) {
            if (bVar.m7488a(d2)) {
                return bVar;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    public static void m7477a(List<DCBaseAOL> list) {
        if (list.size() > 1) {
            for (int i = 0; i < list.size() - 1; i++) {
                int i2 = 0;
                while (i2 < (list.size() - i) - 1) {
                    int i3 = i2 + 1;
                    if (list.get(i3).mo6894r() > list.get(i2).mo6894r()) {
                        DCBaseAOL dCBaseAOL = list.get(i2);
                        list.set(i2, list.get(i3));
                        list.set(i3, dCBaseAOL);
                    }
                    i2 = i3;
                }
            }
        }
    }

    @SafeVarargs
    /* JADX INFO: renamed from: a */
    public static a m7468a(int i, List<DCBaseAOL>... listArr) {
        int iMo6894r;
        int iMo6894r2;
        ArrayList arrayList = new ArrayList();
        boolean z = false;
        for (List<DCBaseAOL> list : listArr) {
            arrayList.addAll(list);
        }
        if (arrayList.isEmpty()) {
            return null;
        }
        m7477a(arrayList);
        ArrayList arrayList2 = new ArrayList();
        if (arrayList.size() > i) {
            arrayList2.addAll(arrayList.subList(0, i));
            List<DCBaseAOL> listSubList = arrayList.subList(i, arrayList.size());
            iMo6894r = ((DCBaseAOL) arrayList2.get(0)).mo6894r();
            iMo6894r2 = ((DCBaseAOL) listSubList.get(0)).mo6894r();
            for (DCBaseAOL dCBaseAOL : listSubList) {
                if (dCBaseAOL.isSlotSupportBidding()) {
                    dCBaseAOL.biddingFail(iMo6894r, iMo6894r2, 2);
                }
            }
        } else {
            arrayList2.addAll(arrayList);
            iMo6894r = ((DCBaseAOL) arrayList2.get(0)).mo6894r();
            iMo6894r2 = 0;
        }
        Iterator it = arrayList2.iterator();
        while (true) {
            if (!it.hasNext()) {
                z = true;
                break;
            }
            if (!((DCBaseAOL) it.next()).isSlotSupportBidding()) {
                break;
            }
        }
        a aVar = new a();
        aVar.f7207a = z;
        aVar.f7208b = iMo6894r;
        aVar.f7209c = iMo6894r2;
        aVar.f7210d = arrayList2;
        return aVar;
    }

    /* JADX INFO: renamed from: a */
    public static String m7470a(DCBaseAOL dCBaseAOL) {
        IAdAdapter iAdAdapterM7411b;
        if (!dCBaseAOL.mo6895v() || (iAdAdapterM7411b = C2649a.m7407b().m7411b(dCBaseAOL.getType())) == null) {
            return null;
        }
        return iAdAdapterM7411b.getAdapterSDKVersion();
    }
}
