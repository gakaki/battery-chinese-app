package com.taobao.sophix.d;

import android.app.Application;
import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.os.Build;
import android.text.TextUtils;
import android.util.Base64;
import anet.channel.strategy.dispatch.DispatchConstants;
import com.huawei.hms.actions.SearchIntents;
import com.huawei.hms.framework.common.ContainerUtils;
import com.mtxny.ibms.constant.URLConstant;
import com.taobao.sophix.SophixManager;
import com.taobao.sophix.b.b;
import com.taobao.sophix.c.c;
import com.taobao.sophix.e.d;
import com.taobao.sophix.e.f;
import com.taobao.sophix.e.i;
import com.taobao.sophix.e.k;
import com.taobao.sophix.listener.PatchLoadStatusListener;
import com.xiaomi.mipush.sdk.Constants;
import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.URLEncoder;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicBoolean;
import org.android.agoo.message.MessageService;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: Sophix */
/* JADX INFO: loaded from: classes2.dex */
public class a implements com.taobao.sophix.c.a {
    private String a;
    private String b;
    private String c;
    private String d;
    private String e;
    private String f;
    private String g;
    private List<String> h;
    private long j;
    private String k;
    private volatile boolean i = true;
    private AtomicBoolean l = new AtomicBoolean(false);

    public synchronized void a(String str, String str2) {
        if (TextUtils.isEmpty(str2)) {
            throw new RuntimeException("app version is null");
        }
        if (!this.l.get()) {
            d.c("NetworkManager", "init", "appVersion", str2);
            this.a = str2;
            File file = new File(str, "download");
            if (!file.exists()) {
                file.mkdirs();
            } else if (f.a(b.b)) {
                com.taobao.sophix.e.b.a(file);
            }
            this.g = new File(file, "sophix-patch.jar").getAbsolutePath();
            try {
                ApplicationInfo applicationInfo = b.b.getPackageManager().getApplicationInfo(b.b.getBaseContext().getPackageName(), 128);
                if (TextUtils.isEmpty(this.b)) {
                    this.b = String.valueOf(applicationInfo.metaData.get("com.taobao.android.hotfix.IDSECRET"));
                }
                if (TextUtils.isEmpty(this.c)) {
                    this.c = String.valueOf(applicationInfo.metaData.get("com.taobao.android.hotfix.APPSECRET"));
                }
                if (TextUtils.isEmpty(this.d)) {
                    this.d = String.valueOf(applicationInfo.metaData.get("com.taobao.android.hotfix.RSASECRET"));
                }
            } catch (Throwable th) {
                d.a("NetworkManager", "init", th, new Object[0]);
            }
            b();
            this.l.set(true);
        }
    }

    public void a(String str, String str2, String str3) {
        this.b = str;
        this.c = str2;
        this.d = str3;
    }

