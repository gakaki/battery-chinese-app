package io.dcloud.p058h.p066c.p070c.p079f.p085d.p088c;

import android.app.Activity;
import io.dcloud.p058h.p066c.p070c.p078e.AbstractC2510a;
import io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2514b;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.module.DCBaseAOL;
import io.dcloud.sdk.core.util.MainHandlerUtil;
import io.dcloud.sdk.poly.base.utils.C2667d;
import io.dcloud.sdk.poly.base.utils.C2668e;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.json.JSONArray;

/* JADX INFO: renamed from: io.dcloud.h.c.c.f.d.c.b */
/* JADX INFO: loaded from: classes2.dex */
public class C2529b extends AbstractC2510a {

    /* JADX INFO: renamed from: r */
    protected InterfaceC2514b f6625r;

    public C2529b(Activity activity, int i) {
        super(activity);
        this.f6570d = i;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p078e.AbstractC2510a
    /* JADX INFO: renamed from: a */
    protected void mo6854a(final int i, final String str, final JSONArray jSONArray) {
        C2668e.m7495b("uniAd-loadError", "code:" + i + ";message:" + str + ";detail:" + String.valueOf(jSONArray));
        MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.c.f.d.c.b$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m6962c(i, str, jSONArray);
            }
        });
    }

    /* JADX INFO: renamed from: d */
    protected List<C2528a> mo6950d(List<DCBaseAOL> list) {
        ArrayList arrayList = new ArrayList();
        if (list != null && list.size() > 0) {
            Iterator<DCBaseAOL> it = list.iterator();
            while (it.hasNext()) {
                arrayList.add(new C2528a(it.next(), mo6852a()));
            }
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: c */
    public /* synthetic */ void m6962c(int i, String str, JSONArray jSONArray) {
        InterfaceC2514b interfaceC2514b = this.f6625r;
        if (interfaceC2514b != null) {
            interfaceC2514b.onError(i, str, jSONArray);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: e */
    public /* synthetic */ void m6963e(List list) {
        InterfaceC2514b interfaceC2514b = this.f6625r;
        if (interfaceC2514b != null) {
            interfaceC2514b.onLoaded(list);
        }
    }

    /* JADX INFO: renamed from: a */
    public void m6964a(DCloudAOLSlot dCloudAOLSlot, InterfaceC2514b interfaceC2514b) {
        m6872a(dCloudAOLSlot);
        this.f6625r = interfaceC2514b;
        C2667d.m7491a().post(this);
    }

    @Override // io.dcloud.p058h.p066c.p070c.p078e.AbstractC2510a
    /* JADX INFO: renamed from: c */
    protected void mo6859c(List<DCBaseAOL> list) {
        final List<C2528a> listMo6950d = mo6950d(list);
        MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.c.f.d.c.b$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m6963e(listMo6950d);
            }
        });
    }
}
