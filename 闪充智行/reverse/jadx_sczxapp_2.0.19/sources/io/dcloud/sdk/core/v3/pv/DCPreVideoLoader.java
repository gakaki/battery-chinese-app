package io.dcloud.sdk.core.v3.pv;

import android.app.Activity;
import io.dcloud.p.j1;
import io.dcloud.sdk.core.v3.fd.DCFeedAOLLoader;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class DCPreVideoLoader extends DCFeedAOLLoader {
    public DCPreVideoLoader(Activity activity) {
        super(activity);
    }

    @Override // io.dcloud.sdk.core.v3.fd.DCFeedAOLLoader
    public void initLoader() {
        if (this.b == null) {
            this.b = new j1(getContext(), 5);
        }
    }
}
