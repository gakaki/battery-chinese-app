package c.t.m.g;

import android.content.SharedPreferences;
import android.os.Environment;
import android.os.StatFs;
import c.t.m.g.y4;
import c.t.m.g.z1;
import com.taobao.weex.common.Constants;
import java.io.File;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class b2 extends r4 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final z1 f80c;
    public final String d;

    public b2(z1 z1Var, String str) {
        this.f80c = z1Var;
        this.d = str;
    }

    public static void a(z1 z1Var, File file, byte[] bArr, boolean z) {
        boolean z2 = file != null;
        boolean z3 = y4.c() == y4.a.NETWORK_WIFI;
        SharedPreferences sharedPreferencesA = f2.a();
        String strA = a(z1Var.m() + "_Count_", z2, z, z3);
        f5.b(sharedPreferencesA, strA, Long.valueOf(((Long) f5.a(sharedPreferencesA, strA, (Object) 0L)).longValue() + 1));
        String strA2 = a(z1Var.m() + "_SumSize_", z2, z, z3);
        f5.b(sharedPreferencesA, strA2, Long.valueOf(((Long) f5.a(sharedPreferencesA, strA2, (Object) 0L)).longValue() + ((long) bArr.length)));
    }

    public final z1.a b(z1 z1Var) {
        z1.a aVar = new z1.a();
        String str = z1Var.m() + "_Count_";
        aVar.a = ((Long) a(str, true, true, true, 0L)).longValue();
        aVar.f216c = ((Long) a(str, true, true, false, 0L)).longValue();
        aVar.e = ((Long) a(str, true, false, true, 0L)).longValue();
        aVar.g = ((Long) a(str, true, false, false, 0L)).longValue();
        aVar.b = ((Long) a(str, false, true, true, 0L)).longValue();
        aVar.d = ((Long) a(str, false, true, false, 0L)).longValue();
        aVar.f = ((Long) a(str, false, false, true, 0L)).longValue();
        aVar.h = ((Long) a(str, false, false, false, 0L)).longValue();
        String str2 = z1Var.m() + "_SumSize_";
        aVar.i = ((Long) a(str2, true, true, true, 0L)).longValue();
        aVar.k = ((Long) a(str2, true, true, false, 0L)).longValue();
        aVar.m = ((Long) a(str2, true, false, true, 0L)).longValue();
        aVar.o = ((Long) a(str2, true, false, false, 0L)).longValue();
        aVar.j = ((Long) a(str2, false, true, true, 0L)).longValue();
        aVar.l = ((Long) a(str2, false, true, false, 0L)).longValue();
        aVar.n = ((Long) a(str2, false, false, true, 0L)).longValue();
        aVar.p = ((Long) a(str2, false, false, false, 0L)).longValue();
        File file = new File(z1Var.a());
        if (file.exists() && file.isDirectory()) {
            File[] fileArrListFiles = file.listFiles();
            if (!b5.c(fileArrListFiles)) {
                aVar.r = fileArrListFiles.length;
                for (File file2 : fileArrListFiles) {
                    if (!file2.isDirectory()) {
                        aVar.q += file2.length();
                    }
                }
            }
        }
        aVar.t = 0L;
        aVar.s = 0L;
        try {
            if ("mounted".equals(Environment.getExternalStorageState())) {
                aVar.s = new StatFs(Environment.getExternalStorageDirectory().getAbsolutePath()).getAvailableBytes();
            }
        } catch (Throwable th) {
            if (e2.a()) {
                e2.a(this.d, "MonitorUploadTask: getDiskSpaceRemainExternal error.", th);
            }
        }
        try {
            aVar.t = new StatFs(Environment.getRootDirectory().getAbsolutePath()).getAvailableBytes();
        } catch (Throwable th2) {
            if (e2.a()) {
                e2.a(this.d, "MonitorUploadTask: getDiskSpaceRemainInternal error.", th2);
            }
        }
        return aVar;
    }

    @Override // c.t.m.g.r4
    public void c() {
        try {
            this.f80c.a(b(this.f80c));
        } catch (Throwable th) {
            if (e2.a()) {
                e2.a(this.d, "MonitorUploadTask: getMonitorFileData error.", th);
            }
        }
        a(this.f80c);
    }

    public static void a(z1 z1Var) {
        String str = z1Var.m() + "_Count_";
        b(str, true, true, true, 0L);
        b(str, true, true, false, 0L);
        b(str, true, false, true, 0L);
        b(str, true, false, false, 0L);
        b(str, false, true, true, 0L);
        b(str, false, true, false, 0L);
        b(str, false, false, true, 0L);
        b(str, false, false, false, 0L);
        String str2 = z1Var.m() + "_SumSize_";
        b(str2, true, true, true, 0L);
        b(str2, true, true, false, 0L);
        b(str2, true, false, true, 0L);
        b(str2, true, false, false, 0L);
        b(str2, false, true, true, 0L);
        b(str2, false, true, false, 0L);
        b(str2, false, false, true, 0L);
        b(str2, false, false, false, 0L);
    }

    public static Object a(String str, boolean z, boolean z2, boolean z3, Object obj) {
        return f5.a(f2.a(), a(str, z, z2, z3), obj);
    }

    public static String a(String str, boolean z, boolean z2, boolean z3) {
        return str + (z2 ? "suc" : Constants.Event.FAIL) + "_" + (z3 ? "wf" : "nwf") + "_" + (z ? "file" : "buff");
    }

    public static void b(String str, boolean z, boolean z2, boolean z3, Object obj) {
        f5.b(f2.a(), a(str, z, z2, z3), obj);
    }
}