    public synchronized String a(String str, c cVar, PatchLoadStatusListener patchLoadStatusListener) {
        if (!this.l.get()) {
            d.d("NetworkManager", "query fail as not init", new Object[0]);
            return null;
        }
        if (TextUtils.isEmpty(this.b)) {
            d.d("NetworkManager", "query fail as appId is empty", new Object[0]);
            return null;
        }
        if (com.taobao.sophix.d.a.a.c && (TextUtils.isEmpty(this.c) || TextUtils.isEmpty(this.d))) {
            d.d("NetworkManager", "query fail as appSecret/rsaSecret is empty", new Object[0]);
            return null;
        }
        if (TextUtils.isEmpty(str) && cVar == null) {
            d.d("NetworkManager", "query fail as param is empty", new Object[0]);
            return null;
        }
        a();
        if (TextUtils.isEmpty(this.f)) {
            d.d("NetworkManager", "query fail as can't get device id", new Object[0]);
            return null;
        }
        if (this.j != 0 && System.currentTimeMillis() - this.j <= 3000) {
            d.d("NetworkManager", "query fail as two consecutive query should not short than 3s", new Object[0]);
            return null;
        }
        this.j = System.currentTimeMillis();
        if (com.taobao.sophix.d.a.a.c) {
            c();
        }
        try {
            d.c("NetworkManager", "query start", new Object[0]);
            long jCurrentTimeMillis = System.currentTimeMillis();
            com.taobao.sophix.d.b.a aVarA = a(str, cVar);
            d.b("NetworkManager", SearchIntents.EXTRA_QUERY, "get remote patch", aVarA);
            if (cVar.d != -1 && aVarA.b <= cVar.d) {
                throw new com.taobao.sophix.a.b(7, "patch version is smaller than current");
            }
            if (cVar.d != -1) {
                cVar.d = aVarA.b;
            }
            String strA = a(aVarA, new File(this.g).getParentFile().getAbsolutePath());
            d.b("NetworkManager", SearchIntents.EXTRA_QUERY, "local server decrypt patch", strA);
            if (!com.taobao.sophix.e.a.a(strA, this.g, aVarA.c, this.d) || !new File(this.g).exists()) {
                throw new com.taobao.sophix.a.b(11, "server decrypt fail");
            }
            d.c("NetworkManager", SearchIntents.EXTRA_QUERY, "download success");
            patchLoadStatusListener.onLoad(0, 9, "download success", aVarA.b);
            i.b((Context) b.b, "hpatch_clear", false);
            File file = new File(this.g);
            cVar.c = MessageService.MSG_DB_COMPLETE;
            cVar.g = file.length();
            cVar.e = System.currentTimeMillis() - jCurrentTimeMillis;
            a(cVar);
            return new File(this.g).exists() ? this.g : null;
        } catch (com.taobao.sophix.a.b e) {
            patchLoadStatusListener.onLoad(0, e.a(), e.getMessage(), cVar.d);
            if (e.a() == 6) {
                d.c("NetworkManager", SearchIntents.EXTRA_QUERY, e.getMessage());
            } else if (e.a() == 18) {
                d.d("NetworkManager", SearchIntents.EXTRA_QUERY, e.getMessage());
                i.b((Context) b.b, "hpatch_clear", true);
            } else {
                d.b("NetworkManager", "query fail", e, "code", Integer.valueOf(e.a()), "msg", e.getMessage());
                cVar.c = "101";
                cVar.i = e.a();
                a(cVar);
            }
            return null;
        } catch (Throwable th) {
            patchLoadStatusListener.onLoad(0, 31, th.getMessage(), cVar.d);
            cVar.c = "101";
            cVar.i = 31;
            a(cVar);
            return null;
        }
    }

    private void a() {
        try {
            String strEncode = URLEncoder.encode((String) b.b.getClassLoader().loadClass("com.ta.utdid2.device.UTDevice").getDeclaredMethod("getUtdid", Context.class).invoke(null, b.b.getBaseContext()), "UTF-8");
            String str = this.f;
            if (str != null) {
                if (strEncode.equals(str)) {
                    return;
                }
                d.e("NetworkManager", "device id changed! " + strEncode + " " + this.f, new Object[0]);
                return;
            }
            i.b(b.b, "SP_SOPHIX_DEVICE_ID", strEncode);
            this.f = strEncode;
        } catch (Throwable th) {
            d.a("NetworkManager", "initDeviceId", th, new Object[0]);
            throw new RuntimeException("fail to include utdid");
        }
    }

    private void b() {
        this.e = "osversion" + ContainerUtils.KEY_VALUE_DELIMITER + Build.VERSION.RELEASE + Constants.ACCEPT_TIME_SEPARATOR_SP + "manufacturer" + ContainerUtils.KEY_VALUE_DELIMITER + Build.MANUFACTURER + Constants.ACCEPT_TIME_SEPARATOR_SP + "brand" + ContainerUtils.KEY_VALUE_DELIMITER + Build.BRAND + Constants.ACCEPT_TIME_SEPARATOR_SP + com.taobao.accs.common.Constants.KEY_MODEL + ContainerUtils.KEY_VALUE_DELIMITER + Build.MODEL + Constants.ACCEPT_TIME_SEPARATOR_SP + "os" + ContainerUtils.KEY_VALUE_DELIMITER + DispatchConstants.ANDROID;
        this.f = i.a(b.b, "SP_SOPHIX_DEVICE_ID", (String) null);
    }

