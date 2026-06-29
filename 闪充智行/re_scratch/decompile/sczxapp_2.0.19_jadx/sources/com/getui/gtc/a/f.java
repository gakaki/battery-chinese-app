package com.getui.gtc.a;

import android.os.Build;
import android.text.TextUtils;
import com.g.gysdk.a.z$$ExternalSyntheticApiModelOutline0;
import com.getui.gtc.base.GtcProvider;
import com.getui.gtc.base.util.CommonUtil;
import com.getui.gtc.e.c;
import java.io.File;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.attribute.BasicFileAttributes;
import java.text.SimpleDateFormat;
import java.util.Arrays;
import java.util.Date;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class f implements b {
    private String a;
    private boolean b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private long f480c = 86400000;
    private String[] d = {"com.huawei.appmarket", "com.bbk.launcher2", "net.oneplus.launcher", "com.android.deskclock", "com.heytap.market", "com.oppo.market"};
    private String[] e = {"com.tencent.mm", "com.tencent.mobileqq", "com.eg.android.AlipayGphone", "com.jingdong.app.mall", "com.ss.android.article.news", "com.taobao.taobao", "com.tmall.wireless", "com.sankuai.meituan", "com.xunmeng.pinduoduo", "com.ss.android.ugc.aweme"};

    private String a() {
        try {
            StringBuilder sb = new StringBuilder();
            for (String str : this.d) {
                try {
                    sb.append(str + "#,");
                } catch (Throwable unused) {
                    com.getui.gtc.i.c.a.b(str + " not found");
                }
            }
            if (sb.toString().endsWith(",")) {
                sb.deleteCharAt(sb.length() - 1);
            }
            return sb.toString();
        } catch (Throwable th) {
            com.getui.gtc.i.c.a.b(th);
            return "";
        }
    }

    private String b() {
        File parentFile;
        if (Build.VERSION.SDK_INT < 26) {
            com.getui.gtc.i.c.a.a("type304 get hot info failed, api<26");
            return "";
        }
        StringBuilder sb = new StringBuilder();
        try {
            File externalCacheDir = GtcProvider.context().getExternalCacheDir();
            File parentFile2 = (externalCacheDir == null || (parentFile = externalCacheDir.getParentFile()) == null) ? null : parentFile.getParentFile();
            if (parentFile2 == null) {
                return "";
            }
            for (String str : this.e) {
                try {
                    BasicFileAttributes attributes = Files.readAttributes(new File(parentFile2, str).toPath(), (Class<BasicFileAttributes>) z$$ExternalSyntheticApiModelOutline0.m598m$2(), new LinkOption[0]);
                    sb.append(str + "#0#" + attributes.creationTime().toMillis() + "#" + attributes.lastAccessTime().toMillis());
                    sb.append(",");
                } catch (Throwable th) {
                    com.getui.gtc.i.c.a.b(th);
                }
            }
            if (sb.toString().endsWith(",")) {
                sb.deleteCharAt(sb.length() - 1);
            }
        } catch (Throwable th2) {
            com.getui.gtc.i.c.a.b(th2);
        }
        return sb.toString();
    }

    @Override // java.lang.Runnable
    public final void run() {
        String str;
        try {
            Map<String, String> mapA = com.getui.gtc.f.c.a(43200000L, (com.getui.gtc.f.e) null);
            if (mapA != null && mapA.size() > 0) {
                try {
                    String str2 = mapA.get("sdk.gtc.type304.enable");
                    if (str2 != null) {
                        this.b = Boolean.parseBoolean(str2);
                    }
                } catch (Exception e) {
                    com.getui.gtc.i.c.a.b(e);
                }
                try {
                    String str3 = mapA.get("sdk.gtc.type304.interval");
                    if (str3 != null) {
                        this.f480c = Long.parseLong(str3) * 1000;
                    }
                } catch (Exception e2) {
                    com.getui.gtc.i.c.a.b(e2);
                }
                try {
                    String str4 = mapA.get("sdk.gtc.type304.sys_al");
                    if (!TextUtils.isEmpty(str4) && !"none".equalsIgnoreCase(str4)) {
                        String[] strArrSplit = str4.split(",");
                        if (strArrSplit.length > 0) {
                            this.d = strArrSplit;
                            com.getui.gtc.i.c.a.a("type304 dyc sysApp:" + Arrays.toString(strArrSplit));
                        }
                    }
                } catch (Exception e3) {
                    com.getui.gtc.i.c.a.b(e3);
                }
                try {
                    String str5 = mapA.get("sdk.gtc.type304.hot_al");
                    if (!TextUtils.isEmpty(str5) && !"none".equalsIgnoreCase(str5)) {
                        String[] strArrSplit2 = str5.split(",");
                        if (strArrSplit2.length > 0) {
                            this.e = strArrSplit2;
                            com.getui.gtc.i.c.a.a("type304 dyc hotApp:" + Arrays.toString(strArrSplit2));
                        }
                    }
                } catch (Exception e4) {
                    com.getui.gtc.i.c.a.b(e4);
                }
            }
            if (!this.b) {
                str = "type 304 is not enabled";
            } else {
                if (!CommonUtil.isAppDebugEnable()) {
                    if (System.currentTimeMillis() - c.a.a.a.l < this.f480c) {
                        return;
                    }
                    SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.CHINA);
                    String str6 = a.a(simpleDateFormat.format(new Date())) + "|" + a.a(com.getui.gtc.c.b.d) + "|" + a.a(com.getui.gtc.c.b.a) + "|android|" + GtcProvider.context().getPackageName() + "|GTC-3.2.16.7|" + a() + "|" + b();
                    this.a = str6;
                    try {
                        com.getui.gtc.h.a.a(str6, 304);
                        com.getui.gtc.e.d dVar = c.a.a.a;
                        long jCurrentTimeMillis = System.currentTimeMillis();
                        if (dVar.a(16, jCurrentTimeMillis)) {
                            dVar.l = jCurrentTimeMillis;
                            return;
                        }
                        return;
                    } catch (Exception e5) {
                        com.getui.gtc.i.c.a.c("type 304 report error: " + e5.toString());
                        return;
                    }
                }
                str = "type 304 is debug, disallow";
            }
            com.getui.gtc.i.c.a.b(str);
        } catch (Throwable th) {
            com.getui.gtc.i.c.a.a("type 304", th);
        }
    }
}
