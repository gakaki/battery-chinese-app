package com.ali.telescope.internal.plugins.threadio;

import android.app.Application;
import android.os.Looper;
import android.util.Log;
import com.ali.telescope.base.event.Event;
import com.ali.telescope.base.plugin.ITelescopeContext;
import com.ali.telescope.base.plugin.Plugin;
import com.ali.telescope.base.plugin.PluginIDContant;
import com.ali.telescope.util.TelescopeLog;
import com.ali.telescope.util.m;
import com.umeng.umcrash.BuildConfig;
import libcore.io.BlockGuardOsWrapper;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class IOMonitorPlugin extends Plugin implements BlockGuardOsWrapper.IOEventListener {
    private static final String TAG = "IOMonitor";
    private static boolean isDebug;
    private static boolean isDestroy;
    private static ITelescopeContext mTelescopeContext;
    private static Thread sMainThread = Looper.getMainLooper().getThread();
    private int threshold = 20;

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onCreate(Application application, ITelescopeContext iTelescopeContext, JSONObject jSONObject) {
        super.onCreate(application, iTelescopeContext, jSONObject);
        mTelescopeContext = iTelescopeContext;
        if (jSONObject != null) {
            this.threshold = jSONObject.optInt("threshold", 20);
            isDebug = jSONObject.optBoolean(BuildConfig.BUILD_TYPE, false);
        }
        BlockGuardOsWrapper.instance().setIOEventListener(this);
        if (SqliteConnectionMethodHook.isSupport()) {
            try {
                SqliteConnectionMethodHook.a(this.threshold, IOMonitorPlugin.class, IOMonitorPlugin.class.getDeclaredMethod("onSqlTime", Long.TYPE));
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onResume(int i, int i2) {
        super.onResume(i, i2);
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onPause(int i, int i2) {
        super.onPause(i, i2);
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onDestroy() {
        super.onDestroy();
        isDestroy = true;
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onEvent(int i, Event event) {
        super.onEvent(i, event);
    }

    public static void onSqlTime(final long j) {
        if (Thread.currentThread() != sMainThread || isDestroy) {
            return;
        }
        final Throwable th = new Throwable();
        final a aVar = new a(m.getTime(), (int) j, 3, th);
        com.ali.telescope.internal.b.a.a().post(new Runnable() { // from class: com.ali.telescope.internal.plugins.threadio.IOMonitorPlugin.1
            @Override // java.lang.Runnable
            public void run() {
                IOMonitorPlugin.mTelescopeContext.getBeanReport().send(aVar);
                if (IOMonitorPlugin.isDebug) {
                    TelescopeLog.d(IOMonitorPlugin.TAG, "Sql time : " + j + " stack : " + Log.getStackTraceString(th));
                }
            }
        });
    }

    @Override // libcore.io.BlockGuardOsWrapper.IOEventListener
    public void onReadFromDisk(final int i) {
        if (i <= this.threshold || isDestroy || Thread.currentThread() != sMainThread) {
            return;
        }
        final Throwable th = new Throwable();
        final a aVar = new a(m.getTime(), i, 1, th);
        com.ali.telescope.internal.b.a.a().post(new Runnable() { // from class: com.ali.telescope.internal.plugins.threadio.IOMonitorPlugin.2
            @Override // java.lang.Runnable
            public void run() {
                IOMonitorPlugin.mTelescopeContext.getBeanReport().send(aVar);
                if (IOMonitorPlugin.isDebug) {
                    com.ali.telescope.internal.a.a.a().a(PluginIDContant.KEY_MAINTHREADIOPLUGIN, "Read", aVar);
                    TelescopeLog.d(IOMonitorPlugin.TAG, "read time : " + i + " stack : " + Log.getStackTraceString(th));
                }
            }
        });
    }

    @Override // libcore.io.BlockGuardOsWrapper.IOEventListener
    public void onWriteToDisk(final int i) {
        if (i <= this.threshold || isDestroy || Thread.currentThread() != sMainThread) {
            return;
        }
        final Throwable th = new Throwable();
        final a aVar = new a(m.getTime(), i, 2, th);
        com.ali.telescope.internal.b.a.a().post(new Runnable() { // from class: com.ali.telescope.internal.plugins.threadio.IOMonitorPlugin.3
            @Override // java.lang.Runnable
            public void run() {
                IOMonitorPlugin.mTelescopeContext.getBeanReport().send(aVar);
                if (IOMonitorPlugin.isDebug) {
                    com.ali.telescope.internal.a.a.a().a(PluginIDContant.KEY_MAINTHREADIOPLUGIN, "Write", aVar);
                    TelescopeLog.d(IOMonitorPlugin.TAG, "write time : " + i + " stack : " + Log.getStackTraceString(th));
                }
            }
        });
    }
}
