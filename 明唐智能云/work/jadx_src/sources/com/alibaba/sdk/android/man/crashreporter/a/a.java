package com.alibaba.sdk.android.man.crashreporter.a;

import android.content.Context;
import android.os.Looper;
import com.alibaba.sdk.android.man.crashreporter.MotuCrashReporter;
import com.alibaba.sdk.android.man.crashreporter.ReporterConfigure;
import com.alibaba.sdk.android.man.crashreporter.c;
import com.alibaba.sdk.android.man.crashreporter.e.e;
import com.alibaba.sdk.android.man.crashreporter.e.i;
import com.alibaba.sdk.android.man.crashreporter.global.BaseDataContent;
import com.alibaba.sdk.android.man.crashreporter.global.CrashReportDataForSave;
import com.google.zxing.common.StringUtils;
import com.mtxny.ibms.constant.URLConstant;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class a implements b {
    private static int k = 0;
    private static int l = 0;
    private static int m = 10;
    private static int n = 10;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private com.alibaba.sdk.android.man.crashreporter.a.a.b f234a = null;
    private Context a = null;

    /* JADX INFO: renamed from: m, reason: collision with other field name */
    private String f237m = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Map<String, String> f236a = null;

    /* JADX INFO: renamed from: n, reason: collision with other field name */
    private String f238n = null;
    private String o = null;
    private String p = "";
    private c environment = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private com.alibaba.sdk.android.man.crashreporter.d.c f235a = null;
    private com.alibaba.sdk.android.man.crashreporter.d.c b = null;

    private String a() {
        return null;
    }

    @Override // com.alibaba.sdk.android.man.crashreporter.a.b
    public boolean a(Context context, ReporterConfigure reporterConfigure, c cVar, com.alibaba.sdk.android.man.crashreporter.d.c cVar2, com.alibaba.sdk.android.man.crashreporter.d.c cVar3) {
        try {
            if (context != null) {
                if (this.f234a == null) {
                    this.f234a = new com.alibaba.sdk.android.man.crashreporter.a.a.a();
                }
                this.a = context;
                this.f234a.a(reporterConfigure, context, cVar3, this);
                this.environment = cVar;
                this.f235a = cVar3;
                this.b = cVar2;
                return true;
            }
            com.alibaba.sdk.android.man.crashreporter.b.a.h("init builder failure!");
            return false;
        } catch (Exception e) {
            com.alibaba.sdk.android.man.crashreporter.b.a.d("init builder err!", e);
            return false;
        }
    }

    @Override // com.alibaba.sdk.android.man.crashreporter.a.b
    public synchronized Map<com.alibaba.sdk.android.man.crashreporter.global.a, String> a(int i, int i2, int i3, int i4) {
        try {
            ReporterConfigure configure = MotuCrashReporter.getInstance().getConfigure();
            k = i;
            l = i2;
            m = i3;
            n = i4;
            a(configure, i, i2, i3, i4);
            if (this.f234a == null) {
                this.f234a = new com.alibaba.sdk.android.man.crashreporter.a.a.a();
            }
            if (this.f234a == null || this.environment == null || this.f235a == null) {
                return null;
            }
            Map<com.alibaba.sdk.android.man.crashreporter.global.a, String> mapMo125b = this.f234a.mo125b();
            a((com.alibaba.sdk.android.man.crashreporter.a.c.a.a) null);
            mapMo125b.put(com.alibaba.sdk.android.man.crashreporter.global.a.IMSI, com.alibaba.sdk.android.man.crashreporter.e.a.f(this.a));
            mapMo125b.put(com.alibaba.sdk.android.man.crashreporter.global.a.IMEI, com.alibaba.sdk.android.man.crashreporter.e.a.e(this.a));
            mapMo125b.put(com.alibaba.sdk.android.man.crashreporter.global.a.APP_KEY, this.environment.appKey);
            mapMo125b.put(com.alibaba.sdk.android.man.crashreporter.global.a.APP_VERSION, this.environment.appVersion);
            mapMo125b.put(com.alibaba.sdk.android.man.crashreporter.global.a.CHANNEL, this.environment.channel);
            mapMo125b.put(com.alibaba.sdk.android.man.crashreporter.global.a.USER_NICK, this.environment.userNick);
            mapMo125b.put(com.alibaba.sdk.android.man.crashreporter.global.a.IS_BACKGROUD, this.f234a.b());
            return mapMo125b;
        } catch (Exception e) {
            com.alibaba.sdk.android.man.crashreporter.b.a.d("get internal Data failed", e);
            return null;
        }
    }

    @Override // com.alibaba.sdk.android.man.crashreporter.a.b
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public Map<String, String> mo124a() {
        com.alibaba.sdk.android.man.crashreporter.a.a.b bVar = this.f234a;
        if (bVar != null) {
            return bVar.a();
        }
        return null;
    }

    public synchronized boolean a(ReporterConfigure reporterConfigure) {
        return false;
    }

    private void a(ReporterConfigure reporterConfigure, int i, int i2, int i3, int i4) {
        if (reporterConfigure != null) {
            reporterConfigure.enableMaxThreadNumber = i;
            reporterConfigure.enableMaxThreadStackTraceNumber = i2;
            reporterConfigure.enableSysLogcatMaxCount = i3;
            reporterConfigure.enableSysLogcatLinkMaxCount = i4;
        }
    }

    private String a(ReporterConfigure reporterConfigure, com.alibaba.sdk.android.man.crashreporter.a.b.a aVar, com.alibaba.sdk.android.man.crashreporter.a.b.b bVar) {
        return (reporterConfigure == null || !reporterConfigure.enableDumpAllThread) ? "" : bVar.a(aVar.c());
    }

    private String a(com.alibaba.sdk.android.man.crashreporter.a.b.a aVar, com.alibaba.sdk.android.man.crashreporter.a.b.b bVar) {
        return bVar.a(com.alibaba.sdk.android.man.crashreporter.a.b.a.d());
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    private boolean m121a() {
        return Thread.currentThread() == Looper.getMainLooper().getThread();
    }

    private void a(com.alibaba.sdk.android.man.crashreporter.a.c.a.a aVar) {
        try {
            if (this.environment == null) {
                return;
            }
            if (this.environment.userNick == null || this.environment.userNick.length() <= 0) {
                com.alibaba.sdk.android.man.crashreporter.b.a.e("user nick is null or length <= 0!");
                this.environment.userNick = this.f235a.h();
            }
            if (this.environment.appKey == null) {
                com.alibaba.sdk.android.man.crashreporter.b.a.e("use taobao default appKey,because your appKey is null!");
                this.environment.appKey = this.environment.k;
            }
            if (this.environment.appVersion == null) {
                com.alibaba.sdk.android.man.crashreporter.b.a.e("use taobao app base or default Version,because your appVersion is null!");
                String strD = com.alibaba.sdk.android.man.crashreporter.a.d.a.d(this.a);
                if (strD != null) {
                    this.environment.appVersion = strD;
                } else {
                    this.environment.appVersion = this.environment.l;
                }
            }
            if (aVar != null) {
                aVar.c.put("sdkname", "MOTU");
                aVar.c.put("sdkVersion", "2.0.0");
                aVar.c.put("platform", "ANDROID");
                aVar.c.put("launchedTime", Long.valueOf(this.environment.startupTime));
                aVar.c.put("channel", this.environment.channel);
                aVar.c.put("user", this.environment.userNick);
                aVar.c.put("appKey", this.environment.appKey);
                aVar.c.put("appVersion", this.environment.appVersion);
            }
        } catch (Exception e) {
            com.alibaba.sdk.android.man.crashreporter.b.a.d("set base info failure", e);
        }
    }

    private void a(CrashReportDataForSave crashReportDataForSave) {
        try {
            String strI = this.b.i();
            String strA = this.b.a(crashReportDataForSave.triggeredTime.longValue());
            crashReportDataForSave.path = String.format("%s/%s%s", strI, strA, this.b.j());
            crashReportDataForSave.fileName = strA;
        } catch (Exception e) {
            com.alibaba.sdk.android.man.crashreporter.b.a.d("set crash report file path err", e);
        }
    }

    private String a(com.alibaba.sdk.android.man.crashreporter.a.c.a.a aVar, ReporterConfigure reporterConfigure) {
        try {
            byte[] bArrA = new com.alibaba.sdk.android.man.crashreporter.a.c.b().a(aVar, this.a, a(reporterConfigure.enableMaxThreadNumber, reporterConfigure.enableMaxThreadStackTraceNumber, reporterConfigure.enableSysLogcatMaxCount, reporterConfigure.enableSysLogcatLinkMaxCount));
            if (bArrA == null) {
                com.alibaba.sdk.android.man.crashreporter.b.a.e("reporter build failure!");
            }
            return com.alibaba.sdk.android.man.crashreporter.e.b.b(bArrA);
        } catch (Exception e) {
            com.alibaba.sdk.android.man.crashreporter.b.a.d("reporter build err!", e);
            return null;
        }
    }

    @Override // com.alibaba.sdk.android.man.crashreporter.a.b
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public String mo123a(String str) {
        if (str == null) {
            return "";
        }
        String str2 = null;
        try {
            File file = new File(str);
            if (file.exists() && file.isFile()) {
                FileInputStream fileInputStream = new FileInputStream(file);
                byte[] bArr = new byte[fileInputStream.available()];
                fileInputStream.read(bArr);
                str2 = new String(bArr, StringUtils.GB2312);
                e.i(str);
            }
            return str2 != null ? str2 : "";
        } catch (FileNotFoundException e) {
            com.alibaba.sdk.android.man.crashreporter.b.a.d("native file not found err!", e);
            return "";
        } catch (Exception e2) {
            com.alibaba.sdk.android.man.crashreporter.b.a.d("get native stack trace err!", e2);
            return "";
        }
    }

    private String a(ReporterConfigure reporterConfigure, CrashReportDataForSave crashReportDataForSave) {
        String strB;
        BaseDataContent baseDataContentA;
        try {
            HashMap map = new HashMap();
            com.alibaba.sdk.android.man.crashreporter.a.d.a.a(map, this.a);
            if (this.f234a != null) {
                String strB2 = this.f234a.b();
                if (strB2 == null) {
                    strB2 = "no status info";
                }
                map.put("appStatus", strB2);
            }
            crashReportDataForSave.times = Integer.valueOf((!reporterConfigure.enableDeduplication || (baseDataContentA = this.f235a.a()) == null) ? 1 : baseDataContentA.times.intValue());
            if (crashReportDataForSave.times != null) {
                if (crashReportDataForSave.times.intValue() > 1) {
                    map.put("ts", String.format("%s", Integer.valueOf(crashReportDataForSave.times.intValue() - 1)));
                } else {
                    map.put("ts", "1");
                }
            }
            String strB3 = com.alibaba.sdk.android.man.crashreporter.a.c.a.b(map);
            strB = strB3 != null ? com.alibaba.sdk.android.man.crashreporter.e.b.b(strB3.getBytes()) : null;
        } catch (Exception e) {
            com.alibaba.sdk.android.man.crashreporter.b.a.d("getMetaData err!", e);
        }
        if (strB != null) {
            return strB;
        }
        return null;
    }

    @Override // com.alibaba.sdk.android.man.crashreporter.a.b
    public void a(Map map, String str, String str2, String str3) {
        this.f236a = map;
        this.f238n = str;
        this.o = str2;
        this.p = str3;
    }

    @Override // com.alibaba.sdk.android.man.crashreporter.a.b
    public CrashReportDataForSave a(String str, String str2, String str3, Map map) {
        try {
            ReporterConfigure configure = MotuCrashReporter.getInstance().getConfigure();
            k = 0;
            l = 0;
            m = 400;
            n = 200;
            a(configure, 0, 0, 400, 200);
            com.alibaba.sdk.android.man.crashreporter.a.b.a aVarA = com.alibaba.sdk.android.man.crashreporter.a.b.a.a("", false);
            com.alibaba.sdk.android.man.crashreporter.a.b.b bVar = new com.alibaba.sdk.android.man.crashreporter.a.b.b();
            String strA = a(configure, aVarA, bVar);
            String strA2 = a(aVarA, bVar);
            com.alibaba.sdk.android.man.crashreporter.a.c.a.a aVar = new com.alibaba.sdk.android.man.crashreporter.a.c.a.a();
            CrashReportDataForSave crashReportDataForSave = new CrashReportDataForSave();
            crashReportDataForSave.triggeredTime = Long.valueOf(System.currentTimeMillis());
            crashReportDataForSave.toUTCrashMsg = str3;
            crashReportDataForSave.hashCode = String.format("%s", Integer.valueOf(i.a(str2)));
            crashReportDataForSave.type = 0;
            a(crashReportDataForSave);
            a(aVar);
            CrashReportDataForSave crashReportDataForSaveA = a(crashReportDataForSave.type.intValue(), configure, crashReportDataForSave.hashCode, crashReportDataForSave.path, this.environment.userNick);
            if (crashReportDataForSaveA != null) {
                return crashReportDataForSaveA;
            }
            aVar.c.put("triggeredTime", crashReportDataForSave.triggeredTime);
            aVar.c.put("exception", str);
            aVar.c.put("backtrace", str2);
            aVar.c.put("threads", strA);
            aVar.c.put("currentThread", strA2);
            if (m121a()) {
                aVar.c.put("isMainThread", true);
            } else {
                aVar.c.put("isMainThread", false);
            }
            aVar.c.put("type", "ANDROID");
            aVar.c.put("extData", com.alibaba.sdk.android.man.crashreporter.a.c.a.b((Map<String, String>) map));
            crashReportDataForSave.content = a(aVar, configure);
            crashReportDataForSave.metaDataBase64 = a(configure, crashReportDataForSave);
            crashReportDataForSave.utPage = a();
            com.alibaba.sdk.android.man.crashreporter.b.a.e("build java crash data end!");
            this.b.b(crashReportDataForSave);
            return crashReportDataForSave;
        } catch (Exception e) {
            com.alibaba.sdk.android.man.crashreporter.b.a.d("buildJavaCrashReport err!", e);
            return null;
        }
    }

    @Override // com.alibaba.sdk.android.man.crashreporter.a.b
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public CrashReportDataForSave mo122a() {
        return b(null, null, null, null);
    }

    @Override // com.alibaba.sdk.android.man.crashreporter.a.b
    public CrashReportDataForSave b(String str, String str2, String str3, Map map) {
        String str4;
        if (str == null) {
            try {
                str4 = this.o;
            } catch (Exception e) {
                com.alibaba.sdk.android.man.crashreporter.b.a.d("buildNativeCrashReport err!", e);
                return null;
            }
        } else {
            str4 = str;
        }
        String str5 = str3 == null ? this.p : str3;
        String str6 = str2 == null ? this.f238n : str2;
        Map map2 = map == null ? this.f236a : map;
        ReporterConfigure configure = MotuCrashReporter.getInstance().getConfigure();
        k = 15;
        l = 15;
        m = 100;
        n = 50;
        a(configure, 15, 15, 100, 50);
        String strA = a(configure, com.alibaba.sdk.android.man.crashreporter.a.b.a.a("", false), new com.alibaba.sdk.android.man.crashreporter.a.b.b());
        com.alibaba.sdk.android.man.crashreporter.a.c.a.a aVar = new com.alibaba.sdk.android.man.crashreporter.a.c.a.a();
        CrashReportDataForSave crashReportDataForSave = new CrashReportDataForSave();
        crashReportDataForSave.triggeredTime = Long.valueOf(System.currentTimeMillis());
        if (str5.length() <= 0) {
            str5 = strA;
        }
        crashReportDataForSave.hashCode = String.format("%s", Integer.valueOf(i.a(str5)));
        crashReportDataForSave.nativeCrashPath = str4;
        crashReportDataForSave.type = 1;
        String strI = this.b.i();
        String strTrim = str4.trim();
        String strSubstring = strTrim.substring(strTrim.lastIndexOf(URLConstant.sp) + 1);
        crashReportDataForSave.path = String.format("%s/%s", strI, strSubstring);
        crashReportDataForSave.fileName = strSubstring;
        a(aVar);
        CrashReportDataForSave crashReportDataForSaveA = a(crashReportDataForSave.type.intValue(), configure, crashReportDataForSave.hashCode, crashReportDataForSave.path, this.environment.userNick);
        if (crashReportDataForSaveA != null) {
            return crashReportDataForSaveA;
        }
        aVar.c.put("triggeredTime", crashReportDataForSave.triggeredTime);
        aVar.c.put("exception", str6);
        aVar.c.put("threads", strA);
        aVar.c.put("currentThread", str5);
        if (m121a()) {
            aVar.c.put("isMainThread", true);
        } else {
            aVar.c.put("isMainThread", false);
        }
        aVar.c.put("type", "ANDROID_NATIVE");
        aVar.c.put("extData", com.alibaba.sdk.android.man.crashreporter.a.c.a.b((Map<String, String>) map2));
        crashReportDataForSave.content = a(aVar, configure);
        crashReportDataForSave.metaDataBase64 = a(configure, crashReportDataForSave);
        crashReportDataForSave.utPage = a();
        com.alibaba.sdk.android.man.crashreporter.b.a.e("build native crash data end!");
        this.b.b(crashReportDataForSave);
        return crashReportDataForSave;
    }

    @Override // com.alibaba.sdk.android.man.crashreporter.a.b
    public CrashReportDataForSave a(String str) {
        com.alibaba.sdk.android.man.crashreporter.a.b.a aVarA;
        try {
            ReporterConfigure configure = MotuCrashReporter.getInstance().getConfigure();
            k = 30;
            l = 5;
            m = 60;
            n = 20;
            a(configure, 30, 5, 60, 20);
            if (str != null) {
                aVarA = com.alibaba.sdk.android.man.crashreporter.a.b.a.a(str, false);
            } else {
                aVarA = com.alibaba.sdk.android.man.crashreporter.a.b.a.a();
            }
            com.alibaba.sdk.android.man.crashreporter.a.b.b bVar = new com.alibaba.sdk.android.man.crashreporter.a.b.b();
            String string = aVarA.toString();
            String strA = bVar.a(aVarA.c());
            String strA2 = bVar.a(com.alibaba.sdk.android.man.crashreporter.a.b.a.e());
            com.alibaba.sdk.android.man.crashreporter.a.c.a.a aVar = new com.alibaba.sdk.android.man.crashreporter.a.c.a.a();
            CrashReportDataForSave crashReportDataForSave = new CrashReportDataForSave();
            crashReportDataForSave.triggeredTime = Long.valueOf(System.currentTimeMillis());
            crashReportDataForSave.type = 2;
            a(crashReportDataForSave);
            a(aVar);
            aVar.c.put("triggeredTime", crashReportDataForSave.triggeredTime);
            aVar.c.put("exception", string);
            aVar.c.put("threads", strA);
            aVar.c.put("backtrace", strA2);
            aVar.c.put("isMainThread", true);
            aVar.c.put("type", "ANDROID_ANR");
            crashReportDataForSave.content = a(aVar, configure);
            crashReportDataForSave.metaDataBase64 = a(configure, crashReportDataForSave);
            crashReportDataForSave.utPage = a();
            com.alibaba.sdk.android.man.crashreporter.b.a.e("build stuck data end!");
            this.b.b(crashReportDataForSave);
            return crashReportDataForSave;
        } catch (Exception e) {
            com.alibaba.sdk.android.man.crashreporter.b.a.d("buildStuckReport err!", e);
            return null;
        }
    }

    @Override // com.alibaba.sdk.android.man.crashreporter.a.b
    public void a(ReporterConfigure reporterConfigure, BaseDataContent baseDataContent, int i) {
        try {
            long jCurrentTimeMillis = System.currentTimeMillis();
            if (baseDataContent == null || !reporterConfigure.enableAbortCount) {
                if (reporterConfigure.enableAbortCount && i == 1) {
                    com.alibaba.sdk.android.man.crashreporter.b.a.e("abort content APPLICATION_STARTED");
                    BaseDataContent baseDataContent2 = new BaseDataContent();
                    baseDataContent2.appVersion = this.environment.appVersion;
                    baseDataContent2.abortFlag = String.format("%s%s", com.alibaba.sdk.android.man.crashreporter.b.f248f, Long.valueOf(jCurrentTimeMillis));
                    return;
                }
                return;
            }
            if (i == 0) {
                String str = baseDataContent.abortFlag;
                if (str != null && !str.contains(com.alibaba.sdk.android.man.crashreporter.b.f247e)) {
                    baseDataContent.abortFlag = String.format("%s%s%s", str, com.alibaba.sdk.android.man.crashreporter.b.f247e, Long.valueOf(jCurrentTimeMillis));
                    return;
                } else {
                    if (str == null) {
                        baseDataContent.abortFlag = String.format("%s%s", com.alibaba.sdk.android.man.crashreporter.b.f247e, Long.valueOf(jCurrentTimeMillis));
                        return;
                    }
                    return;
                }
            }
            if (i == 1) {
                com.alibaba.sdk.android.man.crashreporter.b.a.e("abort content APPLICATION_STARTED");
                if (baseDataContent.abortFlag == null || !baseDataContent.abortFlag.contains(com.alibaba.sdk.android.man.crashreporter.b.f248f)) {
                    baseDataContent.appVersion = this.environment.appVersion;
                    baseDataContent.abortFlag = String.format("%s%s", com.alibaba.sdk.android.man.crashreporter.b.f248f, Long.valueOf(jCurrentTimeMillis));
                    return;
                }
                return;
            }
            if (i == 2) {
                com.alibaba.sdk.android.man.crashreporter.b.a.e("remove abort content flag ");
                if (baseDataContent.abortFlag == null) {
                    return;
                }
                baseDataContent.abortFlag = null;
            }
        } catch (Exception e) {
            com.alibaba.sdk.android.man.crashreporter.b.a.d("build abort flag failure!", e);
        }
    }

    private CrashReportDataForSave a(int i, ReporterConfigure reporterConfigure, String str, String str2, String str3) {
        if (i == 2) {
            return null;
        }
        BaseDataContent baseDataContentA = this.f235a.a();
        if (baseDataContentA != null) {
            try {
                a(reporterConfigure, baseDataContentA, 0);
                baseDataContentA.userNick = str3;
                baseDataContentA.appVersion = this.environment.appVersion;
                if (!reporterConfigure.enableDeduplication) {
                    baseDataContentA.path = null;
                    baseDataContentA.times = 0;
                    baseDataContentA.hashCode = null;
                    this.f235a.a(baseDataContentA);
                    return null;
                }
                String str4 = baseDataContentA.hashCode;
                String str5 = baseDataContentA.path;
                Integer num = baseDataContentA.times;
                if (str4 != null && num.intValue() != 0 && str.equals(str4)) {
                    if (num.intValue() == 1) {
                        baseDataContentA.hashCode = str4;
                        baseDataContentA.times = Integer.valueOf(num.intValue() + 1);
                        baseDataContentA.path = str2;
                        this.f235a.a(baseDataContentA);
                    } else if (num.intValue() >= 2) {
                        baseDataContentA.hashCode = str4;
                        Integer numValueOf = Integer.valueOf(num.intValue() + 1);
                        baseDataContentA.times = numValueOf;
                        baseDataContentA.path = str5;
                        this.f235a.a(baseDataContentA);
                        CrashReportDataForSave crashReportDataForSaveA = this.b.a(str5, numValueOf.intValue());
                        if (crashReportDataForSaveA != null) {
                            return crashReportDataForSaveA;
                        }
                        this.f235a.b(true);
                        return null;
                    }
                } else {
                    baseDataContentA.hashCode = str;
                    baseDataContentA.times = 1;
                    baseDataContentA.path = str2;
                    this.f235a.a(baseDataContentA);
                }
            } catch (Exception e) {
                com.alibaba.sdk.android.man.crashreporter.b.a.d("parse base data file error.", e);
            }
        } else {
            BaseDataContent baseDataContent = new BaseDataContent();
            baseDataContent.abortFlag = String.format("%s%s", com.alibaba.sdk.android.man.crashreporter.b.f247e, Long.valueOf(System.currentTimeMillis()));
            baseDataContent.path = str2;
            baseDataContent.times = 1;
            baseDataContent.appVersion = this.environment.appVersion;
            baseDataContent.userNick = str3;
            baseDataContent.hashCode = str;
            this.f235a.a(baseDataContent);
        }
        return null;
    }
}
