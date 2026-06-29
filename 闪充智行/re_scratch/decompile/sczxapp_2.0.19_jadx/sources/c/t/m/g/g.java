package c.t.m.g;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.location.Location;
import android.net.wifi.ScanResult;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.text.TextUtils;
import androidx.core.location.LocationRequestCompat;
import c.t.m.g.y4;
import com.facebook.common.statfs.StatFsHelper;
import com.taobao.weex.el.parse.Operators;
import com.tencent.mm.opensdk.constants.ConstantsAPI;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.util.net.NetCheckReceiver;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.util.Collection;
import java.util.Date;
import java.util.List;
import uni.UNI9F51CD6.BuildConfig;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class g extends j3 {
    public static final String z = l.b() + x4.a(g.class.getName(), "SHA-256").substring(0, 8);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Context f112c;
    public final File d;
    public boolean e;
    public volatile Handler f;
    public long g;
    public long h;
    public int i;
    public int j;
    public long k;
    public long l;
    public long m;
    public long n;
    public boolean o;
    public boolean p;
    public boolean q;
    public long r;
    public volatile List<d> s;
    public volatile List<ScanResult> t;
    public volatile Location u;
    public j v;
    public i w;
    public h x;
    public BroadcastReceiver y;

    /* JADX INFO: compiled from: TML */
    public class a extends BroadcastReceiver {
        public a() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent == null || !NetCheckReceiver.netACTION.equals(intent.getAction())) {
                return;
            }
            try {
                boolean booleanExtra = intent.getBooleanExtra("noConnectivity", false);
                if (u4.a()) {
                    u4.a("DC_Pro", "intent:" + intent + ",");
                }
                if (booleanExtra) {
                    return;
                }
                n4.a(g.this.f, 107, 15000L);
                if (g.this.w != null) {
                    g.this.w.c(15000L);
                }
            } catch (Throwable unused) {
            }
        }
    }

    /* JADX INFO: compiled from: TML */
    public class b implements Runnable {
        public final /* synthetic */ File a;
        public final /* synthetic */ String b;

        /* JADX INFO: compiled from: TML */
        public class a implements u2 {
            public a() {
            }

            @Override // c.t.m.g.u2
            public void a(String str) {
            }

            @Override // c.t.m.g.u2
            public void b(String str) {
                b.this.a.delete();
                if (u4.a()) {
                    u4.a("DC_Pro", "upload " + b.this.a.getName() + " succeed, then delete.");
                }
            }
        }

        public b(g gVar, File file, String str) {
            this.a = file;
            this.b = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                byte[] bArrC = k4.c(this.a);
                if (!b5.a(bArrC)) {
                    l.n.a(this.b, bArrC, new a());
                    return;
                }
                this.a.delete();
                if (u4.a()) {
                    u4.a("DC_Pro", "file " + this.a.getName() + " is empty, then delete.");
                }
            } catch (Throwable th) {
                if (u4.a()) {
                    u4.a("DC_Pro", "upload error,url=" + this.b, th);
                }
            }
        }
    }

    public g(Context context, String str) {
        this(context, new File(str + "/f_c"));
    }

    @Override // c.t.m.g.k3
    public String a() {
        return "DC_Pro";
    }

    public g(Context context, File file) {
        this.f112c = null;
        this.g = 102400L;
        this.h = 1200000L;
        this.i = 1;
        this.j = 25600;
        this.k = StatFsHelper.DEFAULT_DISK_RED_LEVEL_IN_BYTES;
        this.l = 10485760L;
        this.m = 259200000L;
        this.n = 2592000000L;
        this.o = true;
        this.p = false;
        this.q = false;
        this.r = 0L;
        this.y = new a();
        this.f112c = context;
        this.d = file;
        this.e = false;
    }

    @Override // c.t.m.g.j3
    public int b(Looper looper) {
        i();
        File file = this.d;
        this.e = file != null && (file.exists() || this.d.mkdirs());
        if (u4.a()) {
            u4.a("DC_Pro", "startup! prepared:" + this.e);
        }
        if (this.e) {
            this.f = new c(looper);
            this.r = System.currentTimeMillis() - 60000;
            n4.a(this.f, 107, 60000L);
            try {
                this.f112c.registerReceiver(this.y, new IntentFilter(NetCheckReceiver.netACTION));
            } catch (Throwable th) {
                if (u4.a()) {
                    u4.a("DC_Pro", "listenNetworkState: failed", th);
                }
            }
        }
        if (this.e && this.o) {
            j jVar = new j(this.d);
            this.v = jVar;
            jVar.b(looper);
        }
        if (this.p) {
            i iVar = new i(this.d);
            this.w = iVar;
            iVar.b(looper);
        }
        if (this.q) {
            h hVar = new h();
            this.x = hVar;
            hVar.b(looper);
        }
        u4.d("FC", "systemInfo," + g5.b() + "," + g5.k());
        u4.d("FC", "start," + z4.a(this.o) + "," + z4.a(this.p) + "," + z4.a(this.q));
        return 0;
    }

    @Override // c.t.m.g.k3
    public void d() {
        try {
            this.f112c.unregisterReceiver(this.y);
        } catch (Throwable unused) {
        }
        j jVar = this.v;
        if (jVar != null) {
            jVar.a(100L);
            this.v = null;
        }
        i iVar = this.w;
        if (iVar != null) {
            iVar.a(100L);
            this.w = null;
        }
        h hVar = this.x;
        if (hVar != null) {
            hVar.e();
            this.x = null;
        }
        if (g()) {
            n4.b(this.f, LocationRequestCompat.QUALITY_LOW_POWER);
            n4.b(this.f, 106);
            this.r = 0L;
            n4.b(this.f, 107);
            n4.a(this.f, BuildConfig.VERSION_CODE, 200L);
            this.f = null;
        }
    }

    public final boolean g() {
        return this.e;
    }

    public final void i() {
        this.s = null;
        this.t = null;
        this.u = null;
        this.r = 0L;
    }

    public void a(String str, String str2) {
        if ("D_UP_INTERVAL".equals(str)) {
            this.h = Math.max(900000L, Long.parseLong(str2));
            return;
        }
        if ("D_UP_USE_HTTPS".equals(str)) {
            l.g = Boolean.parseBoolean(str2);
            return;
        }
        if ("D_MAX_1F_SIZE".equals(str)) {
            this.g = a(Long.parseLong(str2), 10240L, 512000L);
            return;
        }
        if ("D_NUM_UP".equals(str)) {
            this.i = (int) a(Long.parseLong(str2), 1L, 5L);
            return;
        }
        if ("D_MAX_BUF_WF".equals(str)) {
            this.j = (int) a(Long.parseLong(str2), 5120L, 51200L);
            return;
        }
        if ("D_MAX_FOLDER_SIZE".equals(str)) {
            this.k = a(Long.parseLong(str2), 10485760L, 209715200L);
            return;
        }
        if ("D_MAX_SIZE_UP_1DAY".equals(str)) {
            this.l = Math.max(Long.parseLong(str2), 0L);
            return;
        }
        if ("D_MAX_DAY_RENAME".equals(str)) {
            this.m = a(Long.parseLong(str2), 1L, 5L) * 86400000;
            return;
        }
        if ("D_MAX_DAY_DELETE".equals(str)) {
            this.n = a(Long.parseLong(str2), 1L, 30L) * 86400000;
            return;
        }
        if ("D_UP_WF_INFO".equals(str)) {
            this.o = Boolean.parseBoolean(str2);
        } else if ("D_UP_U_TRACK_INFO".equals(str)) {
            this.p = Boolean.parseBoolean(str2);
        } else if ("D_UP_GPS_FOR_NAVI".equals(str)) {
            this.q = Boolean.parseBoolean(str2);
        }
    }

    public final long a(long j, long j2, long j3) {
        return Math.max(j2, Math.min(j, j3));
    }

    public void a(int i, Location location) {
        i iVar = this.w;
        if (iVar != null) {
            iVar.a(i, location);
        }
        h hVar = this.x;
        if (hVar != null) {
            hVar.a(i, location);
        }
    }

    public void a(long j, int i, double d, double d2, double d3) {
        i iVar = this.w;
        if (iVar != null) {
            iVar.a(j, i, d, d2, d3);
        }
    }

    public void a(List<ScanResult> list) {
        j jVar = this.v;
        if (jVar != null) {
            jVar.a(list);
        }
    }

    public void a(int i, long j, Object obj) {
        h hVar;
        if (i != 1 && i != 2 && i != 3) {
            if (i == 4 && (hVar = this.x) != null && (obj instanceof Integer)) {
                hVar.a(((Integer) obj).intValue());
                return;
            }
            return;
        }
        i iVar = this.w;
        if (iVar != null) {
            iVar.a(i, j, obj);
        }
    }

    public final void a(Handler handler) {
        boolean z2;
        u4.a("DC_Pro", "check upload.");
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jCurrentTimeMillis - this.r < 60000) {
            u4.a("DC_Pro", "last upload time: < 1min");
            return;
        }
        n4.b(handler, 106);
        try {
            y4.a aVarC = y4.c();
            if (aVarC == y4.a.NETWORK_NONE) {
                z2 = false;
            } else if (aVarC == y4.a.NETWORK_MOBILE) {
                boolean z3 = l.h;
                if (!l.h && l.j) {
                    long jLongValue = ((Long) f5.a("LocationSDK", "log_fc_up_in_m", Long.valueOf(jCurrentTimeMillis))).longValue();
                    if (jCurrentTimeMillis - jLongValue > 86400000) {
                        f5.b("LocationSDK", "log_fc_up_in_m", Long.valueOf(jCurrentTimeMillis));
                        if (u4.a()) {
                            u4.a("DC_Pro", "upload in mobile once today. lastUpT=" + jLongValue + ",curT=" + jCurrentTimeMillis);
                        }
                        z2 = true;
                    }
                }
                z2 = z3;
            } else {
                z2 = true;
            }
            if (u4.a()) {
                u4.a("DC_Pro", "network status:" + aVarC + ",isUpload:" + z2);
            }
            if (z2 && g()) {
                n4.b(handler, 103);
                this.r = jCurrentTimeMillis;
                if (u4.a()) {
                    u4.a("DC_Pro", "send upload msg, last upload time:" + this.r);
                }
            }
        } catch (Throwable th) {
            u4.a("DC_Pro", "", th);
        }
    }

    public synchronized void a(Location location, List<ScanResult> list, List<d> list2) {
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (location != null && jCurrentTimeMillis - location.getTime() <= 10000) {
            this.u = location;
            this.t = list;
            this.s = list2;
            if (g()) {
                if (list == null) {
                    if (!b5.a((Collection) list2)) {
                        n4.b(this.f, 102);
                    }
                } else if (!b5.a((Collection) list)) {
                    n4.b(this.f, 101);
                }
            }
        }
    }

    public final void a(File file, String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        l4.a("th_loc_task_t_consume", new b(this, file, str));
    }

    /* JADX INFO: compiled from: TML */
    public class c extends Handler {
        public File a;
        public BufferedOutputStream b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public StringBuffer f113c;
        public String d;
        public long e;

        public c(Looper looper) {
            super(looper);
            this.d = "";
            this.e = 0L;
        }

        public final void a(Message message) {
            File file;
            int i = message.what;
            switch (i) {
                case 101:
                case 102:
                    try {
                        a(i);
                    } catch (Throwable th) {
                        u4.a("DC_Pro", "write data error!", th);
                        return;
                    }
                    break;
                case 103:
                    u4.a("DC_Pro", "upload msg");
                    if (g.this.g()) {
                        String absolutePath = g.this.d.getAbsolutePath();
                        if (!a(absolutePath)) {
                            a(absolutePath.replaceAll("f_c", "d_c"));
                        }
                        break;
                    }
                    break;
                case LocationRequestCompat.QUALITY_LOW_POWER /* 104 */:
                    b();
                    break;
                case BuildConfig.VERSION_CODE /* 105 */:
                    try {
                        f();
                        StringBuffer stringBuffer = this.f113c;
                        if (stringBuffer != null) {
                            stringBuffer.setLength(0);
                        }
                        break;
                    } catch (Throwable unused) {
                    }
                    this.a = null;
                    k4.a(this.b);
                    a(g.this.n, g.this.k);
                    removeCallbacksAndMessages(null);
                    break;
                case 106:
                    a();
                    if (g.this.d != null && (file = this.a) != null && file.exists()) {
                        f();
                        long jLongValue = ((Long) f5.a("LocationSDK", "log_fc_create", (Object) 0L)).longValue();
                        long jCurrentTimeMillis = System.currentTimeMillis();
                        if (u4.a()) {
                            u4.a("DC_Pro", "desFileLen=" + this.a.length() + ",maxFileSize=" + c() + ",curT=" + jCurrentTimeMillis + ",createT=" + jLongValue + ",maxTimeRename:" + g.this.m);
                        }
                        if (this.a.length() > c() || jCurrentTimeMillis - jLongValue > g.this.m) {
                            u4.a("DC_Pro", "start rename file.");
                            e();
                            a(g.this.n, g.this.k);
                            if (l.h) {
                                sendEmptyMessage(107);
                            }
                        }
                        break;
                    }
                    break;
                case 107:
                    removeMessages(107);
                    g gVar = g.this;
                    gVar.a(gVar.f);
                    n4.a(g.this.f, 107, g.this.h);
                    break;
            }
        }

        public final void b() {
            try {
                BufferedOutputStream bufferedOutputStream = this.b;
                if (bufferedOutputStream != null) {
                    bufferedOutputStream.flush();
                }
            } catch (Throwable unused) {
                this.a = null;
                k4.a(this.b);
            }
        }

        public final long c() {
            long j = l.h ? 51200L : 512000L;
            return g.this.g > j ? j : g.this.g;
        }

        public final File d() {
            File file = g.this.d;
            if (!file.exists()) {
                file.mkdirs();
            }
            return new File(file, g.z);
        }

        public final void e() {
            b();
            File file = this.a;
            if (file == null || file.length() < ConstantsAPI.AppSupportContentFlag.MMAPP_SUPPORT_XLS) {
                return;
            }
            k4.a(this.b);
            this.b = null;
            a(4, this.a);
            this.a = null;
            f5.b("LocationSDK", "log_fc_create", (Object) 0L);
        }

        public final void f() {
            StringBuffer stringBuffer = this.f113c;
            if (stringBuffer == null || stringBuffer.length() == 0 || this.b == null) {
                return;
            }
            byte[] bArrA = n.a(this.f113c.toString());
            if (u4.a()) {
                StringBuilder sb = new StringBuilder("write buf to file:buf:");
                sb.append(this.f113c.length());
                sb.append(",enc:");
                sb.append(bArrA == null ? 0 : bArrA.length);
                u4.a("DC_Pro", sb.toString());
            }
            this.f113c.setLength(0);
            if (bArrA == null || bArrA.length == 0) {
                u4.a("DC_Pro", "enc result is null or len = 0");
                return;
            }
            try {
                this.b.write(bArrA);
                this.b.write(36);
                this.b.flush();
            } catch (Throwable th) {
                u4.a("DC_Pro", "write file failed.", th);
                this.a = null;
                k4.a(this.b);
            }
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            try {
                if (u4.a()) {
                    u4.a("DC_Pro", "handleMessage:" + message.what);
                }
                a(message);
            } catch (Throwable th) {
                if (u4.a()) {
                    u4.a("DC_Pro", "handler msg error!", th);
                }
            }
        }

        public final boolean a(String str) {
            File[] fileArrListFiles = null;
            File file = TextUtils.isEmpty(str) ? null : new File(str);
            if (file != null && file.exists() && file.isDirectory()) {
                fileArrListFiles = file.listFiles();
            }
            if (fileArrListFiles != null && fileArrListFiles.length != 0) {
                long jCurrentTimeMillis = System.currentTimeMillis();
                int i = y4.c() == y4.a.NETWORK_WIFI ? 10 : g.this.i;
                int i2 = 0;
                while (true) {
                    boolean z = true;
                    if (i2 >= fileArrListFiles.length || i <= 0) {
                        break;
                    }
                    File file2 = fileArrListFiles[i2];
                    String name = (file2 != null && file2.exists() && file2.isFile()) ? file2.getName() : "";
                    if (name.startsWith("dc") || name.startsWith("fc")) {
                        if (str.endsWith("d_c") && (file2.length() == 0 || jCurrentTimeMillis - file2.lastModified() > g.this.n)) {
                            file2.delete();
                        } else {
                            boolean z2 = (name.startsWith(l.b()) && name.endsWith(".enc")) || (name.startsWith("fc2") || name.startsWith("fc3"));
                            if (z2) {
                                z = z2;
                            } else {
                                if (u4.a()) {
                                    u4.a("DC_Pro", str + ",has no " + l.b() + "***.enc files!!!");
                                }
                                if (!name.startsWith("dc") || System.currentTimeMillis() - file2.lastModified() <= 172800000) {
                                    z = false;
                                }
                            }
                            if (z && a(file2.length())) {
                                if (u4.a()) {
                                    u4.a("DC_Pro", "upload:" + file2.getName() + ",len=" + file2.length());
                                }
                                int iA = l.a(name);
                                if (iA > 0) {
                                    String strA = l.a(iA);
                                    if (!TextUtils.isEmpty(strA)) {
                                        if (!l.g) {
                                            strA = strA.replace("https:", "http:");
                                        }
                                        g.this.a(file2, strA);
                                        i--;
                                    }
                                }
                            }
                        }
                    }
                    i2++;
                }
                return i != g.this.i;
            }
            if (fileArrListFiles != null && str.endsWith("d_c")) {
                file.delete();
            }
            return false;
        }

        /* JADX WARN: Removed duplicated region for block: B:18:0x0065  */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final void a(int r8) {
            /*
                Method dump skipped, instruction units count: 279
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.g.c.a(int):void");
        }

        public final void a() {
            File file = this.a;
            if (file == null || !file.exists() || this.b == null || !g.z.equals(this.a.getName())) {
                File fileD = d();
                this.a = fileD;
                try {
                    boolean zExists = fileD.exists();
                    this.b = new BufferedOutputStream(new FileOutputStream(this.a, true), 1024);
                    if (zExists) {
                        return;
                    }
                    f5.b("LocationSDK", "log_fc_create", Long.valueOf(System.currentTimeMillis()));
                } catch (Throwable th) {
                    u4.a("DC_Pro", "open file error", th);
                }
            }
        }

        public final boolean a(long j) {
            try {
                SharedPreferences sharedPreferencesA = f5.a("LocationSDK");
                SharedPreferences.Editor editorEdit = sharedPreferencesA.edit();
                String string = sharedPreferencesA.getString("log_up_fc_date", "");
                long j2 = sharedPreferencesA.getLong("log_up_fc_size", 0L);
                String str = c4.b(Logger.TIMESTAMP_YYYY_MM_DD).format(new Date());
                if (!str.equals(string)) {
                    editorEdit.putString("log_up_fc_date", str);
                    editorEdit.putLong("log_up_fc_size", j);
                } else {
                    if (j2 > g.this.l) {
                        return false;
                    }
                    editorEdit.putLong("log_up_fc_size", j + j2);
                }
                editorEdit.apply();
                return true;
            } catch (Throwable unused) {
                return true;
            }
        }

        public final void a(int i, File file) {
            try {
                if (file.isFile()) {
                    File file2 = new File(file.getAbsolutePath() + Operators.DOT_STR + System.currentTimeMillis() + ".enc");
                    if (i == 4) {
                        byte[] bArrC = k4.c(file);
                        if (!b5.a(bArrC)) {
                            byte[] bArrA = y3.a(bArrC);
                            if (!b5.a(bArrA)) {
                                FileOutputStream fileOutputStream = new FileOutputStream(file2, true);
                                fileOutputStream.write(bArrA);
                                fileOutputStream.close();
                                file.delete();
                            }
                        }
                    } else {
                        file.renameTo(file2);
                    }
                    if (u4.a()) {
                        u4.a("DC_Pro", "rename:" + file.getName() + " to " + file2.getName());
                    }
                }
            } catch (Throwable th) {
                if (u4.a()) {
                    u4.a("DC_Pro", "rename:" + file.getName() + " error.", th);
                }
            }
        }

        public final void a(long j, long j2) {
            File file = null;
            File[] fileArrListFiles = g.this.d == null ? null : g.this.d.listFiles();
            if (fileArrListFiles == null || fileArrListFiles.length == 0) {
                return;
            }
            long jCurrentTimeMillis = System.currentTimeMillis();
            long length = 0;
            for (File file2 : fileArrListFiles) {
                if (file2.exists() && file2.isFile() && !g.z.equals(file2.getName())) {
                    if (jCurrentTimeMillis - file2.lastModified() <= j && file2.length() != 0) {
                        String name = file2.getName();
                        if (jCurrentTimeMillis - file2.lastModified() > 172800000 && !name.endsWith(".enc") && name.startsWith(l.b())) {
                            a(l.a(name), file2);
                        } else {
                            length += file2.length();
                            if (file == null || file.lastModified() > file2.lastModified()) {
                                file = file2;
                            }
                        }
                    } else {
                        if (u4.a()) {
                            u4.a("DC_Pro", "delete expired file:" + file2.getName() + ",len:" + file2.length());
                        }
                        file2.delete();
                    }
                }
            }
            if (length < j2 || file == null) {
                return;
            }
            if (u4.a()) {
                u4.a("DC_Pro", "too big folder size:" + length + ", delete " + file.getName() + ",size:" + file.length());
            }
            file.delete();
        }
    }
}
