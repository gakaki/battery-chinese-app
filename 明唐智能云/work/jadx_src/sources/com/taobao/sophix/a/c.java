package com.taobao.sophix.a;

import android.app.Application;
import android.content.Context;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.text.TextUtils;
import com.taobao.sophix.SophixApplication;
import com.taobao.sophix.SophixEntry;
import com.taobao.sophix.e.f;
import com.taobao.sophix.e.g;
import com.taobao.sophix.e.i;
import com.taobao.sophix.e.j;
import com.taobao.sophix.listener.PatchLoadStatusListener;
import java.io.Closeable;
import java.io.File;
import java.io.FileFilter;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.jar.Attributes;
import java.util.jar.JarFile;
import java.util.jar.Manifest;
import java.util.zip.ZipFile;
import org.json.JSONArray;

/* JADX INFO: compiled from: Sophix */
/* JADX INFO: loaded from: classes2.dex */
public class c {
    private int a;
    private File b;
    private File c;
    private File d;
    private File e;
    private String f;
    private String g;
    private boolean h;
    private Application i;
    private boolean j;
    private volatile d k;
    private AtomicBoolean l = new AtomicBoolean(false);
    private boolean m = false;
    private boolean n = false;
    private List o = new ArrayList();

    public synchronized void a(String str, PatchLoadStatusListener patchLoadStatusListener) {
        if (TextUtils.isEmpty(str)) {
            throw new RuntimeException("app version is null");
        }
        if (com.taobao.sophix.b.b.b == null) {
            throw new RuntimeException("app is null");
        }
        if (!this.l.get()) {
            com.taobao.sophix.e.d.c("PatchManager", "init", "appVersion", str);
            if (com.taobao.sophix.b.b.b instanceof SophixApplication) {
                com.taobao.sophix.b.b.f = true;
            } else if (Build.VERSION.SDK_INT >= 28) {
                com.taobao.sophix.e.d.d("PatchManager", "should use stable initialize when android version >= 9.0.", new Object[0]);
                return;
            }
            this.f = str;
            this.j = f.a(com.taobao.sophix.b.b.b);
            if (Looper.myLooper() != Looper.getMainLooper()) {
                com.taobao.sophix.e.d.d("PatchManager", "init recommend to best call in main thread", new Object[0]);
            }
            if (h() && i()) {
                a(patchLoadStatusListener);
            } else {
                com.taobao.sophix.e.d.d("PatchManager", "patch is not the newest, skip loading in sub-process", new Object[0]);
            }
            if (com.taobao.sophix.b.b.f) {
                o();
                n();
            }
            this.l.set(true);
        }
    }

    public void a(String str) {
        File file = new File(str);
        this.a = i.a(com.taobao.sophix.b.b.b, "SP_SOPHIX_DIR_STATE", 0);
        boolean zA = f.a(com.taobao.sophix.b.b.b);
        if (zA && a(2)) {
            this.a = (~this.a) & 3;
            i.b(com.taobao.sophix.b.b.b, "SP_SOPHIX_DIR_STATE", this.a);
        }
        if (a(1)) {
            this.b = com.taobao.sophix.e.b.a(file, "patch_");
            this.c = com.taobao.sophix.e.b.a(file, "libs_");
            this.d = com.taobao.sophix.e.b.a(file, "patch");
            this.e = com.taobao.sophix.e.b.a(file, "libs");
        } else {
            this.b = com.taobao.sophix.e.b.a(file, "patch");
            this.c = com.taobao.sophix.e.b.a(file, "libs");
            this.d = com.taobao.sophix.e.b.a(file, "patch_");
            this.e = com.taobao.sophix.e.b.a(file, "libs_");
        }
        com.taobao.sophix.e.d.b("PatchManager", "initPatchDir", "patchDir", this.b.getName(), "nativeLibDir", this.c.getName());
        com.taobao.sophix.b.b.d = this.b;
        com.taobao.sophix.b.b.e = this.c;
        if (zA) {
            com.taobao.sophix.e.b.a(this.d);
            com.taobao.sophix.e.b.a(this.e);
        }
        if (Build.VERSION.SDK_INT >= 29) {
            File file2 = new File(this.b, "oat");
            if (file2.exists() && file2.isDirectory()) {
                com.taobao.sophix.e.d.b("PatchManager", "oat dir exist, clean.", new Object[0]);
                com.taobao.sophix.e.b.a(file2);
            }
        }
    }

