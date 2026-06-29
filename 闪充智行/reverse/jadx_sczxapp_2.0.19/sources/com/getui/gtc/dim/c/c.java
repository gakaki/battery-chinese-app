package com.getui.gtc.dim.c;

import android.location.Location;
import android.os.Build;
import android.os.Parcel;
import android.text.TextUtils;
import com.taobao.weex.common.Constants;
import java.lang.reflect.Field;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public final class c {
    private static int a(String str) {
        Parcel parcelObtain = Parcel.obtain();
        try {
            TextUtils.writeToParcel(str, parcelObtain, 0);
            return parcelObtain.dataPosition() - 4;
        } finally {
            parcelObtain.recycle();
        }
    }

    public static String a(Location location) throws JSONException {
        double d;
        double d2;
        double d3;
        JSONObject jSONObjectB;
        int i = Build.VERSION.SDK_INT;
        if (i < 28) {
            jSONObjectB = b(location);
        } else {
            Parcel parcelObtain = Parcel.obtain();
            try {
                location.writeToParcel(parcelObtain, 0);
                parcelObtain.setDataPosition(0);
                if (i == 28) {
                    parcelObtain.readString();
                    parcelObtain.readLong();
                    parcelObtain.readLong();
                    parcelObtain.readByte();
                    d = parcelObtain.readDouble();
                } else {
                    if (i != 29 && i != 30) {
                        if (i < 31 || i > 33) {
                            throw new UnsupportedOperationException("cannot read location,API>33");
                        }
                        if (i != 33) {
                            parcelObtain.readString();
                        } else {
                            parcelObtain.setDataPosition(a(location.getProvider()));
                        }
                        parcelObtain.readInt();
                        parcelObtain.readLong();
                        parcelObtain.readLong();
                        if (location.hasElapsedRealtimeUncertaintyNanos()) {
                            parcelObtain.readDouble();
                        }
                        d = parcelObtain.readDouble();
                        d2 = parcelObtain.readDouble();
                        if (location.hasAltitude()) {
                            d3 = parcelObtain.readDouble();
                            JSONObject jSONObject = new JSONObject();
                            jSONObject.put("latitude", d);
                            jSONObject.put("longitude", d2);
                            jSONObject.put("altitude", d3);
                            parcelObtain.recycle();
                            jSONObjectB = jSONObject;
                        } else {
                            d3 = 0.0d;
                            JSONObject jSONObject2 = new JSONObject();
                            jSONObject2.put("latitude", d);
                            jSONObject2.put("longitude", d2);
                            jSONObject2.put("altitude", d3);
                            parcelObtain.recycle();
                            jSONObjectB = jSONObject2;
                        }
                    }
                    parcelObtain.readString();
                    parcelObtain.readLong();
                    parcelObtain.readLong();
                    parcelObtain.readDouble();
                    parcelObtain.readInt();
                    d = parcelObtain.readDouble();
                }
                d2 = parcelObtain.readDouble();
                d3 = parcelObtain.readDouble();
                JSONObject jSONObject22 = new JSONObject();
                jSONObject22.put("latitude", d);
                jSONObject22.put("longitude", d2);
                jSONObject22.put("altitude", d3);
                parcelObtain.recycle();
                jSONObjectB = jSONObject22;
            } catch (Throwable th) {
                parcelObtain.recycle();
                throw th;
            }
        }
        jSONObjectB.put("hasAccuracy", location.hasAccuracy());
        jSONObjectB.put(Constants.Value.TIME, location.getTime());
        jSONObjectB.put("provider", location.getProvider());
        jSONObjectB.put("elapsedRealtimeNanos", location.getElapsedRealtimeNanos());
        jSONObjectB.put("accuracy", String.valueOf(location.getAccuracy()));
        return jSONObjectB.toString();
    }

    private static JSONObject b(Location location) {
        JSONObject jSONObject = new JSONObject();
        try {
            Field declaredField = Location.class.getDeclaredField("mLatitude");
            declaredField.setAccessible(true);
            Field declaredField2 = Location.class.getDeclaredField("mLongitude");
            declaredField2.setAccessible(true);
            Field declaredField3 = Location.class.getDeclaredField("mAltitude");
            declaredField3.setAccessible(true);
            jSONObject.put("latitude", declaredField.getDouble(location));
            jSONObject.put("longitude", declaredField2.getDouble(location));
            jSONObject.put("altitude", declaredField3.getDouble(location));
            return jSONObject;
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a("location getBelow28", th);
            return jSONObject;
        }
    }
}
