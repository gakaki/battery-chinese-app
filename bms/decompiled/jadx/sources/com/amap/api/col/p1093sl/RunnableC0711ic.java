package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Handler;
import com.amap.api.maps.model.LatLng;
import com.amap.api.trace.TraceLocation;
import com.taobao.weex.common.Constants;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ic */
/* JADX INFO: compiled from: TraceHandlerAbstract.java */
/* JADX INFO: loaded from: classes.dex */
public final class RunnableC0711ic extends AbstractC0709ia<List<TraceLocation>, List<LatLng>> implements Runnable {

    /* JADX INFO: renamed from: f */
    private List<TraceLocation> f1405f;

    /* JADX INFO: renamed from: g */
    private Handler f1406g;

    /* JADX INFO: renamed from: h */
    private int f1407h;

    /* JADX INFO: renamed from: i */
    private int f1408i;

    /* JADX INFO: renamed from: j */
    private String f1409j;

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final boolean isSupportIPV6() {
        return true;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0709ia, com.amap.api.col.p1093sl.AbstractC0707hz
    /* JADX INFO: renamed from: a */
    protected final /* synthetic */ Object mo1270a(String str) throws C0706hy {
        return m2357b(str);
    }

    public RunnableC0711ic(Context context, Handler handler, List<TraceLocation> list, String str, int i, int i2) {
        super(context, list);
        this.f1405f = list;
        this.f1406g = handler;
        this.f1408i = i;
        this.f1407h = i2;
        this.f1409j = str;
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0709ia, com.amap.api.col.p1093sl.AbstractC0707hz
    /* JADX INFO: renamed from: c */
    protected final String mo1273c() {
        long time;
        JSONArray jSONArray = new JSONArray();
        long j = 0;
        for (int i = 0; i < this.f1405f.size(); i++) {
            TraceLocation traceLocation = this.f1405f.get(i);
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put(Constants.Name.f4645X, traceLocation.getLongitude());
                jSONObject.put(Constants.Name.f4646Y, traceLocation.getLatitude());
                jSONObject.put("ag", (int) traceLocation.getBearing());
                time = traceLocation.getTime();
            } catch (JSONException e) {
                e.printStackTrace();
            }
            if (i == 0) {
                if (time == 0) {
                    time = (System.currentTimeMillis() - 10000) / 1000;
                }
                jSONObject.put("tm", time / 1000);
            } else {
                if (time != 0) {
                    long j2 = time - j;
                    if (j2 < 1000) {
                        jSONObject.put("tm", 1);
                    } else {
                        jSONObject.put("tm", j2 / 1000);
                    }
                } else {
                    jSONObject.put("tm", 1);
                }
                jSONArray.put(jSONObject);
            }
            j = time;
            jSONObject.put("sp", (int) traceLocation.getSpeed());
            jSONArray.put(jSONObject);
        }
        this.f1390d = getURL() + "&" + jSONArray.toString();
        return jSONArray.toString();
    }

    /* JADX INFO: renamed from: b */
    private static List<LatLng> m2357b(String str) throws C0706hy {
        JSONObject jSONObject;
        JSONArray jSONArrayOptJSONArray;
        ArrayList arrayList = new ArrayList();
        try {
            jSONObject = new JSONObject(str);
        } catch (JSONException e) {
            e.printStackTrace();
        } catch (Throwable th) {
            th.printStackTrace();
        }
        if (jSONObject.has("data") && (jSONArrayOptJSONArray = jSONObject.optJSONObject("data").optJSONArray("points")) != null && jSONArrayOptJSONArray.length() != 0) {
            for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                arrayList.add(new LatLng(Double.parseDouble(jSONObjectOptJSONObject.optString(Constants.Name.f4646Y)), Double.parseDouble(jSONObjectOptJSONObject.optString(Constants.Name.f4645X))));
            }
            return arrayList;
        }
        return arrayList;
    }

    @Override // java.lang.Runnable
    public final void run() {
        new ArrayList();
        try {
            try {
                C0713ie.m2378a().m2382a(this.f1409j, this.f1407h, m2343d());
                C0713ie.m2378a().m2380a(this.f1409j).m2386a(this.f1406g);
            } catch (C0706hy e) {
                C0713ie.m2378a();
                C0713ie.m2379a(this.f1406g, this.f1408i, e.m2338a());
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        String str = "key=" + C0716ih.m2415f(this.f1389c);
        String strM2481a = C0719ik.m2481a();
        return "http://restsdk.amap.com/v4/grasproad/driving?" + str + "&ts=".concat(String.valueOf(strM2481a)) + "&scode=".concat(String.valueOf(C0719ik.m2483a(this.f1389c, strM2481a, str)));
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getIPV6URL() {
        return C0598dy.m1535a(getURL());
    }
}
