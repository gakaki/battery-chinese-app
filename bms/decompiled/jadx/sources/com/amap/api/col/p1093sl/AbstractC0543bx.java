package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.col.p1093sl.C0717ii;
import com.amap.api.maps.AMapException;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.bx */
/* JADX INFO: compiled from: AbstractProtocalHandler.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0543bx<T, V> {

    /* JADX INFO: renamed from: a */
    protected T f480a;

    /* JADX INFO: renamed from: b */
    protected int f481b = 3;

    /* JADX INFO: renamed from: c */
    protected Context f482c;

    /* JADX INFO: renamed from: a */
    private void m1210a(Context context, T t) {
        this.f482c = context;
        this.f480a = t;
    }

    /* JADX INFO: renamed from: a */
    protected abstract V mo1065a(JSONObject jSONObject) throws AMapException;

    /* JADX INFO: renamed from: a */
    protected abstract String mo1066a();

    /* JADX INFO: renamed from: a */
    protected abstract JSONObject mo1067a(C0717ii.b bVar);

    /* JADX INFO: renamed from: b */
    protected abstract Map<String, String> mo1068b();

    public AbstractC0543bx(Context context, T t) {
        m1210a(context, t);
    }

    /* JADX INFO: renamed from: c */
    public final V m1212c() throws AMapException {
        if (this.f480a != null) {
            return m1211d();
        }
        return null;
    }

    /* JADX INFO: renamed from: d */
    private V m1211d() throws AMapException {
        int i;
        String str;
        AMapException aMapException;
        int i2 = 0;
        V vMo1065a = null;
        C0717ii.b bVarM2420a = null;
        while (i2 < this.f481b) {
            try {
                bVarM2420a = C0717ii.m2420a(this.f482c, C0598dy.m1529a(), mo1066a(), mo1068b());
                vMo1065a = mo1065a(mo1067a(bVarM2420a));
                i2 = this.f481b;
            } finally {
                if (i2 < i) {
                    continue;
                }
            }
        }
        return vMo1065a;
    }
}
