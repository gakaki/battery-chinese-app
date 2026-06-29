package com.ali.telescope.internal.plugins;

import com.ali.telescope.util.TelescopeLog;

/* JADX INFO: loaded from: classes.dex */
public class MethodCheck {
    public static native void check();

    static {
        b.d();
        check();
        TelescopeLog.d("check called", new Object[0]);
    }
}
