package io.dcloud.api.custom.type.reward;

import android.app.Activity;
import io.dcloud.api.custom.type.UniAdCustomBaseLoader;
import io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2518a;

/* JADX INFO: loaded from: classes.dex */
public abstract class UniAdCustomRewardLoader extends UniAdCustomBaseLoader {
    public void onReward() {
        InterfaceC2518a interfaceC2518a = this.f4774a;
        if (interfaceC2518a instanceof InterfaceC2518a.a) {
            ((InterfaceC2518a.a) interfaceC2518a).mo6888c();
        }
    }

    public abstract void show(Activity activity);

    @Override // io.dcloud.api.custom.type.UniAdCustomBaseLoader
    public final void show(Object obj) {
        show((Activity) obj);
    }
}
