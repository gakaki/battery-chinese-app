package com.taobao.sophix.a;

import android.app.Application;
import android.os.Build;
import android.text.TextUtils;
import com.taobao.sophix.SophixManager;
import com.taobao.sophix.e.d;
import com.taobao.sophix.e.f;
import com.taobao.sophix.e.i;
import com.taobao.sophix.e.k;
import com.taobao.sophix.listener.PatchLoadStatusListener;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: compiled from: Sophix */
/* JADX INFO: loaded from: classes2.dex */
public class e extends SophixManager {
    public static e a = new e();
    private String b;
    private PatchLoadStatusListener c;
    private c f;
    private boolean g = false;
    private AtomicBoolean d = new AtomicBoolean(false);
    private com.taobao.sophix.d.a e = new com.taobao.sophix.d.a();

    private e() {
        c cVar = new c();
        this.f = cVar;
        cVar.a(this.e);
        this.c = new com.taobao.sophix.listener.a();
    }

    @Override // com.taobao.sophix.SophixManager
    public void initialize() {
        try {
            c();
        } catch (Throwable th) {
            com.taobao.sophix.e.d.b("SophixManager", "init", th, new Object[0]);
            if (a.a()) {
                throw th;
            }
            a(false);
        }
    }

    private void c() {
        if (com.taobao.sophix.b.b.b == null) {
            throw new RuntimeException("app is null");
        }
        if (this.d.compareAndSet(false, true)) {
            long jCurrentTimeMillis = System.currentTimeMillis();
            String absolutePath = com.taobao.sophix.e.b.a(com.taobao.sophix.b.b.b.getFilesDir(), "sophix").getAbsolutePath();
            this.f.a(absolutePath);
            com.taobao.sophix.b.b.a = i.a(com.taobao.sophix.b.b.b, "hpatch_version", 0);
            com.taobao.sophix.e.d.c("SophixManager", "Sophix starting...", "sdk", SophixManager.VERSION, "main process", Boolean.valueOf(f.a(com.taobao.sophix.b.b.b)), "fingerprint", Build.FINGERPRINT, "app version", this.b, "patch version", Integer.valueOf(com.taobao.sophix.b.b.a));
            com.taobao.sophix.d.a.a.a(0, true);
            this.e.a(absolutePath, this.b);
            this.f.c(false);
            this.f.d(false);
            this.f.a(this.b, this.c);
            com.taobao.sophix.e.d.b("SophixManager", "initialize", "time consumed(ms)", Long.valueOf(System.currentTimeMillis() - jCurrentTimeMillis));
        }
    }

    @Override // com.taobao.sophix.SophixManager
    public SophixManager setContext(Application application) {
        if (this.d.get()) {
            com.taobao.sophix.e.d.b("SophixManager", "setContext", "can not set app again");
        } else {
            com.taobao.sophix.b.b.b = application;
        }
        return this;
    }

    @Override // com.taobao.sophix.SophixManager
    public SophixManager setAppVersion(String str) {
        this.b = str;
        return this;
    }

    @Override // com.taobao.sophix.SophixManager
    public SophixManager setPatchLoadStatusStub(PatchLoadStatusListener patchLoadStatusListener) {
        if (patchLoadStatusListener != null) {
            this.c = patchLoadStatusListener;
            com.taobao.sophix.b.b.g = patchLoadStatusListener;
        }
        return this;
    }

    @Override // com.taobao.sophix.SophixManager
    public SophixManager setEnableFullLog() {
        com.taobao.sophix.e.d.a(true);
        com.taobao.sophix.e.d.a(d.a.V);
        return this;
    }

    @Override // com.taobao.sophix.SophixManager
    public SophixManager setEnableClassLoaderLog() {
        this.g = true;
        return this;
    }

    public boolean a() {
        return this.g;
    }

    @Override // com.taobao.sophix.SophixManager
    public SophixManager setPreLoadedClass(Class cls) {
        this.f.b(cls);
        return this;
    }

    @Override // com.taobao.sophix.SophixManager
    public SophixManager setHost(String str, boolean z) {
        com.taobao.sophix.e.d.c("SophixManager", "setHost", new Object[0]);
        com.taobao.sophix.d.a.a.a(str, z);
        return this;
    }

    @Override // com.taobao.sophix.SophixManager
    public SophixManager setTags(List<String> list) {
        if (list != null && list.size() > 0) {
            this.e.a(new ArrayList(list));
        }
        return this;
    }

