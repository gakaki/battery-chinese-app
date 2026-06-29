package com.ali.telescope.internal.plugins.i;

import android.app.Application;
import android.content.SharedPreferences;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.text.TextUtils;
import android.util.Base64;
import com.ali.ha.fulltrace.upload.UploadManager;
import com.ali.telescope.base.event.AppEvent;
import com.ali.telescope.base.event.Event;
import com.ali.telescope.base.plugin.ITelescopeContext;
import com.ali.telescope.base.plugin.Plugin;
import com.ali.telescope.base.plugin.PluginIDContant;
import com.ali.telescope.internal.report.ReportManager;
import com.ali.telescope.internal.report.SendManager;
import com.ali.telescope.util.TelescopeLog;
import com.ali.telescope.util.c;
import com.ali.telescope.util.d;
import com.ali.telescope.util.j;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileFilter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.zip.GZIPOutputStream;
import org.json.JSONObject;

/* JADX INFO: compiled from: UploadPlugin.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends Plugin {
    private HandlerC0015a a;
    private SharedPreferences b;
    private Application mApplication;
    private long W = 0;

    /* JADX INFO: renamed from: Z, reason: collision with other field name */
    private volatile boolean f87Z = true;

    /* JADX INFO: renamed from: aa, reason: collision with other field name */
    private volatile boolean f88aa = false;

    /* JADX INFO: renamed from: ab, reason: collision with other field name */
    private volatile boolean f89ab = false;
    private int aO = 30000;
    private long X = 1048576;
    private long Y = 604800000;
    private long Z = 300000;
    private long aa = com.heytap.mcssdk.constant.a.q;
    private long ab = 3000;
    private long ac = 256000;
    private long ad = 52428800;

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onCreate(Application application, ITelescopeContext iTelescopeContext, JSONObject jSONObject) {
        super.onCreate(application, iTelescopeContext, jSONObject);
        this.mApplication = application;
        if (jSONObject == null) {
            x();
        } else {
            a(jSONObject);
        }
        this.a = new HandlerC0015a(com.ali.telescope.internal.b.a.m6a(), this);
        iTelescopeContext.registerBroadcast(2, this.pluginID);
        this.a.sendEmptyMessageDelayed(1, this.aO);
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onDestroy() {
        super.onDestroy();
    }

    private void x() {
        SharedPreferences sharedPreferencesA = j.a().a(this.mApplication, "com.ali.telescope");
        this.b = sharedPreferencesA;
        long j = sharedPreferencesA.getLong(UploadManager.SP.KEY_DATE, 0L);
        this.W = this.b.getLong(UploadManager.SP.KEY_SIZE, 0L);
        long jCurrentTimeMillis = System.currentTimeMillis() / 86400000;
        if (jCurrentTimeMillis != j) {
            this.b.edit().putLong(UploadManager.SP.KEY_DATE, jCurrentTimeMillis).putLong(UploadManager.SP.KEY_SIZE, 0L).apply();
            this.W = 0L;
        }
        this.aO = 30000;
        this.X = 1048576L;
        this.Y = 604800000L;
        this.Z = 300000L;
        this.aa = com.heytap.mcssdk.constant.a.q;
        this.ab = 3000L;
        this.ac = 256000L;
        this.ad = 52428800L;
    }

    private void a(JSONObject jSONObject) {
        SharedPreferences sharedPreferencesA = j.a().a(this.mApplication, "com.ali.telescope");
        this.b = sharedPreferencesA;
        long j = sharedPreferencesA.getLong(UploadManager.SP.KEY_DATE, 0L);
        this.W = this.b.getLong(UploadManager.SP.KEY_SIZE, 0L);
        long jCurrentTimeMillis = System.currentTimeMillis() / 86400000;
        if (jCurrentTimeMillis != j) {
            this.b.edit().putLong(UploadManager.SP.KEY_DATE, jCurrentTimeMillis).putLong(UploadManager.SP.KEY_SIZE, 0L).apply();
            this.W = 0L;
        }
        this.aO = jSONObject.optInt("boot_delay_check", 30000);
        this.X = jSONObject.optLong("max_mobile_traffic", 1048576L);
        this.Y = jSONObject.optLong("max_cache_day", 604800000L);
        this.Z = jSONObject.optLong("max_check_interval", 300000L);
        this.aa = jSONObject.optLong("bg_to_fg_check_delay", com.heytap.mcssdk.constant.a.q);
        this.ab = jSONObject.optLong("fg_to_bg_check_delay", 3000L);
        this.ac = jSONObject.optLong("max_load_file_size", 256000L);
        this.ad = jSONObject.optLong("max_cache_size", 52428800L);
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onEvent(int i, Event event) {
        super.onEvent(i, event);
        if (this.f88aa || i != 2) {
            return;
        }
        AppEvent appEvent = (AppEvent) event;
        if (appEvent.subEvent == 1) {
            this.f87Z = false;
            this.a.removeMessages(1);
            this.a.sendEmptyMessageDelayed(1, this.ab);
        } else if (appEvent.subEvent == 2) {
            this.f87Z = true;
            if (this.a.hasMessages(1)) {
                return;
            }
            this.a.sendEmptyMessageDelayed(1, this.aa);
        }
    }

    /* JADX INFO: renamed from: com.ali.telescope.internal.plugins.i.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: UploadPlugin.java */
    static class HandlerC0015a extends Handler {
        private a b;

        public HandlerC0015a(Looper looper, a aVar) {
            super(looper);
            this.b = aVar;
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            super.handleMessage(message);
            if (message.what == 1) {
                this.b.y();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r0v4, types: [com.ali.telescope.internal.plugins.i.a$1] */
    public void y() {
        if (this.f89ab || this.f88aa) {
            return;
        }
        this.f89ab = true;
        z();
        final List<File> listA = a();
        if (listA != null && listA.size() > 0) {
            a(listA, a(listA));
            new Thread("telescope upload") { // from class: com.ali.telescope.internal.plugins.i.a.1
                @Override // java.lang.Thread, java.lang.Runnable
                public void run() {
                    super.run();
                    TelescopeLog.d("start upload", new Object[0]);
                    a aVar = a.this;
                    aVar.f88aa = aVar.m35a((List<File>) listA);
                    if (!a.this.f88aa && a.this.f87Z) {
                        a.this.a.sendEmptyMessageDelayed(1, a.this.Z);
                    }
                    a.this.f89ab = false;
                    TelescopeLog.d("finish upload", new Object[0]);
                }
            }.start();
        } else {
            TelescopeLog.i(PluginIDContant.KEY_UPLOADPLUGIN, "upload dir is empty !");
            this.f88aa = true;
            this.f89ab = false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m35a(List<File> list) {
        for (File file : list) {
            if (file.isDirectory()) {
                File[] fileArrListFiles = file.listFiles(new FileFilter() { // from class: com.ali.telescope.internal.plugins.i.a.2
                    @Override // java.io.FileFilter
                    public boolean accept(File file2) {
                        return file2.isFile() && a.this.a(file2, ".trace") > 0;
                    }
                });
                if (fileArrListFiles != null && fileArrListFiles.length > 0) {
                    List listAsList = Arrays.asList(fileArrListFiles);
                    if (listAsList.size() > 1) {
                        Collections.sort(listAsList, new Comparator<File>() { // from class: com.ali.telescope.internal.plugins.i.a.3
                            @Override // java.util.Comparator
                            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
                            public int compare(File file2, File file3) {
                                long jA = a.this.a(file2, ".trace") - a.this.a(file3, ".trace");
                                if (jA == 0) {
                                    return 0;
                                }
                                return jA > 0 ? 1 : -1;
                            }
                        });
                    }
                    Iterator it = listAsList.iterator();
                    boolean z = false;
                    while (true) {
                        if (!it.hasNext()) {
                            break;
                        }
                        File file2 = (File) it.next();
                        boolean zA = a(file2);
                        TelescopeLog.i(PluginIDContant.KEY_UPLOADPLUGIN, "upload file=" + file2.getAbsolutePath() + " " + zA + " " + file2.length());
                        if (!zA) {
                            z = zA;
                            break;
                        }
                        file2.delete();
                        z = zA;
                    }
                    if (!z) {
                        return false;
                    }
                    c.m59a(file);
                } else {
                    TelescopeLog.i(PluginIDContant.KEY_UPLOADPLUGIN, "upload dir is empty=" + file.getAbsolutePath());
                    c.m59a(file);
                }
            }
        }
        return true;
    }

    private boolean a(File file) {
        byte[] bArrEncode;
        GZIPOutputStream gZIPOutputStream;
        ByteArrayOutputStream byteArrayOutputStream;
        byte[] byteArray;
        long length = 0;
        if (file.length() == 0) {
            return true;
        }
        try {
            boolean zD = d();
            if (zD) {
                length = this.W + ((long) (file.length() * 0.4d));
                if (length >= this.X) {
                    TelescopeLog.w(PluginIDContant.KEY_UPLOADPLUGIN, "upload size larger than MAX_MOBILE_TRAFFIC! " + file.getAbsolutePath() + " " + file.length() + " " + length);
                    return false;
                }
            }
            byte[] bArrM60a = c.m60a(file);
            if (bArrM60a == null) {
                TelescopeLog.e(PluginIDContant.KEY_UPLOADPLUGIN, "read file failed! " + file.getAbsolutePath() + " " + file.length());
                return true;
            }
            ByteArrayOutputStream byteArrayOutputStream2 = null;
            try {
                byteArrayOutputStream = new ByteArrayOutputStream();
                try {
                    gZIPOutputStream = new GZIPOutputStream(byteArrayOutputStream);
                    try {
                        gZIPOutputStream.write(bArrM60a);
                        gZIPOutputStream.flush();
                        gZIPOutputStream.close();
                        byteArray = byteArrayOutputStream.toByteArray();
                    } catch (Throwable unused) {
                        bArrEncode = null;
                    }
                } catch (Throwable unused2) {
                    bArrEncode = null;
                    gZIPOutputStream = null;
                }
            } catch (Throwable unused3) {
                bArrEncode = null;
                gZIPOutputStream = null;
            }
            if (byteArray != null && byteArray.length != 0) {
                bArrEncode = Base64.encode(byteArray, 2);
                if (bArrEncode != null) {
                    try {
                    } catch (Throwable unused4) {
                        gZIPOutputStream = null;
                        byteArrayOutputStream2 = byteArrayOutputStream;
                        try {
                            TelescopeLog.e(PluginIDContant.KEY_UPLOADPLUGIN, "gzip and base64 error!");
                        } finally {
                            d.closeQuietly(byteArrayOutputStream2);
                            d.closeQuietly(gZIPOutputStream);
                        }
                    }
                    if (bArrEncode.length != 0) {
                        d.closeQuietly(byteArrayOutputStream);
                        d.closeQuietly(null);
                        boolean zSendReport = SendManager.sendReport(new String(bArrEncode));
                        if (zSendReport && zD) {
                            this.W = length;
                            this.b.edit().putLong(UploadManager.SP.KEY_SIZE, this.W).apply();
                        }
                        return zSendReport;
                    }
                }
                TelescopeLog.e(PluginIDContant.KEY_UPLOADPLUGIN, "base64 failed!");
                d.closeQuietly(byteArrayOutputStream);
                d.closeQuietly(null);
                return true;
            }
            TelescopeLog.e(PluginIDContant.KEY_UPLOADPLUGIN, "gzip failed!");
            d.closeQuietly(byteArrayOutputStream);
            d.closeQuietly(null);
            return true;
        } catch (OutOfMemoryError unused5) {
            file.delete();
            TelescopeLog.e(PluginIDContant.KEY_UPLOADPLUGIN, "read file oom! " + file.getAbsolutePath() + " " + file.length());
            return false;
        } catch (Throwable th) {
            th.printStackTrace();
            return false;
        }
    }

    private void a(List<File> list, long j) {
        File[] fileArrListFiles;
        long j2 = j;
        int size = list.size();
        long length = j2 - this.ad;
        long jCurrentTimeMillis = System.currentTimeMillis();
        int i = 1;
        int i2 = size - 1;
        while (i2 > -1) {
            File file = list.get(i2);
            if (file.isDirectory() && (fileArrListFiles = file.listFiles(new FileFilter() { // from class: com.ali.telescope.internal.plugins.i.a.4
                @Override // java.io.FileFilter
                public boolean accept(File file2) {
                    return file2.getName().endsWith(".trace");
                }
            })) != null) {
                int length2 = fileArrListFiles.length;
                int i3 = 0;
                while (i3 < length2) {
                    File file2 = fileArrListFiles[i3];
                    if (file2.isFile()) {
                        if (length > 0) {
                            String[] strArr = new String[i];
                            strArr[0] = "total size large than MAX_CACHE_SIZE! " + j2 + " remove=" + file2.getAbsolutePath() + "  " + file2.length() + " outSize=" + length;
                            TelescopeLog.i(PluginIDContant.KEY_UPLOADPLUGIN, strArr);
                            length -= file2.length();
                            file2.delete();
                        } else if (file2.length() >= this.ac) {
                            TelescopeLog.e(PluginIDContant.KEY_UPLOADPLUGIN, "file size is to large! " + file2.getAbsolutePath() + " " + file2.length());
                            file2.delete();
                        } else {
                            long jA = a(file2, ".trace");
                            if (jA > 0 && jCurrentTimeMillis - jA > this.Y) {
                                TelescopeLog.i(PluginIDContant.KEY_UPLOADPLUGIN, "file date is expired! " + file2.getAbsolutePath());
                                file2.delete();
                            }
                        }
                    }
                    i3++;
                    j2 = j;
                    i = 1;
                }
            }
            i2--;
            j2 = j;
            i = 1;
        }
    }

    private long a(List<File> list) {
        File[] fileArrListFiles;
        long length = 0;
        for (File file : list) {
            if (file.isDirectory() && (fileArrListFiles = file.listFiles(new FileFilter() { // from class: com.ali.telescope.internal.plugins.i.a.5
                @Override // java.io.FileFilter
                public boolean accept(File file2) {
                    return file2.getName().endsWith(".trace");
                }
            })) != null) {
                for (File file2 : fileArrListFiles) {
                    if (file2.isFile()) {
                        length += file2.length();
                    }
                }
            }
        }
        return length;
    }

    private List<File> a() {
        File[] fileArrListFiles;
        File file = new File(ReportManager.getPathPrefix(this.mApplication));
        if (!file.exists() || (fileArrListFiles = file.listFiles(new FileFilter() { // from class: com.ali.telescope.internal.plugins.i.a.6
            @Override // java.io.FileFilter
            public boolean accept(File file2) {
                return file2.isDirectory() && a.this.a(file2.getName()) > 0;
            }
        })) == null || fileArrListFiles.length <= 1) {
            return null;
        }
        List listAsList = Arrays.asList(fileArrListFiles);
        if (listAsList.size() > 1) {
            Collections.sort(listAsList, new Comparator<File>() { // from class: com.ali.telescope.internal.plugins.i.a.7
                @Override // java.util.Comparator
                /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
                public int compare(File file2, File file3) {
                    long jA = a.this.a(file3.getName()) - a.this.a(file2.getName());
                    if (jA == 0) {
                        return 0;
                    }
                    return jA > 0 ? 1 : -1;
                }
            });
        }
        ArrayList arrayList = new ArrayList(listAsList);
        arrayList.remove(0);
        return arrayList;
    }

    private void z() {
        File[] fileArrListFiles;
        String pathCachPrefix = ReportManager.getPathCachPrefix(this.mApplication);
        String pathPrefix = ReportManager.getPathPrefix(this.mApplication);
        File file = new File(pathCachPrefix);
        if (!file.exists() || (fileArrListFiles = file.listFiles(new FileFilter() { // from class: com.ali.telescope.internal.plugins.i.a.8
            @Override // java.io.FileFilter
            public boolean accept(File file2) {
                return file2.isDirectory() && a.this.a(file2.getName()) > 0 && !file2.getName().equals(String.valueOf(ReportManager.session));
            }
        })) == null || fileArrListFiles.length <= 0) {
            return;
        }
        for (File file2 : fileArrListFiles) {
            String str = file2.getAbsolutePath() + File.separator + UploadManager.HOTDATA;
            String str2 = pathPrefix + File.separator + file2.getName();
            if (new File(str).exists()) {
                ReportManager.getInstance().trimHotdataBeforeUpload(file2.getAbsolutePath(), str2);
            }
            c.m59a(file2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public long a(File file, String str) {
        String name = file.getName();
        if (TextUtils.isEmpty(str)) {
            return a(name);
        }
        int iIndexOf = name.indexOf(str);
        if (iIndexOf > 0) {
            return a(name.substring(0, iIndexOf));
        }
        return -1L;
    }

    public boolean d() {
        try {
            NetworkInfo activeNetworkInfo = ((ConnectivityManager) this.mApplication.getSystemService("connectivity")).getActiveNetworkInfo();
            if (activeNetworkInfo == null || activeNetworkInfo.getType() != 0) {
                return false;
            }
            return activeNetworkInfo.isAvailable();
        } catch (Throwable th) {
            th.printStackTrace();
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public long a(String str) {
        try {
            return Long.parseLong(str);
        } catch (Throwable th) {
            th.printStackTrace();
            return -1L;
        }
    }
}
