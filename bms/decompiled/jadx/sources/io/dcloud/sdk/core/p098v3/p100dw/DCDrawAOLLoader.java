package io.dcloud.sdk.core.p098v3.p100dw;

import android.app.Activity;
import io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2514b;
import io.dcloud.p058h.p066c.p070c.p079f.p085d.p087b.C2527b;
import io.dcloud.p058h.p066c.p070c.p079f.p085d.p088c.C2528a;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.p098v3.base.DCBaseAOL;
import io.dcloud.sdk.core.util.AOLErrorUtil;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes2.dex */
public class DCDrawAOLLoader extends DCBaseAOL {

    /* JADX INFO: renamed from: b */
    protected C2527b f7173b;

    public DCDrawAOLLoader(Activity activity) {
        super(activity);
        this.f7173b = new C2527b(activity);
    }

    public void load(DCloudAOLSlot dCloudAOLSlot, final DCDrawAOLLoadListener dCDrawAOLLoadListener) {
        if (getContext() != null && dCloudAOLSlot != null) {
            this.f7173b.m6964a(dCloudAOLSlot, new InterfaceC2514b() { // from class: io.dcloud.sdk.core.v3.dw.DCDrawAOLLoader.1
                @Override // io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2514b
                public void onLoaded(List<C2528a> list) {
                    ArrayList arrayList = new ArrayList();
                    Iterator<C2528a> it = list.iterator();
                    while (it.hasNext()) {
                        arrayList.add(new DCDrawAOL(it.next()));
                    }
                    DCDrawAOLLoadListener dCDrawAOLLoadListener2 = dCDrawAOLLoadListener;
                    if (dCDrawAOLLoadListener2 != null) {
                        dCDrawAOLLoadListener2.onDrawAOLLoad(arrayList);
                    }
                }

                @Override // io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2514b
                public void onError(int i, String str, JSONArray jSONArray) {
                    DCDrawAOLLoadListener dCDrawAOLLoadListener2 = dCDrawAOLLoadListener;
                    if (dCDrawAOLLoadListener2 != null) {
                        dCDrawAOLLoadListener2.onError(i, str, jSONArray);
                    }
                }
            });
        } else if (dCDrawAOLLoadListener != null) {
            dCDrawAOLLoadListener.onError(-5014, AOLErrorUtil.getErrorMsg(-5014), null);
        }
    }
}
