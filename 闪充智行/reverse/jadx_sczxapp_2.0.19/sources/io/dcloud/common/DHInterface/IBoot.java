package io.dcloud.common.DHInterface;

import android.content.Context;
import android.os.Bundle;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public interface IBoot extends ISysEventListener {
    void onPause();

    void onRestart(Context context);

    void onResume();

    void onStart(Context context, Bundle bundle, String[] strArr);

    void onStop();
}
