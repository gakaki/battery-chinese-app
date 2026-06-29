package io.dcloud.p058h.p059a.p061d.p062b;

import android.content.Context;
import android.location.Location;
import android.location.LocationManager;
import android.telephony.TelephonyManager;
import android.telephony.cdma.CdmaCellLocation;
import android.telephony.gsm.GsmCellLocation;
import android.text.TextUtils;
import androidx.core.content.ContextCompat;
import com.amap.api.services.geocoder.GeocodeSearch;
import com.hjq.permissions.Permission;
import io.dcloud.p058h.p066c.p070c.p072b.C2491a;
import io.dcloud.sdk.poly.base.utils.PrivacyManager;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.h.a.d.b.f */
/* JADX INFO: loaded from: classes.dex */
public class C2466f {

    /* JADX INFO: renamed from: a */
    private static JSONObject f6309a = new JSONObject();

    /* JADX INFO: renamed from: b */
    private static boolean f6310b = false;

    /* JADX INFO: renamed from: c */
    private static Map<String, Integer> f6311c = new HashMap();

    /* JADX INFO: renamed from: d */
    private static boolean f6312d = false;

    /* JADX INFO: renamed from: a */
    public static JSONObject m6508a(Context context) {
        if (context == null) {
            return f6309a;
        }
        if ((ContextCompat.checkSelfPermission(context, Permission.ACCESS_FINE_LOCATION) == 0 || ContextCompat.checkSelfPermission(context, Permission.ACCESS_COARSE_LOCATION) == 0) && PrivacyManager.getInstance().m7465d() && C2491a.m6744a().m6755a(context) && !f6310b) {
            JSONObject jSONObject = new JSONObject();
            LocationManager locationManager = (LocationManager) context.getSystemService("location");
            if (locationManager != null) {
                try {
                    Method declaredMethod = locationManager.getClass().getDeclaredMethod("getLastKnownLocation", String.class);
                    declaredMethod.setAccessible(true);
                    Location location = (Location) declaredMethod.invoke(locationManager, GeocodeSearch.GPS);
                    if (location == null && (location = (Location) declaredMethod.invoke(locationManager, "network")) == null) {
                        location = (Location) declaredMethod.invoke(locationManager, "passive");
                    }
                    if (location != null) {
                        Class<?> cls = Class.forName("android.location.Location");
                        Method method = cls.getMethod("getLongitude", new Class[0]);
                        Method method2 = cls.getMethod("getLatitude", new Class[0]);
                        Method method3 = cls.getMethod("getAccuracy", new Class[0]);
                        Method method4 = cls.getMethod("getTime", new Class[0]);
                        method.setAccessible(true);
                        jSONObject.put("lon", String.valueOf(method.invoke(location, new Object[0])));
                        method2.setAccessible(true);
                        jSONObject.put("lat", String.valueOf(method2.invoke(location, new Object[0])));
                        method3.setAccessible(true);
                        jSONObject.put("accuracy", String.valueOf(method3.invoke(location, new Object[0])));
                        method4.setAccessible(true);
                        jSONObject.put("ts", String.valueOf(method4.invoke(location, new Object[0])));
                    }
                } catch (Exception unused) {
                }
            }
            f6309a = jSONObject;
            f6310b = true;
            return jSONObject;
        }
        return f6309a;
    }

    /* JADX INFO: renamed from: a */
    public static Map<String, Integer> m6507a(Context context, String str) {
        int i;
        int baseStationId;
        int networkId;
        if (context != null && ContextCompat.checkSelfPermission(context, Permission.ACCESS_FINE_LOCATION) == 0 && PrivacyManager.getInstance().m7465d() && C2491a.m6744a().m6755a(context) && !f6312d) {
            if (TextUtils.isEmpty(str) || str.equals("10")) {
                i = 0;
                baseStationId = 0;
                networkId = 0;
            } else {
                TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService("phone");
                if (!"03".equals(str) && !"05".equals(str)) {
                    if ("01".equals(str) || "06".equals(str)) {
                        i = 3;
                    } else {
                        i = ("00".equals(str) || "02".equals(str) || "07".equals(str)) ? 1 : 4;
                    }
                    GsmCellLocation gsmCellLocation = (GsmCellLocation) telephonyManager.getCellLocation();
                    networkId = gsmCellLocation.getLac();
                    baseStationId = gsmCellLocation.getCid();
                } else {
                    CdmaCellLocation cdmaCellLocation = (CdmaCellLocation) telephonyManager.getCellLocation();
                    networkId = cdmaCellLocation.getNetworkId();
                    baseStationId = cdmaCellLocation.getBaseStationId() / 16;
                    i = 2;
                }
            }
            HashMap map = new HashMap();
            map.put("carrier", Integer.valueOf(i));
            map.put("cid", Integer.valueOf(baseStationId));
            map.put("lac", Integer.valueOf(networkId));
            f6311c = map;
            f6312d = true;
            return map;
        }
        return f6311c;
    }
}
