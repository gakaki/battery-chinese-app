package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.help.InputtipsQuery;
import com.amap.api.services.help.Tip;
import java.util.ArrayList;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.fx */
/* JADX INFO: compiled from: InputtipsHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0651fx extends AbstractC0636fi<InputtipsQuery, ArrayList<Tip>> {
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: a */
    protected final /* synthetic */ Object mo1841a(String str) throws AMapException {
        return m1924c(str);
    }

    public C0651fx(Context context, InputtipsQuery inputtipsQuery) {
        super(context, inputtipsQuery);
    }

    /* JADX INFO: renamed from: c */
    private static ArrayList<Tip> m1924c(String str) throws AMapException {
        try {
            return C0652fy.m1997j(new JSONObject(str));
        } catch (JSONException e) {
            C0644fq.m1911a(e, "InputtipsHandler", "paseJSON");
            return null;
        }
    }

    @Override // com.amap.api.col.p1093sl.AbstractC0792lc
    public final String getURL() {
        return C0643fp.m1896a() + "/assistant/inputtips?";
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        StringBuffer stringBuffer = new StringBuffer("output=json");
        String strB = m1874b(((InputtipsQuery) this.f1027b).getKeyword());
        if (!TextUtils.isEmpty(strB)) {
            stringBuffer.append("&keywords=").append(strB);
        }
        String city = ((InputtipsQuery) this.f1027b).getCity();
        if (!C0652fy.m1995i(city)) {
            stringBuffer.append("&city=").append(m1874b(city));
        }
        String type = ((InputtipsQuery) this.f1027b).getType();
        if (!C0652fy.m1995i(type)) {
            stringBuffer.append("&type=").append(m1874b(type));
        }
        if (((InputtipsQuery) this.f1027b).getCityLimit()) {
            stringBuffer.append("&citylimit=true");
        } else {
            stringBuffer.append("&citylimit=false");
        }
        LatLonPoint location = ((InputtipsQuery) this.f1027b).getLocation();
        if (location != null) {
            stringBuffer.append("&location=").append(location.getLongitude()).append(",").append(location.getLatitude());
        }
        stringBuffer.append("&key=").append(C0716ih.m2415f(this.f1030e));
        return stringBuffer.toString();
    }
}
