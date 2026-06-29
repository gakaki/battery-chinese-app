package com.ali.telescope.internal.plugins.d;

import android.app.Application;
import android.content.Context;
import com.ali.telescope.base.event.AppEvent;
import com.ali.telescope.base.event.Event;
import com.ali.telescope.base.plugin.ITelescopeContext;
import com.ali.telescope.base.plugin.Plugin;
import com.ali.telescope.util.m;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import org.json.JSONObject;

/* JADX INFO: compiled from: MemoryPlugin.java */
/* JADX INFO: loaded from: classes.dex */
public class b extends Plugin {
    private ITelescopeContext b;
    private Application mApplication;
    private int n = 3000;
    private int j = 55000;
    private List<c> c = Collections.synchronizedList(new ArrayList());
    private boolean g = false;
    private boolean h = false;
    private boolean i = false;
    private Runnable a = new Runnable() { // from class: com.ali.telescope.internal.plugins.d.b.1
        @Override // java.lang.Runnable
        public void run() {
            if (b.this.g) {
                return;
            }
            b.this.f();
            com.ali.telescope.internal.b.a.a().postDelayed(b.this.a, b.this.n);
        }
    };

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onCreate(Application application, ITelescopeContext iTelescopeContext, JSONObject jSONObject) {
        super.onCreate(application, iTelescopeContext, jSONObject);
        this.mApplication = application;
        this.b = iTelescopeContext;
        if (jSONObject != null) {
            this.n = jSONObject.optInt("pick_interval", 3000);
            this.j = jSONObject.optInt("report_interval", 55000);
        }
        this.b.registerBroadcast(1, this.pluginID);
        this.b.registerBroadcast(2, this.pluginID);
        com.ali.telescope.internal.b.a.a().post(this.a);
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onPause(int i, int i2) {
        super.onPause(i, i2);
        this.h = true;
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onResume(int i, int i2) {
        super.onResume(i, i2);
        this.h = false;
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onDestroy() {
        super.onDestroy();
        this.g = true;
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onEvent(int i, Event event) {
        super.onEvent(i, event);
        if (this.g || i == 1 || i != 2) {
            return;
        }
        AppEvent appEvent = (AppEvent) event;
        if (appEvent.subEvent == 1) {
            com.ali.telescope.internal.b.a.a().removeCallbacks(this.a);
        } else if (appEvent.subEvent == 2) {
            com.ali.telescope.internal.b.a.a().post(this.a);
        }
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public boolean isPaused() {
        return this.h && !this.i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void f() {
        if (this.g || this.h) {
            return;
        }
        this.i = true;
        c cVarM24a = d.m24a((Context) this.mApplication);
        this.i = false;
        if (cVarM24a != null) {
            this.b.getBeanReport().send(new a(m.getTime(), cVarM24a));
        }
    }
}
