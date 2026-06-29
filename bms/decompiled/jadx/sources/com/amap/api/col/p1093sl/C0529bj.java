package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.maps.offlinemap.OfflineMapCity;
import com.amap.api.maps.offlinemap.OfflineMapProvince;
import com.taobao.weex.p023el.parse.Operators;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStreamWriter;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.bj */
/* JADX INFO: compiled from: UpdateItem.java */
/* JADX INFO: loaded from: classes.dex */
@InterfaceC0770kh(m2973a = "update_item", m2974b = true)
public class C0529bj extends C0532bm {

    /* JADX INFO: renamed from: n */
    private String f425n = "";

    /* JADX INFO: renamed from: o */
    private Context f426o;

    /* JADX INFO: renamed from: a */
    public final String m1121a() {
        return this.f425n;
    }

    /* JADX INFO: renamed from: a */
    public final void m1122a(String str) {
        this.f425n = str;
    }

    public C0529bj() {
    }

    public C0529bj(OfflineMapCity offlineMapCity, Context context) {
        this.f426o = context;
        this.f434a = offlineMapCity.getCity();
        this.f436c = offlineMapCity.getAdcode();
        this.f435b = offlineMapCity.getUrl();
        this.f440g = offlineMapCity.getSize();
        this.f438e = offlineMapCity.getVersion();
        this.f444k = offlineMapCity.getCode();
        this.f442i = 0;
        this.f445l = offlineMapCity.getState();
        this.f443j = offlineMapCity.getcompleteCode();
        this.f446m = offlineMapCity.getPinyin();
        m1120i();
    }

    public C0529bj(OfflineMapProvince offlineMapProvince, Context context) {
        this.f426o = context;
        this.f434a = offlineMapProvince.getProvinceName();
        this.f436c = offlineMapProvince.getProvinceCode();
        this.f435b = offlineMapProvince.getUrl();
        this.f440g = offlineMapProvince.getSize();
        this.f438e = offlineMapProvince.getVersion();
        this.f442i = 1;
        this.f445l = offlineMapProvince.getState();
        this.f443j = offlineMapProvince.getcompleteCode();
        this.f446m = offlineMapProvince.getPinyin();
        m1120i();
    }

    /* JADX INFO: renamed from: i */
    private void m1120i() {
        this.f437d = C0598dy.m1568c(this.f426o) + this.f446m + ".zip.tmp";
    }

    /* JADX INFO: renamed from: b */
    public final void m1124b(String str) {
        JSONObject jSONObject;
        if (str != null) {
            try {
                if ("".equals(str) || (jSONObject = new JSONObject(str).getJSONObject("file")) == null) {
                    return;
                }
                this.f434a = jSONObject.optString("title");
                this.f436c = jSONObject.optString("code");
                this.f435b = jSONObject.optString("url");
                this.f437d = jSONObject.optString("fileName");
                this.f439f = jSONObject.optLong("lLocalLength");
                this.f440g = jSONObject.optLong("lRemoteLength");
                this.f445l = jSONObject.optInt("mState");
                this.f438e = jSONObject.optString("version");
                this.f441h = jSONObject.optString("localPath");
                this.f425n = jSONObject.optString("vMapFileNames");
                this.f442i = jSONObject.optInt("isSheng");
                this.f443j = jSONObject.optInt("mCompleteCode");
                this.f444k = jSONObject.optString("mCityCode");
                this.f446m = m1119a(jSONObject, "pinyin");
                if ("".equals(this.f446m)) {
                    String strSubstring = this.f435b.substring(this.f435b.lastIndexOf("/") + 1);
                    this.f446m = strSubstring.substring(0, strSubstring.lastIndexOf(Operators.DOT_STR));
                }
            } catch (Throwable th) {
                C0759jx.m2895c(th, "UpdateItem", "readFileToJSONObject");
                th.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m1123b() {
        OutputStreamWriter outputStreamWriter;
        JSONObject jSONObject = new JSONObject();
        try {
            JSONObject jSONObject2 = new JSONObject();
            jSONObject2.put("title", this.f434a);
            jSONObject2.put("code", this.f436c);
            jSONObject2.put("url", this.f435b);
            jSONObject2.put("fileName", this.f437d);
            jSONObject2.put("lLocalLength", this.f439f);
            jSONObject2.put("lRemoteLength", this.f440g);
            jSONObject2.put("mState", this.f445l);
            jSONObject2.put("version", this.f438e);
            jSONObject2.put("localPath", this.f441h);
            String str = this.f425n;
            if (str != null) {
                jSONObject2.put("vMapFileNames", str);
            }
            jSONObject2.put("isSheng", this.f442i);
            jSONObject2.put("mCompleteCode", this.f443j);
            jSONObject2.put("mCityCode", this.f444k);
            jSONObject2.put("pinyin", this.f446m);
            jSONObject.put("file", jSONObject2);
            File file = new File(this.f437d + ".dt");
            file.delete();
            OutputStreamWriter outputStreamWriter2 = null;
            try {
                try {
                    outputStreamWriter = new OutputStreamWriter(new FileOutputStream(file, true), "utf-8");
                } catch (Throwable th) {
                    th = th;
                }
            } catch (IOException e) {
                e = e;
            }
            try {
                outputStreamWriter.write(jSONObject.toString());
                try {
                    outputStreamWriter.close();
                } catch (IOException e2) {
                    e2.printStackTrace();
                }
            } catch (IOException e3) {
                e = e3;
                outputStreamWriter2 = outputStreamWriter;
                C0759jx.m2895c(e, "UpdateItem", "saveJSONObjectToFile");
                e.printStackTrace();
                if (outputStreamWriter2 != null) {
                    try {
                        outputStreamWriter2.close();
                    } catch (IOException e4) {
                        e4.printStackTrace();
                    }
                }
            } catch (Throwable th2) {
                th = th2;
                outputStreamWriter2 = outputStreamWriter;
                if (outputStreamWriter2 != null) {
                    try {
                        outputStreamWriter2.close();
                    } catch (IOException e5) {
                        e5.printStackTrace();
                    }
                }
                throw th;
            }
        } catch (Throwable th3) {
            C0759jx.m2895c(th3, "UpdateItem", "saveJSONObjectToFile parseJson");
            th3.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    private static String m1119a(JSONObject jSONObject, String str) throws JSONException {
        return (jSONObject == null || !jSONObject.has(str) || "[]".equals(jSONObject.getString(str))) ? "" : jSONObject.optString(str).trim();
    }
}
