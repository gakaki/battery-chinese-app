package com.alipay.sdk.m.r;

import android.text.TextUtils;
import com.alipay.sdk.m.r.a;
import com.alipay.sdk.m.s.a;
import com.alipay.sdk.m.y.d;
import com.alipay.sdk.m.y.e;
import com.alipay.sdk.m.y.f;
import com.alipay.sdk.m.y.o;
import com.alipay.sdk.m.y.p;
import com.taobao.weex.performance.WXInstanceApm;
import java.io.File;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class b {
    public com.alipay.sdk.m.w.a b;
    public final String a = "LocalWebPayManager";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f324c = null;
    public String d = null;
    public String e = null;
    public String f = null;
    public String g = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
    public Map<String, String> h = null;
    public com.alipay.sdk.m.r.a i = null;
    public volatile boolean j = false;

    /* JADX INFO: renamed from: com.alipay.sdk.m.r.b$b, reason: collision with other inner class name */
    public class RunnableC0031b implements Runnable {
        public final /* synthetic */ com.alipay.sdk.m.r.a a;
        public final /* synthetic */ a.InterfaceC0032a b;

        public RunnableC0031b(com.alipay.sdk.m.r.a aVar, a.InterfaceC0032a interfaceC0032a) {
            this.a = aVar;
            this.b = interfaceC0032a;
        }

        @Override // java.lang.Runnable
        public void run() {
            String str = b.this.f;
            File file = new File(str);
            if (file.exists()) {
                d.b(str);
            }
            file.mkdir();
            com.alipay.sdk.m.s.a.a(this.a.b(), b.this.f + "/downloading.zip", this.b);
        }
    }

    public static final class c {
        public static final b a = new b();
    }

    public static b e() {
        return c.a;
    }

    public final boolean b() {
        File file = new File(this.f324c);
        try {
            if (!file.exists()) {
                file.mkdir();
            }
            File file2 = new File(this.d);
            if (!file2.exists()) {
                file2.mkdir();
            }
            File file3 = new File(this.d);
            File file4 = new File(this.e);
            if (file3.exists()) {
                return file4.exists();
            }
            return false;
        } catch (Throwable th) {
            f.a(th);
            return false;
        }
    }

    public boolean c() {
        if (this.i == null || this.j) {
            return false;
        }
        return TextUtils.equals(this.i.c(), a.C0030a.b) || TextUtils.equals(this.i.c(), a.C0030a.f323c);
    }

    public void d() {
        f.b(com.alipay.sdk.m.n.a.B, "LocalWebPayManager clearData");
        this.b = null;
        this.g = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
        this.i = null;
        this.h = null;
    }

    public String f() {
        f.d("LocalWebPayManager", "getLocalConfigVersion=" + this.g);
        return this.g;
    }

    public final void g() {
        JSONObject jSONObjectD = d.d(this.e);
        f.b(com.alipay.sdk.m.n.a.B, "readContentFromConfigJson jsonConfigJson=" + jSONObjectD);
        if (jSONObjectD != null) {
            try {
                String string = jSONObjectD.getString("version");
                JSONObject jSONObject = jSONObjectD.getJSONObject("homeHtml");
                JSONObject jSONObject2 = jSONObjectD.getJSONObject("fileList");
                this.g = string;
                JSONObject jSONObjectA = e.a(jSONObject, jSONObject2);
                Iterator<String> itKeys = jSONObjectA.keys();
                while (itKeys.hasNext()) {
                    String next = itKeys.next();
                    try {
                        this.h.put(next, jSONObjectA.getString(next));
                    } catch (Throwable th) {
                        f.a(th);
                    }
                }
            } catch (Throwable th2) {
                f.c("LocalWebPayManager", "readContentFromConfigJson fileContent error");
                f.a(th2);
                com.alipay.sdk.m.m.a.a(this.b, com.alipay.sdk.m.m.b.l, "LocalWebPayManager.readContentFromConfigJsonError", th2);
            }
        }
    }

    public class a implements a.InterfaceC0032a {
        public final /* synthetic */ com.alipay.sdk.m.r.a a;

        public a(com.alipay.sdk.m.r.a aVar) {
            this.a = aVar;
        }

        @Override // com.alipay.sdk.m.s.a.InterfaceC0032a
        public void a(File file) {
            f.d("LocalWebPayManager", "checkAndUpdateLocalData downloadListener onSuccess");
            b.this.b(this.a);
            b.this.j = false;
        }

        @Override // com.alipay.sdk.m.s.a.InterfaceC0032a
        public void a(Throwable th) {
            f.a(th);
            b.this.j = false;
        }
    }

    public void a(com.alipay.sdk.m.w.a aVar) {
        if (this.b != null) {
            f.c(com.alipay.sdk.m.n.a.B, "LocalWebPayManager.init mBizContext not null");
            com.alipay.sdk.m.m.a.b(aVar, com.alipay.sdk.m.m.b.l, "LocalWebPayManager.init", "mBizContext not null");
            d();
        }
        this.b = aVar;
        String absolutePath = aVar.b().getFilesDir().getAbsolutePath();
        this.f324c = absolutePath + "/localWebPay";
        this.d = absolutePath + "/localWebPay/localWebFiles";
        this.e = absolutePath + "/localWebPay/localWebFiles/sdkConfig.json";
        this.f = absolutePath + "/localWebPay/localWebPayDownloadingFiles";
        this.h = new HashMap();
        boolean zB = b();
        f.b(com.alipay.sdk.m.n.a.B, "LocalWebPayManager init checkConfigFile=" + zB);
        if (zB) {
            g();
        }
    }

    public final void b(com.alipay.sdk.m.r.a aVar) {
        if (aVar == null) {
            return;
        }
        f.e("LocalWebPayManager", "unzipAndCheckSHA256 dataSHA256:" + aVar.a());
        try {
            File[] fileArrListFiles = new File(this.f).listFiles();
            File file = null;
            for (int i = 0; i < fileArrListFiles.length; i++) {
                if (fileArrListFiles[i].getName().endsWith(".zip")) {
                    file = fileArrListFiles[i];
                }
            }
            String strA = o.a(file);
            f.e("LocalWebPayManager", "unzipAndCheckSHA256 fileSha256:" + strA);
            if (TextUtils.equals(strA, aVar.a())) {
                f.e("LocalWebPayManager", "unzipAndCheckSHA256 unzip");
                p.a(file.getAbsolutePath(), this.f);
                File file2 = new File(this.d);
                File file3 = new File(this.f);
                if (file2.exists()) {
                    d.b(this.d);
                }
                f.e("LocalWebPayManager", "unzipAndCheckSHA256 resultReNameTo:" + file3.renameTo(file2));
            }
        } catch (Throwable th) {
            f.a(th);
            com.alipay.sdk.m.m.a.a(this.b, com.alipay.sdk.m.m.b.l, "LocalWebPayManager.unzipAndCheckSHA256Error", th);
        }
    }

    public void a(com.alipay.sdk.m.r.a aVar) {
        f.d("LocalWebPayManager", "h5LocalData :" + aVar);
        this.i = aVar;
    }

    public void a() {
        f.d("LocalWebPayManager", "checkAndUpdateLocalData isDownloading=" + this.j);
        com.alipay.sdk.m.r.a aVar = this.i;
        if (aVar != null && !this.j && ((TextUtils.equals(aVar.c(), a.C0030a.a) || TextUtils.equals(aVar.c(), a.C0030a.b)) && !TextUtils.isEmpty(aVar.b()))) {
            this.j = true;
            new Thread(new RunnableC0031b(aVar, new a(aVar))).start();
        } else {
            f.d("LocalWebPayManager", "checkAndUpdateLocalData return");
        }
    }

    public String b(String str) {
        String str2;
        if (c()) {
            String strA = a(str);
            if (TextUtils.isEmpty(this.h.get(strA))) {
                f.e("LocalWebPayManager", "getLocalFilePath get null, url：" + str);
                str2 = "";
            } else {
                str2 = this.d + "/" + this.h.get(strA);
            }
        } else {
            str2 = "";
        }
        f.b("LocalWebPayManager", "getLocalFilePath result:" + str2);
        return str2;
    }

    public final String a(String str) {
        int iIndexOf;
        return (TextUtils.isEmpty(str) || (iIndexOf = str.indexOf(63)) == -1) ? str : str.substring(0, iIndexOf);
    }
}
