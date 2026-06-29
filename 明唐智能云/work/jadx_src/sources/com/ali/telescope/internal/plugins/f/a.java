package com.ali.telescope.internal.plugins.f;

import android.app.Application;
import android.content.Context;
import android.os.Build;
import android.os.StrictMode;
import android.util.Log;
import com.ali.telescope.base.event.Event;
import com.ali.telescope.base.plugin.ITelescopeContext;
import com.ali.telescope.base.plugin.Plugin;
import com.ali.telescope.base.plugin.PluginIDContant;
import com.ali.telescope.data.AppConfig;
import com.ali.telescope.util.TelescopeLog;
import com.ali.telescope.util.f;
import com.ali.telescope.util.i;
import com.ali.telescope.util.m;
import com.umeng.umcrash.BuildConfig;
import dalvik.system.CloseGuard;
import java.util.HashSet;
import java.util.Set;
import org.json.JSONObject;

/* JADX INFO: compiled from: ResourceLeakPlugin.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends Plugin implements CloseGuard.Reporter {
    private long D;
    private boolean I;
    private boolean J;
    private boolean isDebug;
    private String j;
    private Application mApplication;
    private ITelescopeContext mTelescopeContext;
    private int Z = 20;
    private Set<Integer> b = new HashSet();
    private int aa = 3;

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onCreate(Application application, ITelescopeContext iTelescopeContext, JSONObject jSONObject) {
        super.onCreate(application, iTelescopeContext, jSONObject);
        this.mApplication = application;
        this.mTelescopeContext = iTelescopeContext;
        if (jSONObject != null) {
            this.isDebug = jSONObject.optBoolean(BuildConfig.BUILD_TYPE, false);
            this.aa = jSONObject.optInt("pick_times", 3);
        }
        String str = "resource_leak_pick_times_" + AppConfig.versionName;
        this.j = str;
        long jA = i.a((Context) this.mApplication, str, 0L);
        this.D = jA;
        if (jA >= this.aa) {
            return;
        }
        m();
        n();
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
    public void onEvent(int i, Event event) {
        super.onEvent(i, event);
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onDestroy() {
        super.onDestroy();
        this.I = true;
    }

    private void m() {
        StrictMode.VmPolicy.Builder builder = new StrictMode.VmPolicy.Builder();
        builder.detectLeakedClosableObjects();
        builder.detectLeakedSqlLiteObjects();
        if (Build.VERSION.SDK_INT >= 16) {
            builder.detectLeakedRegistrationObjects();
        }
        builder.penaltyLog();
        StrictMode.setVmPolicy(builder.build());
    }

    private void n() {
        try {
            f.a(getClass().getClassLoader(), "dalvik.system.CloseGuard", "REPORTER").set(null, this);
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    @Override // dalvik.system.CloseGuard.Reporter
    public void report(String str, Throwable th) {
        boolean z;
        if (this.I) {
            return;
        }
        if (!this.J) {
            this.J = true;
            i.m61a((Context) this.mApplication, this.j, this.D + 1);
        }
        if (this.Z > 0) {
            String stackTraceString = Log.getStackTraceString(th);
            int length = stackTraceString.length();
            synchronized (this.b) {
                if (this.b.contains(Integer.valueOf(length))) {
                    z = false;
                } else {
                    this.b.add(Integer.valueOf(length));
                    z = true;
                }
            }
            if (z) {
                this.Z--;
                if (this.isDebug) {
                    TelescopeLog.d(this.pluginID, stackTraceString);
                }
                b bVar = new b(m.getTime(), th);
                if (this.isDebug) {
                    com.ali.telescope.internal.a.a.a().a(PluginIDContant.KEY_RESOURCELEAKPLUGIN, "resource leak", bVar.toString(), bVar);
                }
                this.mTelescopeContext.getBeanReport().send(bVar);
            }
        }
    }
}
