package io.dcloud.p;

import android.app.Activity;
import io.dcloud.sdk.core.module.DCBaseAOL;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class b1 extends j1 {
    public b1(Activity activity) {
        super(activity, 10);
    }

    @Override // io.dcloud.p.j1
    protected List d(List list) {
        ArrayList arrayList = new ArrayList();
        if (list != null && list.size() > 0) {
            Iterator it = list.iterator();
            while (it.hasNext()) {
                arrayList.add(new a1((DCBaseAOL) it.next(), a()));
            }
        }
        return arrayList;
    }
}
