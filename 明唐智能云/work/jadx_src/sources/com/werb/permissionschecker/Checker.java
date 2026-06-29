package com.werb.permissionschecker;

import android.content.Context;
import androidx.core.content.ContextCompat;

/* JADX INFO: loaded from: classes2.dex */
public class Checker {
    private final Context mContext;

    public Checker(Context context) {
        this.mContext = context.getApplicationContext();
    }

    public boolean lacksPermissions(String... strArr) {
        for (String str : strArr) {
            if (lacksPermission(str)) {
                return true;
            }
        }
        return false;
    }

    private boolean lacksPermission(String str) {
        return ContextCompat.checkSelfPermission(this.mContext, str) == -1;
    }
}
