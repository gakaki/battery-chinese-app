package com.amap.api.col.p1093sl;

import com.autonavi.base.p001ae.gmap.style.StyleItem;
import java.util.ArrayList;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: renamed from: com.amap.api.col.3sl.db */
/* JADX INFO: compiled from: StyleParserResult.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0575db {

    /* JADX INFO: renamed from: a */
    private Map<Integer, StyleItem> f641a = new ConcurrentHashMap();

    /* JADX INFO: renamed from: b */
    private Object f642b = null;

    /* JADX INFO: renamed from: c */
    private StyleItem[] f643c;

    /* JADX INFO: renamed from: a */
    public final Map<Integer, StyleItem> m1409a() {
        return this.f641a;
    }

    /* JADX INFO: renamed from: c */
    public final StyleItem[] m1411c() {
        return this.f643c;
    }

    /* JADX INFO: renamed from: d */
    public final Object m1412d() {
        return this.f642b;
    }

    /* JADX INFO: renamed from: b */
    public final StyleItem[] m1410b() {
        Map<Integer, StyleItem> map = this.f641a;
        if (map != null && map.size() != 0) {
            ArrayList arrayList = new ArrayList();
            for (StyleItem styleItem : this.f641a.values()) {
                if (styleItem.isValid()) {
                    arrayList.add(styleItem);
                }
            }
            int size = arrayList.size();
            if (size > 0) {
                StyleItem[] styleItemArr = (StyleItem[]) arrayList.toArray(new StyleItem[size]);
                this.f643c = styleItemArr;
                return styleItemArr;
            }
        }
        return null;
    }
}
