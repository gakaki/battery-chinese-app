package io.dcloud.sdk.core.p098v3.p101fd;

import android.app.Activity;
import io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2514b;
import io.dcloud.p058h.p066c.p070c.p079f.p085d.p088c.C2528a;
import io.dcloud.p058h.p066c.p070c.p079f.p085d.p088c.C2529b;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.p098v3.base.DCBaseAOL;
import io.dcloud.sdk.core.util.AOLErrorUtil;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes2.dex */
public class DCFeedAOLLoader extends DCBaseAOL {

    /* JADX INFO: renamed from: b */
    protected C2529b f7178b;

    public DCFeedAOLLoader(Activity activity) {
        super(activity);
        this.f7178b = new C2529b(activity, 4);
    }

    public void load(DCloudAOLSlot dCloudAOLSlot, final DCFeedAOLLoadListener dCFeedAOLLoadListener) {
        if (getContext() != null && dCloudAOLSlot != null) {
            this.f7178b.m6964a(dCloudAOLSlot, new InterfaceC2514b() { // from class: io.dcloud.sdk.core.v3.fd.DCFeedAOLLoader.1
                @Override // io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2514b
                public void onLoaded(List<C2528a> list) {
                    ArrayList arrayList = new ArrayList();
                    Iterator<C2528a> it = list.iterator();
                    while (it.hasNext()) {
                        arrayList.add(new DCFeedAOL(it.next()));
                    }
                    DCFeedAOLLoadListener dCFeedAOLLoadListener2 = dCFeedAOLLoadListener;
                    if (dCFeedAOLLoadListener2 != null) {
                        dCFeedAOLLoadListener2.onFeedAOLLoad(arrayList);
                    }
                }

                @Override // io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2514b
                public void onError(int i, String str, JSONArray jSONArray) {
                    DCFeedAOLLoadListener dCFeedAOLLoadListener2 = dCFeedAOLLoadListener;
                    if (dCFeedAOLLoadListener2 != null) {
                        dCFeedAOLLoadListener2.onError(i, str, jSONArray);
                    }
                }
            });
        } else if (dCFeedAOLLoadListener != null) {
            dCFeedAOLLoadListener.onError(-5014, AOLErrorUtil.getErrorMsg(-5014), null);
        }
    }
}
