package anet.channel.e;

import android.content.SharedPreferences;
import anet.channel.entity.ConnType;
import anet.channel.status.NetworkStatusHelper;
import anet.channel.strategy.IStrategyListener;
import anet.channel.strategy.l;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
final class c implements IStrategyListener {
    c() {
    }

    @Override // anet.channel.strategy.IStrategyListener
    public void onStrategyUpdated(l.d dVar) {
        if (dVar == null || dVar.b == null) {
            return;
        }
        for (int i = 0; i < dVar.b.length; i++) {
            String str = dVar.b[i].a;
            l.a[] aVarArr = dVar.b[i].h;
            if (aVarArr != null && aVarArr.length > 0) {
                for (l.a aVar : aVarArr) {
                    String str2 = aVar.b;
                    if (ConnType.HTTP3.equals(str2) || ConnType.HTTP3_PLAIN.equals(str2)) {
                        if (!str.equals(a.b)) {
                            String unused = a.b = str;
                            SharedPreferences.Editor editorEdit = a.f.edit();
                            editorEdit.putString("http3_detector_host", a.b);
                            editorEdit.apply();
                        }
                        a.a(NetworkStatusHelper.getStatus());
                        return;
                    }
                }
            }
        }
    }
}
