package io.dcloud.p058h.p066c.p070c.p079f.p085d.p087b;

import android.app.Activity;
import io.dcloud.p058h.p066c.p070c.p079f.p085d.p088c.C2528a;
import io.dcloud.p058h.p066c.p070c.p079f.p085d.p088c.C2529b;
import io.dcloud.sdk.core.module.DCBaseAOL;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: renamed from: io.dcloud.h.c.c.f.d.b.b */
/* JADX INFO: loaded from: classes2.dex */
public class C2527b extends C2529b {
    public C2527b(Activity activity) {
        super(activity, 10);
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p085d.p088c.C2529b
    /* JADX INFO: renamed from: d */
    protected List<C2528a> mo6950d(List<DCBaseAOL> list) {
        ArrayList arrayList = new ArrayList();
        if (list != null && list.size() > 0) {
            Iterator<DCBaseAOL> it = list.iterator();
            while (it.hasNext()) {
                arrayList.add(new C2526a(it.next(), mo6852a()));
            }
        }
        return arrayList;
    }
}