    private boolean a(int i) {
        return (this.a & i) == i;
    }

    private void g() {
        this.a |= 2;
        i.b(com.taobao.sophix.b.b.b, "SP_SOPHIX_DIR_STATE", this.a);
    }

    private boolean h() {
        if (!i.a(com.taobao.sophix.b.b.b, "happ_version", "NO_FOUND_SOPHIX_APP_VERSION").equals(this.f)) {
            if (this.j) {
                com.taobao.sophix.e.d.d("PatchManager", "checkAppUpdatedForContinue", "app is updated. clean old patch.");
                b(false);
            } else {
                com.taobao.sophix.e.d.b("PatchManager", "checkAppUpdatedForContinue", "app is updated");
                return false;
            }
        }
        return true;
    }

    private boolean i() {
        String strA = i.a(com.taobao.sophix.b.b.b, "sophix_system_fingerprint", "INVALID_SYSTEM_FINGERPRINT");
        if (!strA.equals("INVALID_SYSTEM_FINGERPRINT") && !strA.equals(Build.FINGERPRINT)) {
            if (this.j) {
                com.taobao.sophix.e.d.d("PatchManager", "checkSystemOTAHappenedForContinue", "OTA happened, so clear odex files");
                com.taobao.sophix.e.b.a(this.b, new File[]{a()});
            } else {
                com.taobao.sophix.e.d.b("PatchManager", "checkSystemOTAHappenedForContinue", "OTA happened");
                return false;
            }
        }
        return true;
    }

    public File a() {
        File[] fileArrListFiles = this.b.listFiles(new FileFilter() { // from class: com.taobao.sophix.a.c.1
            @Override // java.io.FileFilter
            public boolean accept(File file) {
                return file.getName().endsWith(".jar");
            }
        });
        if (fileArrListFiles == null || fileArrListFiles.length <= 0) {
            return null;
        }
        return fileArrListFiles[0];
    }

    private void a(PatchLoadStatusListener patchLoadStatusListener) {
        if (this.j) {
            if (i.a(com.taobao.sophix.b.b.b, "happ_crash_num", 0) >= 5) {
                com.taobao.sophix.e.d.d("PatchManager", "handleLocalPatch", "continuous crash happened too mush, so cleaning patch by force");
                b(false);
            }
            if (i.a((Context) com.taobao.sophix.b.b.b, "hpatch_clear", false)) {
                com.taobao.sophix.e.d.d("PatchManager", "handleLocalPatch", "force cleaning patch as server require clear");
                b(true);
            }
        }
        File fileA = a();
        if (fileA != null) {
            com.taobao.sophix.c.c cVar = new com.taobao.sophix.c.c(3);
            cVar.d = com.taobao.sophix.b.b.a;
            com.taobao.sophix.b.b.c = fileA;
            a(fileA, patchLoadStatusListener, cVar);
        } else {
            com.taobao.sophix.e.d.d("PatchManager", "handleLocalPatch", "no any patch exists");
        }
        if (this.j) {
            new Handler().postDelayed(new Runnable() { // from class: com.taobao.sophix.a.c.2
                @Override // java.lang.Runnable
                public void run() {
                    c.this.k();
                }
            }, 3000L);
        }
    }