    @Override // com.taobao.sophix.SophixManager
    public void queryAndLoadNewPatch() {
        com.taobao.sophix.c.c cVar = new com.taobao.sophix.c.c(1);
        cVar.d = com.taobao.sophix.b.b.a == -1 ? 0 : com.taobao.sophix.b.b.a;
        a(null, cVar, this.c);
    }

    @Override // com.taobao.sophix.SophixManager
    public SophixManager setSecretMetaData(String str, String str2, String str3) {
        this.e.a(str, str2, str3);
        return this;
    }

    public void a(final String str, final com.taobao.sophix.c.c cVar, final PatchLoadStatusListener patchLoadStatusListener) {
        if (com.taobao.sophix.b.b.b == null) {
            throw new RuntimeException("app is null");
        }
        if (!f.a(com.taobao.sophix.b.b.b)) {
            com.taobao.sophix.e.d.d("SophixManager", "queryLoadPatch", "not in main progress, skip");
        } else {
            k.a(new Runnable() { // from class: com.taobao.sophix.a.e.1
                @Override // java.lang.Runnable
                public void run() {
                    String strA = e.this.e.a(str, cVar, patchLoadStatusListener);
                    if (TextUtils.isEmpty(strA)) {
                        return;
                    }
                    e.this.f.a(strA, patchLoadStatusListener, cVar);
                }
            });
        }
    }

    @Override // com.taobao.sophix.SophixManager
    public SophixManager setUsingEnhance() {
        this.f.f();
        return this;
    }

    public void a(String str, PatchLoadStatusListener patchLoadStatusListener) {
        if (!this.f.c()) {
            com.taobao.sophix.e.d.d("SophixManager", "addPatch", "forbid loading local patch for secure reason in release mode");
            return;
        }
        com.taobao.sophix.c.c cVar = new com.taobao.sophix.c.c(1);
        cVar.d = -1;
        this.f.a(str, patchLoadStatusListener, cVar);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:100:? A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:102:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:78:0x00d3  */
    /* JADX WARN: Removed duplicated region for block: B:89:0x00c4 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:91:0x00ba A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Type inference failed for: r1v14 */
    /* JADX WARN: Type inference failed for: r1v3, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r1v4 */
    /* JADX WARN: Type inference failed for: r7v0, types: [android.net.Uri] */
    /* JADX WARN: Type inference failed for: r7v10, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r7v12, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r7v5 */
    /* JADX WARN: Type inference failed for: r7v6 */
    /* JADX WARN: Type inference failed for: r7v7 */
    /* JADX WARN: Type inference failed for: r7v8, types: [java.io.InputStream] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:28:0x0075 -> B:82:0x00cd). Please report as a decompilation issue!!! */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void a(android.net.Uri r7, com.taobao.sophix.listener.PatchLoadStatusListener r8) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 215
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.taobao.sophix.a.e.a(android.net.Uri, com.taobao.sophix.listener.PatchLoadStatusListener):void");
    }

    public void b() {
        this.f.b();
    }

    @Override // com.taobao.sophix.SophixManager
    public SophixManager setAesKey(String str) {
        this.f.b(str);
        return this;
    }

    @Override // com.taobao.sophix.SophixManager
    public SophixManager setEnableDebug(boolean z) {
        if (this.d.get()) {
            com.taobao.sophix.e.d.b("SophixManager", "setEnableDebug", "can not set debug state again");
        } else {
            this.f.a(z);
            if (z) {
                com.taobao.sophix.e.d.a(d.a.D);
            } else {
                com.taobao.sophix.e.d.a(d.a.I);
            }
        }
        return this;
    }

    @Override // com.taobao.sophix.SophixManager
    public SophixManager setUnsupportedModel(String str, int i) {
        this.f.a(str, i);
        return this;
    }

    @Override // com.taobao.sophix.SophixManager
    public SophixManager setProcessSpecialClass(Class cls) {
        this.f.a(cls);
        return this;
    }

    @Override // com.taobao.sophix.SophixManager
    public Object getPatchStateInfo() {
        return this.f.d();
    }

    @Override // com.taobao.sophix.SophixManager
    public void cleanPatches() {
        a(true);
    }

    public void a(boolean z) {
        this.f.b(z);
    }

    @Override // com.taobao.sophix.SophixManager
    public void killProcessSafely() {
        this.f.e();
    }
}
