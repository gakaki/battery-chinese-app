package io.dcloud.common.util;

import android.content.Context;
import com.sample.breakpad.BreakpadInit;
import java.io.File;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class NativeCrashManager {
    public static void initNativeCrash(Context context) {
        try {
            File file = new File(context.getExternalCacheDir(), "dcCrashDump");
            if (!file.exists()) {
                file.mkdirs();
            }
            BreakpadInit.initBreakpad(file.getAbsolutePath());
        } catch (Exception unused) {
        }
    }
}
