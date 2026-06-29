package io.dcloud.sdk.base.entry;

import android.content.Context;
import io.dcloud.p058h.p059a.p061d.p062b.C2468h;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.sdk.base.entry.a */
/* JADX INFO: loaded from: classes2.dex */
public class C2644a {

    /* JADX INFO: renamed from: a */
    private long f7064a;

    /* JADX INFO: renamed from: b */
    private String f7065b;

    /* JADX INFO: renamed from: c */
    private AdData f7066c;

    public C2644a(String str) {
        this.f7065b = str;
    }

    /* JADX INFO: renamed from: a */
    public String m7391a() {
        return this.f7065b;
    }

    /* JADX INFO: renamed from: a */
    public void m7393a(AdData adData) {
        this.f7066c = adData;
    }

    /* JADX INFO: renamed from: a */
    public void m7394a(String str) {
        try {
            Date date = new SimpleDateFormat("yy-MM-dd HH:mm:ss", Locale.ENGLISH).parse(new JSONObject(str).optString("expires"));
            if (date != null) {
                this.f7064a = date.getTime();
            }
        } catch (ParseException | JSONException unused) {
        }
    }

    /* JADX INFO: renamed from: b */
    public boolean m7395b() {
        return System.currentTimeMillis() > this.f7064a;
    }

    /* JADX INFO: renamed from: a */
    public void m7392a(Context context, AdData adData) {
        if (adData != null) {
            adData.m7372c(context);
            String strM6519a = C2468h.m6515a().m6519a(context, this.f7065b);
            if (strM6519a != null) {
                try {
                    adData.m7367a(new JSONObject(strM6519a), null, false);
                } catch (JSONException unused) {
                }
            }
        }
    }
}
