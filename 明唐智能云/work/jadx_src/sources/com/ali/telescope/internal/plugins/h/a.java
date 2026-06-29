package com.ali.telescope.internal.plugins.h;

import android.os.Looper;
import android.os.MessageQueue;
import com.ali.telescope.base.plugin.PluginIDContant;
import com.ali.telescope.util.TelescopeLog;

/* JADX INFO: compiled from: ColdBootCheck.java */
/* JADX INFO: loaded from: classes.dex */
public class a implements MessageQueue.IdleHandler {
    @Override // android.os.MessageQueue.IdleHandler
    public boolean queueIdle() {
        b.G = false;
        TelescopeLog.d(PluginIDContant.KEY_STARTPREF, "非完全冷启动！");
        return false;
    }

    public void s() {
        if (Looper.myLooper() != null) {
            Looper.myQueue().addIdleHandler(this);
        }
    }

    public void t() {
        if (Looper.myLooper() != null) {
            Looper.myQueue().removeIdleHandler(this);
        }
    }
}
