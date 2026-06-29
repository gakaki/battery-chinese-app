package com.ali.telescope.internal.plugins.e;

import android.app.Application;
import com.ali.telescope.base.event.ActivityEvent;
import com.ali.telescope.base.event.AppEvent;
import com.ali.telescope.base.event.Event;
import com.ali.telescope.base.plugin.INameConverter;
import com.ali.telescope.base.plugin.ITelescopeContext;
import com.ali.telescope.base.plugin.Plugin;
import com.ali.telescope.util.m;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import org.json.JSONObject;

/* JADX INFO: compiled from: PageLoadPlugin.java */
/* JADX INFO: loaded from: classes.dex */
public class f extends Plugin {
    INameConverter b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    ITelescopeContext f66b;
    Application mApplication;
    List<g> d = Collections.synchronizedList(new ArrayList());
    int j = 30000;
    private Runnable f = new Runnable() { // from class: com.ali.telescope.internal.plugins.e.f.1
        @Override // java.lang.Runnable
        public void run() {
            com.ali.telescope.internal.b.a.a().post(new Runnable() { // from class: com.ali.telescope.internal.plugins.e.f.1.1
                @Override // java.lang.Runnable
                public void run() {
                    ArrayList arrayList;
                    if (f.this.d == null || f.this.d.isEmpty()) {
                        return;
                    }
                    synchronized (f.this.d) {
                        arrayList = new ArrayList(f.this.d);
                        f.this.d.clear();
                    }
                    byte[] bArr = new c(m.getTime(), arrayList).body;
                }
            });
            com.ali.telescope.internal.b.a.a().postDelayed(f.this.f, f.this.j);
        }
    };

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onCreate(Application application, ITelescopeContext iTelescopeContext, JSONObject jSONObject) {
        super.onCreate(application, iTelescopeContext, jSONObject);
        this.mApplication = application;
        this.f66b = iTelescopeContext;
        this.b = iTelescopeContext.getNameConverter();
        if (jSONObject != null) {
            this.j = jSONObject.optInt("report_interval", 30000);
        }
        this.f66b.registerBroadcast(1, this.pluginID);
        this.f66b.registerBroadcast(2, this.pluginID);
        new e(this.mApplication, this);
        com.ali.telescope.internal.b.a.a().postDelayed(this.f, this.j);
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onEvent(int i, Event event) {
        super.onEvent(i, event);
        if (i == 1) {
            int i2 = ((ActivityEvent) event).subEvent;
            return;
        }
        if (i == 2) {
            AppEvent appEvent = (AppEvent) event;
            if (appEvent.subEvent == 1) {
                j.H = true;
            } else if (appEvent.subEvent == 2) {
                j.H = false;
            }
        }
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onDestroy() {
        super.onDestroy();
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onPause(int i, int i2) {
        super.onPause(i, i2);
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onResume(int i, int i2) {
        super.onResume(i, i2);
    }
}
