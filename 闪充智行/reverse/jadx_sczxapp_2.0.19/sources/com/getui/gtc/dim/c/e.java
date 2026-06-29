package com.getui.gtc.dim.c;

import android.net.wifi.WifiInfo;
import android.os.Build;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import io.dcloud.feature.barcode2.decoding.Intents;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Locale;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public final class e {
    private static Object a(Parcel parcel) {
        try {
            int iDataPosition = parcel.dataPosition();
            int i = parcel.readInt();
            parcel.setDataPosition(iDataPosition);
            if (i > 100) {
                return null;
            }
            Class<?> cls = Class.forName("android.net.wifi.WifiSsid");
            return ((Parcelable.Creator) cls.getDeclaredField("CREATOR").get(cls)).createFromParcel(parcel);
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a("getWifiSsid", th);
            return null;
        }
    }

    public static String a(WifiInfo wifiInfo) throws JSONException {
        boolean z;
        JSONObject jSONObject;
        int i = Build.VERSION.SDK_INT;
        if (i >= 28) {
            Parcel parcelObtain = Parcel.obtain();
            try {
                wifiInfo.writeToParcel(parcelObtain, 0);
                while (i >= 28 && i <= 33) {
                    parcelObtain.setDataPosition(0);
                    parcelObtain.readInt();
                    parcelObtain.readInt();
                    parcelObtain.readInt();
                    if (i >= 29) {
                        parcelObtain.readInt();
                        parcelObtain.readInt();
                    }
                    if (z) {
                        parcelObtain.readInt();
                    }
                    parcelObtain.readInt();
                    if (parcelObtain.readByte() == 1) {
                        parcelObtain.createByteArray();
                    }
                    Object objA = parcelObtain.readInt() == 1 ? a(parcelObtain) : null;
                    z = !z && objA == null;
                    jSONObject = new JSONObject();
                    if (objA != null) {
                        jSONObject.put("BSSID", parcelObtain.readString());
                    }
                    jSONObject.put(Intents.WifiConnect.SSID, a(objA));
                }
                throw new UnsupportedOperationException("cannot read wifiInfo,API>33");
            } finally {
                parcelObtain.recycle();
            }
        }
        jSONObject = b(wifiInfo);
        jSONObject.put("rssi", wifiInfo.getRssi());
        jSONObject.put("toString", wifiInfo.toString());
        return jSONObject.toString();
    }

    private static String a(Object obj) {
        if (obj != null) {
            String string = obj.toString();
            if (!TextUtils.isEmpty(string)) {
                return "\"" + string + "\"";
            }
            String strB = b(obj);
            if (strB != null) {
                return strB;
            }
        }
        return "<unknown ssid>";
    }

    private static String b(Object obj) {
        Class<?> cls = obj.getClass();
        try {
            if (Build.VERSION.SDK_INT < 28) {
                Method declaredMethod = cls.getDeclaredMethod("getHexString", null);
                declaredMethod.setAccessible(true);
                return (String) declaredMethod.invoke(obj, null);
            }
            Method declaredMethod2 = cls.getDeclaredMethod("getOctets", null);
            declaredMethod2.setAccessible(true);
            byte[] bArr = (byte[]) declaredMethod2.invoke(obj, null);
            String str = "0x";
            for (byte b : bArr) {
                str = str + String.format(Locale.US, "%02x", Byte.valueOf(b));
            }
            return bArr.length > 0 ? str : "<unknown ssid>";
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a("getHexString ", th);
            return "<unknown ssid>";
        }
    }

    private static JSONObject b(WifiInfo wifiInfo) {
        JSONObject jSONObject = new JSONObject();
        try {
            Field declaredField = WifiInfo.class.getDeclaredField("mBSSID");
            declaredField.setAccessible(true);
            Field declaredField2 = WifiInfo.class.getDeclaredField("mWifiSsid");
            declaredField2.setAccessible(true);
            jSONObject.put("BSSID", declaredField.get(wifiInfo));
            jSONObject.put(Intents.WifiConnect.SSID, a(declaredField2.get(wifiInfo)));
            return jSONObject;
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a("wifiInfo getBelow28", th);
            return jSONObject;
        }
    }
}
