package com.getui.gtc.f;

import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public abstract class e {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public com.getui.gtc.dyc.b.c f524c = new com.getui.gtc.dyc.b.d() { // from class: com.getui.gtc.f.e.1
        @Override // com.getui.gtc.dyc.b.d
        public final void a(Exception exc) {
            e.this.a(exc);
        }

        @Override // com.getui.gtc.dyc.b.c
        public final void a(Map map, Map map2) {
            e.this.a(map, map2);
        }

        @Override // com.getui.gtc.dyc.b.c
        public final void b(String str) {
            e.this.a(str);
        }
    };

    public void a(Exception exc) {
    }

    public abstract void a(String str);

    public abstract void a(Map<String, String> map, Map<String, String> map2);
}
