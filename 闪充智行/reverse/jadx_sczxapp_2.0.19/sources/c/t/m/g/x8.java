package c.t.m.g;

import android.content.Context;
import java.io.File;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class x8 {
    public void a() {
    }

    public void a(Context context) {
        File externalFilesDir = context.getExternalFilesDir("data");
        if (!externalFilesDir.exists()) {
            externalFilesDir.mkdirs();
        }
        new File(externalFilesDir, "DrDebugLog");
    }
}