    @Override // com.taobao.sophix.c.a
    public void a(c cVar) {
        if (this.l.get()) {
            d.a("NetworkManager", "commit", cVar);
            if (!this.i || !f.a(b.b) || cVar == null || TextUtils.isEmpty(cVar.c) || cVar.d == -1) {
                return;
            }
            if (TextUtils.isEmpty(this.f)) {
                d.d("NetworkManager", "commit", "device id is empty");
            } else {
                final c cVar2 = new c(cVar);
                k.a(new Runnable() { // from class: com.taobao.sophix.d.a.1
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            com.taobao.sophix.d.a.b bVar = new com.taobao.sophix.d.a.b();
                            a.this.a(bVar, (String) null, cVar2);
                            bVar.a();
                            d.a("NetworkManager", "commit success", Integer.valueOf(bVar.b()));
                        } catch (Throwable th) {
                            d.a("NetworkManager", "commit fail", th, new Object[0]);
                        }
                    }
                }, "301".equals(cVar2.c) ? 0L : 3000L);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:139:0x023a  */
    /* JADX WARN: Removed duplicated region for block: B:157:0x0207 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:170:0x0237 A[SYNTHETIC] */
    /* JADX WARN: Type inference failed for: r11v2 */
    /* JADX WARN: Type inference failed for: r11v27 */
    /* JADX WARN: Type inference failed for: r11v28 */
    /* JADX WARN: Type inference failed for: r11v29 */
    /* JADX WARN: Type inference failed for: r11v3 */
    /* JADX WARN: Type inference failed for: r11v30 */
    /* JADX WARN: Type inference failed for: r11v31 */
    /* JADX WARN: Type inference failed for: r11v4 */
    /* JADX WARN: Type inference failed for: r11v6 */
    /* JADX WARN: Type inference failed for: r11v7 */
    /* JADX WARN: Type inference failed for: r11v8, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r11v9, types: [java.io.Closeable, java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r12v1 */
    /* JADX WARN: Type inference failed for: r12v11, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r12v12 */
    /* JADX WARN: Type inference failed for: r12v14 */
    /* JADX WARN: Type inference failed for: r12v15 */
    /* JADX WARN: Type inference failed for: r12v16 */
    /* JADX WARN: Type inference failed for: r12v17 */
    /* JADX WARN: Type inference failed for: r12v18 */
    /* JADX WARN: Type inference failed for: r12v19 */
    /* JADX WARN: Type inference failed for: r12v2 */
    /* JADX WARN: Type inference failed for: r12v20 */
    /* JADX WARN: Type inference failed for: r12v3 */
    /* JADX WARN: Type inference failed for: r12v4 */
    /* JADX WARN: Type inference failed for: r12v6 */
    /* JADX WARN: Type inference failed for: r12v7, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r12v8, types: [java.io.BufferedInputStream, java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r13v1 */
    /* JADX WARN: Type inference failed for: r13v10 */
    /* JADX WARN: Type inference failed for: r13v16 */
    /* JADX WARN: Type inference failed for: r13v2 */
    /* JADX WARN: Type inference failed for: r13v20 */
    /* JADX WARN: Type inference failed for: r13v21 */
    /* JADX WARN: Type inference failed for: r13v22 */
    /* JADX WARN: Type inference failed for: r13v23 */
    /* JADX WARN: Type inference failed for: r13v24 */
    /* JADX WARN: Type inference failed for: r13v3 */
    /* JADX WARN: Type inference failed for: r13v4 */
    /* JADX WARN: Type inference failed for: r13v6, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r13v7, types: [java.io.ByteArrayOutputStream, java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r13v9 */
    /* JADX WARN: Type inference failed for: r8v0 */
    /* JADX WARN: Type inference failed for: r8v1, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r8v5 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private com.taobao.sophix.d.b.a a(java.lang.String r19, com.taobao.sophix.c.c r20) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 594
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.taobao.sophix.d.a.a(java.lang.String, com.taobao.sophix.c.c):com.taobao.sophix.d.b.a");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(com.taobao.sophix.d.a.c cVar, String str, c cVar2) {
        String strB;
        if (!TextUtils.isEmpty(str)) {
            d.b("NetworkManager", "openConnection", "cdn reqUrl", str);
            cVar.a(str);
            cVar.a("x-hotfix-os", DispatchConstants.ANDROID);
            cVar.a("x-hotfix-sdk-version", SophixManager.VERSION);
            return;
        }
        StringBuilder sb = new StringBuilder();
        if (TextUtils.isEmpty(cVar2.c)) {
            sb.append("/u/");
            sb.append(this.b);
            sb.append(File.separator);
            sb.append(this.f);
            sb.append(File.separator);
        } else {
            sb.append("/r/");
            sb.append(this.b);
            sb.append(File.separator);
            sb.append(this.f);
            sb.append(File.separator);
            sb.append(cVar2.c);
            sb.append(File.separator);
        }
        sb.append(this.a);
        sb.append(File.separator);
        sb.append(cVar2.d);
        sb.append(File.separator);
        String str2 = com.taobao.sophix.d.a.a.b + com.taobao.sophix.d.a.a.a + ((CharSequence) sb);
        d.b("NetworkManager", "openConnection", "auth reqUrl", str2);
        cVar.a(str2);
        cVar.a("x-hotfix-os", DispatchConstants.ANDROID);
        cVar.a("x-hotfix-sdk-version", SophixManager.VERSION);
        cVar.a("x-hotfix-info", this.e);
        if (TextUtils.isEmpty(this.k)) {
            this.k = new SimpleDateFormat("yyyyMMdd", Locale.getDefault()).format(new Date());
        }
        cVar.a("x-hotfix-token", com.taobao.sophix.e.c.a(sb.toString() + this.k, this.c));
        if (TextUtils.isEmpty(cVar2.c)) {
            strB = "cdate=" + this.k;
        } else {
            strB = cVar2.b();
            if (cVar2.i != -9999) {
                cVar.a("x-hotfix-error", String.valueOf(cVar2.i));
            }
        }
        cVar.a("x-hotfix-request-id", cVar2.a);
        cVar.a("x-hotfix-ext", strB);
        try {
            cVar.a("x-hotfix-env", new C0087a().a());
        } catch (Exception e) {
            d.b("NetworkManager", e.getMessage(), e);
        }
    }

    private String a(com.taobao.sophix.d.b.a aVar, String str) throws Throwable {
        BufferedInputStream bufferedInputStream;
        FileOutputStream fileOutputStream;
        InputStream inputStreamD;
        com.taobao.sophix.d.a.b bVar = null;
        inputStream = null;
        InputStream inputStream = null;
        bVar = null;
        try {
            try {
                com.taobao.sophix.d.a.b bVar2 = new com.taobao.sophix.d.a.b();
                try {
                    try {
                        bVar2.a(aVar.a);
                        bVar2.a();
                        int iB = bVar2.b();
                        if (iB != 200) {
                            throw new com.taobao.sophix.a.b(iB, "download fail as response code");
                        }
                        File file = new File(str, a(aVar.a, aVar.b));
                        try {
                            inputStreamD = bVar2.d();
                            try {
                                bufferedInputStream = new BufferedInputStream(inputStreamD);
                                try {
                                    if (file.exists()) {
                                        file.delete();
                                    }
                                    fileOutputStream = new FileOutputStream(file);
                                } catch (IOException e) {
                                    e = e;
                                    fileOutputStream = null;
                                } catch (Throwable th) {
                                    th = th;
                                    fileOutputStream = null;
                                }
                            } catch (IOException e2) {
                                e = e2;
                                bufferedInputStream = null;
                                fileOutputStream = null;
                            } catch (Throwable th2) {
                                th = th2;
                                bufferedInputStream = null;
                                fileOutputStream = null;
                            }
                        } catch (IOException e3) {
                            e = e3;
                            bufferedInputStream = null;
                            fileOutputStream = null;
                        } catch (Throwable th3) {
                            th = th3;
                            bufferedInputStream = null;
                            fileOutputStream = null;
                        }
                        try {
                            byte[] bArr = new byte[8192];
                            while (true) {
                                int i = bufferedInputStream.read(bArr);
                                if (i == -1) {
                                    break;
                                }
                                fileOutputStream.write(bArr, 0, i);
                            }
                            com.taobao.sophix.e.b.a(inputStreamD);
                            com.taobao.sophix.e.b.a(bufferedInputStream);
                            com.taobao.sophix.e.b.a(fileOutputStream);
                            if (com.taobao.sophix.d.a.a.c) {
                                String strA = com.taobao.sophix.e.c.a(file, this.c);
                                String str2 = aVar.d;
                                if (!TextUtils.isEmpty(str2) && !str2.equals(strA)) {
                                    throw new com.taobao.sophix.a.b(10, "download broken");
                                }
                            }
                            String absolutePath = file.getAbsolutePath();
                            bVar2.e();
                            return absolutePath;
                        } catch (IOException e4) {
                            e = e4;
                            inputStream = inputStreamD;
                            try {
                                throw new com.taobao.sophix.a.b(52, e);
                            } catch (Throwable th4) {
                                th = th4;
                                com.taobao.sophix.e.b.a(inputStream);
                                com.taobao.sophix.e.b.a(bufferedInputStream);
                                com.taobao.sophix.e.b.a(fileOutputStream);
                                throw th;
                            }
                        } catch (Throwable th5) {
                            th = th5;
                            inputStream = inputStreamD;
                            com.taobao.sophix.e.b.a(inputStream);
                            com.taobao.sophix.e.b.a(bufferedInputStream);
                            com.taobao.sophix.e.b.a(fileOutputStream);
                            throw th;
                        }
                    } catch (IOException e5) {
                        e = e5;
                        bVar = bVar2;
                        throw new com.taobao.sophix.a.b(51, e);
                    }
                } catch (Throwable th6) {
                    th = th6;
                    bVar = bVar2;
                    if (bVar != null) {
                        bVar.e();
                    }
                    throw th;
                }
            } catch (Throwable th7) {
                th = th7;
            }
        } catch (IOException e6) {
            e = e6;
        }
    }

    private String a(String str, int i) {
        String strSubstring = str.substring(str.lastIndexOf(URLConstant.sp) + 1);
        String[] strArrSplit = strSubstring.split("\\.");
        if (strArrSplit != null && strArrSplit.length >= 2) {
            return strArrSplit[0] + "_" + i + "." + strArrSplit[1];
        }
        return strSubstring + "_" + i + ".patch";
    }

    private void c() {
        try {
            b.b.getClassLoader().loadClass("com.ta.utdid2.device.SophixInvoker").getDeclaredMethod("invokeAlicloudReport", Application.class).invoke(null, b.b);
        } catch (Exception e) {
            d.a("NetworkManager", "reportDailyActive fail to invoke ams reporter", e, new Object[0]);
            throw new RuntimeException("may not keep com.ta.utdid2.device");
        }
    }

    public void a(List<String> list) {
        this.h = list;
    }

    /* JADX INFO: renamed from: com.taobao.sophix.d.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: Sophix */
    private final class C0087a {
        private C0087a() {
        }

        public String a() {
            try {
                JSONObject jSONObject = new JSONObject();
                JSONArray jSONArray = new JSONArray();
                Iterator it = a.this.h.iterator();
                while (it.hasNext()) {
                    jSONArray.put((String) it.next());
                }
                jSONObject.put("tags", jSONArray);
                com.taobao.sophix.d.c.a.a().a(b.b);
                jSONObject.put("network", com.taobao.sophix.d.c.a.a().d());
                jSONObject.put("carrier", com.taobao.sophix.d.c.a.a().b());
                jSONObject.put("stable", b.f ? "1" : MessageService.MSG_DB_READY_REPORT);
                String str = new String(Base64.encode(jSONObject.toString().getBytes(), 2));
                d.b("NetworkManager", "[EnvHeaderBuilder] encode: " + str, new Object[0]);
                return str;
            } catch (Exception e) {
                e.printStackTrace();
                return "";
            }
        }
    }
}
