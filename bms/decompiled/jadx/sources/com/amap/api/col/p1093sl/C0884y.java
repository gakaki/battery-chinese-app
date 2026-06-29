package com.amap.api.col.p1093sl;

import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.y */
/* JADX INFO: compiled from: FeatureManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0884y {

    /* JADX INFO: renamed from: a */
    private Map<String, Boolean> f2759a;

    /* JADX INFO: renamed from: b */
    private AtomicBoolean f2760b;

    /* JADX INFO: renamed from: com.amap.api.col.3sl.y$a */
    /* JADX INFO: compiled from: FeatureManager.java */
    private static class a {

        /* JADX INFO: renamed from: a */
        private static C0884y f2761a = new C0884y(0);
    }

    /* synthetic */ C0884y(byte b) {
        this();
    }

    private C0884y() {
        this.f2759a = new ConcurrentHashMap();
        this.f2760b = new AtomicBoolean(false);
        m3696c();
    }

    /* JADX INFO: renamed from: a */
    public static C0884y m3695a() {
        return a.f2761a;
    }

    /* JADX INFO: renamed from: c */
    private void m3696c() {
        this.f2759a.put("feature_mvt", Boolean.TRUE);
        this.f2759a.put("feature_gltf", Boolean.FALSE);
        this.f2759a.put("feature_terrain", Boolean.FALSE);
    }

    /* JADX INFO: renamed from: a */
    public final void m3697a(JSONObject jSONObject) {
        if (jSONObject == null) {
            return;
        }
        String strOptString = jSONObject.optString("mvt_able");
        C0717ii.m2441a(strOptString, true);
        this.f2759a.put("feature_mvt", Boolean.valueOf(C0717ii.m2441a(strOptString, true)));
        this.f2759a.put("feature_gltf", Boolean.valueOf(C0717ii.m2441a(jSONObject.optString("gltf_able"), false)));
        this.f2759a.put("feature_terrain", Boolean.valueOf(C0717ii.m2441a(jSONObject.optString("terrain_able"), false)));
        this.f2760b.set(true);
    }

    /* JADX INFO: renamed from: a */
    public final boolean m3698a(String str) {
        if (this.f2759a.containsKey(str)) {
            return this.f2759a.get(str).booleanValue();
        }
        return false;
    }

    /* JADX INFO: renamed from: b */
    public final boolean m3699b() {
        return this.f2760b.get();
    }
}
