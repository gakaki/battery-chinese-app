package io.dcloud.sdk.base.entry;

import android.content.Context;
import io.dcloud.p.j4;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class a {
    private long a;
    private String b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private AdData f834c;

    public a(String str) {
        this.b = str;
    }

    public void a(String str) {
        try {
            Date date = new SimpleDateFormat("yy-MM-dd HH:mm:ss", Locale.ENGLISH).parse(new JSONObject(str).optString("expires"));
            if (date != null) {
                this.a = date.getTime();
            }
        } catch (ParseException | JSONException unused) {
        }
    }

    public boolean b() {
        return System.currentTimeMillis() > this.a;
    }

    public void a(Context context, AdData adData) {
        if (adData != null) {
            adData.c(context);
            String strA = j4.a().a(context, this.b);
            if (strA != null) {
                try {
                    adData.a(new JSONObject(strA), null, false);
                } catch (JSONException unused) {
                }
            }
        }
    }

    public void a(AdData adData) {
        this.f834c = adData;
    }

    public String a() {
        return this.b;
    }
}
