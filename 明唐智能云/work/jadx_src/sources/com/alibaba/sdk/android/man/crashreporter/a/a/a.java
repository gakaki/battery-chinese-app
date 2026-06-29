package com.alibaba.sdk.android.man.crashreporter.a.a;

import android.content.Context;
import com.alibaba.sdk.android.man.crashreporter.ReporterConfigure;
import com.alibaba.sdk.android.man.crashreporter.a.a.a.a.d;
import com.alibaba.sdk.android.man.crashreporter.a.a.a.a.e;
import com.alibaba.sdk.android.man.crashreporter.d.c;
import java.util.EnumMap;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class a implements com.alibaba.sdk.android.man.crashreporter.a.a.b {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private b f239a = new b();
    private C0026a a = new C0026a();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private com.alibaba.sdk.android.man.crashreporter.a.a.a.a.a f240a = null;

    @Override // com.alibaba.sdk.android.man.crashreporter.a.a.b
    public void a(ReporterConfigure reporterConfigure, Context context, c cVar, com.alibaba.sdk.android.man.crashreporter.a.b bVar) {
        try {
            if (context != null) {
                this.f239a.a(new com.alibaba.sdk.android.man.crashreporter.a.a.a.a.c());
                this.f239a.a(new e(context));
                if (reporterConfigure.enableActivityMonitor) {
                    com.alibaba.sdk.android.man.crashreporter.a.a.a.a.a aVar = new com.alibaba.sdk.android.man.crashreporter.a.a.a.a.a(context, cVar, bVar);
                    this.f240a = aVar;
                    this.f239a.a(aVar);
                }
                if (reporterConfigure.enableDumpSysLog) {
                    this.f239a.a(new d(com.alibaba.sdk.android.man.crashreporter.global.a.SYS_LOG));
                }
                if (reporterConfigure.enableDumpEventsLog) {
                    this.f239a.a(new d(com.alibaba.sdk.android.man.crashreporter.global.a.EVENTS_LOG));
                }
                if (reporterConfigure.enableDumpRadioLog) {
                    this.f239a.a(new d(com.alibaba.sdk.android.man.crashreporter.global.a.RADIO_LOG));
                    return;
                }
                return;
            }
            com.alibaba.sdk.android.man.crashreporter.b.a.e("init collector failure!");
        } catch (Exception e) {
            com.alibaba.sdk.android.man.crashreporter.b.a.d("init collector err!", e);
        }
    }

    @Override // com.alibaba.sdk.android.man.crashreporter.a.a.b
    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public Map<com.alibaba.sdk.android.man.crashreporter.global.a, String> mo125b() {
        EnumMap enumMap = new EnumMap(com.alibaba.sdk.android.man.crashreporter.global.a.class);
        this.f239a.a(enumMap);
        return enumMap;
    }

    @Override // com.alibaba.sdk.android.man.crashreporter.a.a.b
    public Map<String, String> a() {
        HashMap map = new HashMap();
        this.a.a(map);
        return map;
    }

    public void a(com.alibaba.sdk.android.man.crashreporter.a.a.a.a aVar) {
        this.a.a(aVar);
    }

    @Override // com.alibaba.sdk.android.man.crashreporter.a.a.b
    public String b() {
        com.alibaba.sdk.android.man.crashreporter.a.a.a.a.a aVar = this.f240a;
        return aVar != null ? aVar.b() : "";
    }

    /* JADX INFO: renamed from: com.alibaba.sdk.android.man.crashreporter.a.a.a$a, reason: collision with other inner class name */
    final class C0026a implements com.alibaba.sdk.android.man.crashreporter.a.a.a.a {

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        public LinkedList<com.alibaba.sdk.android.man.crashreporter.a.a.a.a> f241a = new LinkedList<>();

        C0026a() {
        }

        public void a(com.alibaba.sdk.android.man.crashreporter.a.a.a.a aVar) {
            if (aVar != null) {
                this.f241a.add(aVar);
            }
        }

        @Override // com.alibaba.sdk.android.man.crashreporter.a.a.a.c
        public void a(Map<String, String> map) {
            Iterator<com.alibaba.sdk.android.man.crashreporter.a.a.a.a> it = this.f241a.iterator();
            while (it.hasNext()) {
                try {
                    it.next().a(map);
                } catch (Exception e) {
                    com.alibaba.sdk.android.man.crashreporter.b.a.d("External collect error.", e);
                }
            }
        }
    }

    final class b implements com.alibaba.sdk.android.man.crashreporter.a.a.a.b {

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        public LinkedList<com.alibaba.sdk.android.man.crashreporter.a.a.a.b> f242a = new LinkedList<>();

        b() {
        }

        public void a(com.alibaba.sdk.android.man.crashreporter.a.a.a.b bVar) {
            if (bVar != null) {
                this.f242a.add(bVar);
            }
        }

        @Override // com.alibaba.sdk.android.man.crashreporter.a.a.a.c
        public void a(Map<com.alibaba.sdk.android.man.crashreporter.global.a, String> map) {
            Iterator<com.alibaba.sdk.android.man.crashreporter.a.a.a.b> it = this.f242a.iterator();
            while (it.hasNext()) {
                try {
                    it.next().a(map);
                } catch (Exception e) {
                    com.alibaba.sdk.android.man.crashreporter.b.a.d("Internal collect error.", e);
                }
            }
        }
    }
}