    private void j() {
        if (!this.j) {
            com.taobao.sophix.e.d.a("PatchManager", "prepareCrashHandler", "skip");
        } else {
            i.b(com.taobao.sophix.b.b.b, "happ_crash_num", i.a(com.taobao.sophix.b.b.b, "happ_crash_num", 0) + 1);
            a.a(true);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void k() {
        if (!a.a() || a.b()) {
            return;
        }
        a.a(false);
        i.a(com.taobao.sophix.b.b.b, "happ_crash_num");
        com.taobao.sophix.e.d.b("PatchManager", "clearCrashHandler", "clear crash flag");
    }

    /* JADX WARN: Not initialized variable reg: 12, insn: 0x025a: INVOKE (r12 I:java.util.zip.ZipFile) STATIC call: com.taobao.sophix.e.b.a(java.util.zip.ZipFile):void A[Catch: all -> 0x025e, MD:(java.util.zip.ZipFile):void (m), TRY_ENTER] (LINE:401), block:B:121:0x025a */
    public synchronized void a(String str, PatchLoadStatusListener patchLoadStatusListener, com.taobao.sophix.c.c cVar) {
        ZipFile zipFile;
        ZipFile zipFileA;
        File file;
        Attributes attributesA;
        String value;
        boolean z;
        boolean z2;
        com.taobao.sophix.e.d.a("PatchManager", "addPatch", "src patch", str);
        if (!this.l.get()) {
            com.taobao.sophix.e.d.e("PatchManager", "addPatch", "did not init before!!");
            return;
        }
        File file2 = null;
        try {
            try {
                file = new File(str);
            } catch (Throwable th) {
                com.taobao.sophix.e.b.a(zipFileA);
                throw th;
            }
        } catch (b e) {
            e = e;
            zipFile = null;
        } catch (Throwable th2) {
            th = th2;
            zipFile = null;
        }
        if (TextUtils.isEmpty(str) || !file.exists() || !file.isFile() || !file.getName().endsWith(".jar")) {
            throw new b(20, "patch is illegal");
        }
        if (!j.a()) {
            throw new b(4, "device is not support");
        }
        boolean z3 = a() != null;
        File file3 = z3 ? this.d : this.b;
        com.taobao.sophix.e.b.a(file3);
        File file4 = new File(file3, file.getName());
        try {
            try {
                com.taobao.sophix.e.b.a(file, file4);
                com.taobao.sophix.e.d.a("PatchManager", "addPatch", "dest patch", file4.getName());
                com.taobao.sophix.b.b.a(cVar.d);
                if (!TextUtils.isEmpty(this.g)) {
                    com.taobao.sophix.e.d.b("PatchManager", "addPatch", "aes key is set, do decrypt...");
                    long jCurrentTimeMillis = System.currentTimeMillis();
                    if (!com.taobao.sophix.e.a.a(file4.getAbsolutePath(), this.g) || !file4.exists()) {
                        throw new b(72, "aes decrypt fail");
                    }
                    com.taobao.sophix.e.d.a("PatchManager", "addPatch", "finish local aes decrypt patch(ms)", Long.valueOf(System.currentTimeMillis() - jCurrentTimeMillis));
                }
                attributesA = a(file4);
                value = attributesA.getValue("Modified-So");
                zipFile = new ZipFile(file4);
            } catch (IOException e2) {
                throw new b(74, e2);
            }
        } catch (b e3) {
            e = e3;
            zipFile = null;
        } catch (Throwable th3) {
            th = th3;
            zipFile = null;
        }
        try {
            if (TextUtils.isEmpty(value)) {
                z = false;
            } else {
                long jCurrentTimeMillis2 = System.currentTimeMillis();
                com.taobao.sophix.e.d.a("PatchManager", "addPatch", "start unzip lib file");
                new com.taobao.sophix.b.c().a(value, zipFile, z3 ? this.e : this.c);
                com.taobao.sophix.e.d.a("PatchManager", "addPatch", "finish unzip lib file(ms)", Long.valueOf(System.currentTimeMillis() - jCurrentTimeMillis2));
                z = true;
            }
            if (z3) {
                g();
            }
            z2 = a(attributesA) && !this.n && com.taobao.sophix.b.a.b.b.a();
        } catch (b e4) {
            e = e4;
            file2 = file4;
            if (file2 != null) {
                file2.delete();
            }
            cVar.a();
            cVar.c = "201";
            cVar.i = e.a();
            com.taobao.sophix.c.b.a(cVar);
            com.taobao.sophix.e.d.b("PatchManager", "addPatch fail", e, "code", Integer.valueOf(e.a()), "msg", e.getMessage());
            patchLoadStatusListener.onLoad(0, e.a(), e.getMessage(), cVar.d);
        } catch (Throwable th4) {
            th = th4;
            file2 = file4;
            if (file2 != null) {
                file2.delete();
            }
            cVar.a();
            cVar.c = "201";
            cVar.i = 71;
            com.taobao.sophix.c.b.a(cVar);
            com.taobao.sophix.e.d.b("PatchManager", "addPatch fail", th, new Object[0]);
            patchLoadStatusListener.onLoad(0, 71, th.getMessage(), cVar.d);
        }
        if (!this.m && z3 && z2) {
            com.taobao.sophix.e.d.d("PatchManager", "addPatch is hotfix patch, but app exist old patch, please relaunch app", new Object[0]);
            patchLoadStatusListener.onLoad(0, 12, "relaunch app", cVar.d);
            com.taobao.sophix.e.b.a(zipFile);
            return;
        }
        boolean z4 = zipFile.getEntry("classes.dex") != null;
        boolean z5 = (!Boolean.valueOf(attributesA.getValue("Has-Res")).booleanValue() && zipFile.getEntry("resources.arsc") == null && zipFile.getEntry("assets") == null) ? false : true;
        if (z4 || !(z || (z5 && z3))) {
            a(file4, patchLoadStatusListener, cVar);
            com.taobao.sophix.e.b.a(zipFile);
        } else {
            com.taobao.sophix.e.d.d("PatchManager", "addPatch only need to patch so lib, please relaunch app", new Object[0]);
            patchLoadStatusListener.onLoad(0, 12, "relaunch app", cVar.d);
            com.taobao.sophix.e.b.a(zipFile);
        }
    }

    /* JADX WARN: Can't wrap try/catch for region: R(30:113|4|120|5|(2:7|(1:9)(2:10|11))(1:12)|115|13|118|14|(18:117|16|(0)(1:21)|27|(1:29)(1:30)|(1:32)|33|(1:35)|36|(1:43)(1:42)|(1:45)(1:46)|47|(3:49|(1:51)(2:52|(1:54))|55)(1:56)|(4:60|61|121|62)(1:63)|(4:65|(1:67)(1:68)|69|(1:71))(1:76)|(3:83|(1:85)|86)(1:(1:82))|87|105)|26|27|(0)(0)|(0)|33|(0)|36|(1:38)|43|(0)(0)|47|(0)(0)|(0)|60|61|121|62|(0)(0)|(4:83|(0)|86|87)(0)|105) */
    /* JADX WARN: Code restructure failed: missing block: B:72:0x01bf, code lost:
    
        r0 = th;
     */
    /* JADX WARN: Code restructure failed: missing block: B:74:0x01c2, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:91:0x0243, code lost:
    
        r4 = r16;
     */
    /* JADX WARN: Code restructure failed: missing block: B:94:0x0249, code lost:
    
        r4 = r16;
     */
    /* JADX WARN: Removed duplicated region for block: B:29:0x0089  */
    /* JADX WARN: Removed duplicated region for block: B:30:0x008b  */
    /* JADX WARN: Removed duplicated region for block: B:32:0x008e A[Catch: all -> 0x0240, b -> 0x0246, TryCatch #10 {b -> 0x0246, all -> 0x0240, blocks: (B:14:0x004b, B:27:0x0081, B:32:0x008e, B:33:0x0090, B:35:0x0096, B:36:0x0098, B:47:0x00b2, B:60:0x012f, B:56:0x0118), top: B:118:0x004b }] */
    /* JADX WARN: Removed duplicated region for block: B:35:0x0096 A[Catch: all -> 0x0240, b -> 0x0246, TryCatch #10 {b -> 0x0246, all -> 0x0240, blocks: (B:14:0x004b, B:27:0x0081, B:32:0x008e, B:33:0x0090, B:35:0x0096, B:36:0x0098, B:47:0x00b2, B:60:0x012f, B:56:0x0118), top: B:118:0x004b }] */
    /* JADX WARN: Removed duplicated region for block: B:45:0x00af  */
    /* JADX WARN: Removed duplicated region for block: B:46:0x00b1  */
    /* JADX WARN: Removed duplicated region for block: B:49:0x00bf A[Catch: all -> 0x0078, b -> 0x007c, TRY_ENTER, TryCatch #11 {b -> 0x007c, all -> 0x0078, blocks: (B:16:0x0065, B:18:0x006d, B:38:0x00a0, B:40:0x00a4, B:49:0x00bf, B:51:0x00db, B:52:0x00fc, B:54:0x0113), top: B:117:0x0065 }] */
    /* JADX WARN: Removed duplicated region for block: B:56:0x0118 A[Catch: all -> 0x0240, b -> 0x0246, TRY_ENTER, TryCatch #10 {b -> 0x0246, all -> 0x0240, blocks: (B:14:0x004b, B:27:0x0081, B:32:0x008e, B:33:0x0090, B:35:0x0096, B:36:0x0098, B:47:0x00b2, B:60:0x012f, B:56:0x0118), top: B:118:0x004b }] */
    /* JADX WARN: Removed duplicated region for block: B:65:0x0171 A[Catch: all -> 0x01bf, b -> 0x01c2, TryCatch #8 {b -> 0x01c2, all -> 0x01bf, blocks: (B:65:0x0171, B:67:0x0177, B:69:0x01b5, B:71:0x01bb, B:82:0x01cf, B:83:0x01e8, B:85:0x01ec, B:86:0x01f3, B:62:0x013a), top: B:121:0x013a }] */
    /* JADX WARN: Removed duplicated region for block: B:76:0x01c5  */
    /* JADX WARN: Removed duplicated region for block: B:83:0x01e8 A[Catch: all -> 0x01bf, b -> 0x01c2, TryCatch #8 {b -> 0x01c2, all -> 0x01bf, blocks: (B:65:0x0171, B:67:0x0177, B:69:0x01b5, B:71:0x01bb, B:82:0x01cf, B:83:0x01e8, B:85:0x01ec, B:86:0x01f3, B:62:0x013a), top: B:121:0x013a }] */
    /* JADX WARN: Removed duplicated region for block: B:85:0x01ec A[Catch: all -> 0x01bf, b -> 0x01c2, TryCatch #8 {b -> 0x01c2, all -> 0x01bf, blocks: (B:65:0x0171, B:67:0x0177, B:69:0x01b5, B:71:0x01bb, B:82:0x01cf, B:83:0x01e8, B:85:0x01ec, B:86:0x01f3, B:62:0x013a), top: B:121:0x013a }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private synchronized void a(java.io.File r22, com.taobao.sophix.listener.PatchLoadStatusListener r23, com.taobao.sophix.c.c r24) {
        /*
            Method dump skipped, instruction units count: 715
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.taobao.sophix.a.c.a(java.io.File, com.taobao.sophix.listener.PatchLoadStatusListener, com.taobao.sophix.c.c):void");
    }

    private Attributes a(File file) throws Throwable {
        try {
            try {
                JarFile jarFile = new JarFile(file);
                try {
                    InputStream inputStream = jarFile.getInputStream(jarFile.getJarEntry("META-INF/SOPHIX.MF"));
                    Attributes mainAttributes = new Manifest(inputStream).getMainAttributes();
                    String value = mainAttributes.getValue("Sophix-Version");
                    if (TextUtils.isEmpty(value) || !"2.0".equals(value)) {
                        throw new b(76, "require version:2.0 but patch version:" + value);
                    }
                    com.taobao.sophix.e.b.a(inputStream);
                    com.taobao.sophix.e.b.a((ZipFile) jarFile);
                    return mainAttributes;
                } catch (IOException e) {
                    e = e;
                    throw new b(73, e);
                }
            } catch (Throwable th) {
                th = th;
                com.taobao.sophix.e.b.a((Closeable) null);
                com.taobao.sophix.e.b.a((ZipFile) null);
                throw th;
            }
        } catch (IOException e2) {
            e = e2;
        } catch (Throwable th2) {
            th = th2;
            com.taobao.sophix.e.b.a((Closeable) null);
            com.taobao.sophix.e.b.a((ZipFile) null);
            throw th;
        }
    }

    private boolean a(Attributes attributes) {
        boolean z = Boolean.parseBoolean(attributes.getValue("Support-Hot"));
        if (z) {
            String value = attributes.getValue("System-Reference");
            if (!TextUtils.isEmpty(value)) {
                com.taobao.sophix.e.d.a("PatchManager", "checkSupportHotfix", "systemReferences", value);
                JSONArray jSONArray = new JSONArray(value);
                ClassLoader classLoader = getClass().getClassLoader();
                for (int i = 0; i < jSONArray.length(); i++) {
                    String str = (String) jSONArray.get(i);
                    try {
                        if ((classLoader.loadClass(str).getModifiers() & 1) == 0) {
                            com.taobao.sophix.e.d.c("PatchManager", "checkSupportHotfix", "systemClzName", str, "not public");
                            return false;
                        }
                        continue;
                    } catch (ClassNotFoundException e) {
                        com.taobao.sophix.e.d.a("PatchManager", "checkSupportHotfix", e, new Object[0]);
                    }
                }
            }
        }
        return z;
    }

    private void l() {
        if (i.a((Context) com.taobao.sophix.b.b.b, "happ_ishotfix", false)) {
            com.taobao.sophix.e.d.b("PatchManager", "clearPreVerified", "skip clear at hot");
            return;
        }
        a(getClass());
        Iterator<Class> it = com.taobao.sophix.b.a.a.b.b().iterator();
        while (it.hasNext()) {
            a(it.next());
        }
    }

    private void m() {
        try {
            Class cls = g.a;
            g.a(cls, "mOuterContext").set(com.taobao.sophix.b.b.b.getBaseContext(), this.i);
            Object obj = g.a(cls, "mPackageInfo").get(com.taobao.sophix.b.b.b.getBaseContext());
            g.a(obj.getClass(), "mApplication").set(obj, this.i);
            Object obj2 = g.a(obj.getClass(), "mActivityThread").get(obj);
            g.a(obj2.getClass(), "mInitialApplication").set(obj2, this.i);
            List list = (List) g.a(obj2.getClass(), "mAllApplications").get(obj2);
            for (int i = 0; i < list.size(); i++) {
                list.set(i, this.i);
            }
            com.taobao.sophix.e.d.b("PatchManager", "replaceRealApplication finish", new Object[0]);
        } catch (Exception e) {
            a("replaceRealApplication fail", e);
        }
    }

    private void n() {
        Class<?> clsLoadClass;
        try {
            String name = com.taobao.sophix.b.b.b.getClass().getName();
            try {
                clsLoadClass = com.taobao.sophix.b.b.b.getClassLoader().loadClass(name + "$RealApplicationStub");
            } catch (Exception unused) {
                clsLoadClass = com.taobao.sophix.b.b.b.getClassLoader().loadClass(name.replace("_modified_name", "") + "$RealApplicationStub");
            }
            Application application = (Application) ((SophixEntry) clsLoadClass.getAnnotation(SophixEntry.class)).value().newInstance();
            g.a(Application.class, "attach", Context.class).invoke(application, com.taobao.sophix.b.b.b.getBaseContext());
            this.i = application;
            com.taobao.sophix.e.d.b("PatchManager", "callRealAppAttach", "finish call real App.attach, app", application.getClass().getName());
        } catch (Exception e) {
            a("callRealAppAttach", e);
        }
    }

    private void o() {
        try {
            Class cls = g.b;
            Object obj = g.a(cls, "mBoundApplication").get(g.a(cls, "currentActivityThread", new Class[0]).invoke(null, new Object[0]));
            List list = (List) g.a(obj.getClass(), "providers").get(obj);
            if (list != null) {
                this.o.addAll(list);
                list.clear();
            }
        } catch (Exception e) {
            a("removeProvidersTemporarily", e);
        }
    }

    private void p() {
        try {
            Class cls = g.b;
            Object objInvoke = g.a(cls, "currentActivityThread", new Class[0]).invoke(null, new Object[0]);
            Object obj = g.a(cls, "mBoundApplication").get(g.a(cls, "currentActivityThread", new Class[0]).invoke(null, new Object[0]));
            List list = (List) g.a(obj.getClass(), "providers").get(obj);
            if (list != null) {
                list.addAll(this.o);
                this.o.clear();
                g.a(cls, "installContentProviders", Context.class, List.class).invoke(objInvoke, this.i, list);
            }
        } catch (Exception e) {
            a("installProviders", e);
        }
    }

    public void b() {
        if (!com.taobao.sophix.b.b.f) {
            com.taobao.sophix.e.d.d("PatchManager", "do not call real App.onCreate", new Object[0]);
        } else {
            if (this.i != null) {
                m();
                p();
                this.i.onCreate();
                return;
            }
            com.taobao.sophix.e.d.d("PatchManager", "real application is null, fail to call onCreate", new Object[0]);
        }
    }

    public void b(String str) {
        this.g = str;
    }

    public void a(boolean z) {
        this.h = z;
    }

    public boolean c() {
        return this.h;
    }

    public void a(String str, int i) {
        j.a(str, i);
    }

    public void a(Class cls) {
        com.taobao.sophix.b.a.a.b.a(cls);
    }

    public Object d() {
        return this.k;
    }

    public synchronized void b(boolean z) {
        com.taobao.sophix.e.d.d("PatchManager", "cleanPatches", "positive", Boolean.valueOf(z));
        if (a() != null) {
            com.taobao.sophix.c.c cVar = new com.taobao.sophix.c.c(4);
            cVar.d = com.taobao.sophix.b.b.a;
            cVar.c = z ? "300" : "301";
            com.taobao.sophix.c.b.a(cVar);
        }
        com.taobao.sophix.e.b.a(this.b);
        com.taobao.sophix.e.b.a(this.c);
        boolean zA = i.a((Context) com.taobao.sophix.b.b.b, "happ_ishotfix", false);
        String strA = i.a(com.taobao.sophix.b.b.b, "SP_SOPHIX_DEVICE_ID", (String) null);
        i.a(com.taobao.sophix.b.b.b);
        com.taobao.sophix.b.b.a(com.taobao.sophix.b.b.a);
        i.b(com.taobao.sophix.b.b.b, "happ_version", this.f);
        i.b(com.taobao.sophix.b.b.b, "SP_SOPHIX_DEVICE_ID", strA);
        i.b(com.taobao.sophix.b.b.b, "happ_ishotfix", zA);
        com.taobao.sophix.e.d.d("PatchManager", "cleanPatches", "finish clean");
    }

    private void a(String str, Throwable th) {
        throw new RuntimeException("abandon initialization: " + str, th);
    }

    public void e() {
        com.taobao.sophix.e.d.d("PatchManager", "killProcessSafely", new Object[0]);
        Process.killProcess(Process.myPid());
    }

    public void a(com.taobao.sophix.c.a aVar) {
        com.taobao.sophix.c.b.a(aVar);
    }

    public void b(Class cls) {
        com.taobao.sophix.b.a.a.b.b(cls);
    }

    public void f() {
        com.taobao.sophix.b.a.a.b.a();
    }

    public void c(boolean z) {
        this.m = z;
    }

    public void d(boolean z) {
        this.n = z;
    }
}
