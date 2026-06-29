package com.amap.api.col.p0003l;

import android.content.Context;
import android.util.Log;
import androidx.core.app.NotificationCompat;
import com.autonavi.base.amap.mapcore.tools.GLMapStaticValue;
import com.mtxny.ibms.constant.URLConstant;
import com.xiaomi.mipush.sdk.Constants;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.util.ArrayList;
import java.util.Iterator;
import org.json.JSONObject;

/* JADX INFO: compiled from: Privacy.java */
/* JADX INFO: loaded from: classes.dex */
public final class fr {
    private static volatile b a = b.Unknow;
    private static volatile d b = d.Unknow;
    private static volatile String c = "";
    private static volatile String d = "";
    private static volatile long e = -1;
    private static volatile a f = a.Unknow;
    private static volatile long g = -1;
    private static volatile String h = "";
    private static volatile String i = "";
    private static volatile long j = 0;
    private static volatile long k = 0;
    private static volatile boolean l = false;
    private static volatile boolean m = true;

    /* JADX INFO: compiled from: Privacy.java */
    public enum d {
        Unknow(-1),
        NotShow(0),
        DidShow(1);

        private int d;

        d(int i) {
            this.d = i;
        }

        public final int a() {
            return this.d;
        }

        public static d a(int i) {
            if (i == NotShow.a()) {
                return NotShow;
            }
            if (i == DidShow.a()) {
                return DidShow;
            }
            return Unknow;
        }
    }

    /* JADX INFO: compiled from: Privacy.java */
    public enum b {
        Unknow(-1),
        NotContain(0),
        DidContain(1);

        private int d;

        b(int i) {
            this.d = i;
        }

        public final int a() {
            return this.d;
        }

        public static b a(int i) {
            if (i == NotContain.a()) {
                return NotContain;
            }
            if (i == DidContain.a()) {
                return DidContain;
            }
            return Unknow;
        }
    }

    /* JADX INFO: compiled from: Privacy.java */
    public enum a {
        Unknow(-1),
        NotAgree(0),
        DidAgree(1);

        private int d;

        a(int i) {
            this.d = i;
        }

        public final int a() {
            return this.d;
        }

        public static a a(int i) {
            if (i == NotAgree.a()) {
                return NotAgree;
            }
            if (i == DidAgree.a()) {
                return DidAgree;
            }
            return Unknow;
        }
    }

    /* JADX INFO: compiled from: Privacy.java */
    public enum c {
        SuccessCode(0),
        ShowUnknowCode(555570),
        ShowNoShowCode(555571),
        InfoUnknowCode(555572),
        InfoNotContainCode(555573),
        AgreeUnknowCode(555574),
        AgreeNotAgreeCode(555575),
        InvaildUserKeyCode(GLMapStaticValue.AM_CALLBACK_CHANGEMAPLOGO),
        IllegalArgument(20001);

        private final int j;

        c(int i) {
            this.j = i;
        }

        public final int a() {
            return this.j;
        }
    }

    public static void a(Context context, boolean z, boolean z2, fu fuVar) {
        d dVar;
        b bVar;
        if (z2) {
            dVar = d.DidShow;
        } else {
            dVar = d.NotShow;
        }
        if (z) {
            bVar = b.DidContain;
        } else {
            bVar = b.NotContain;
        }
        a(context, dVar, bVar, fuVar);
    }

    private static synchronized void a(Context context, d dVar, b bVar, fu fuVar) {
        if (context == null || fuVar == null) {
            return;
        }
        if (!l) {
            e(context);
            l = true;
        }
        Boolean bool = Boolean.FALSE;
        if (dVar != b) {
            bool = Boolean.TRUE;
            b = dVar;
        }
        if (bVar != a) {
            bool = Boolean.TRUE;
            a = bVar;
        }
        if (bool.booleanValue()) {
            c = fuVar.a();
            d = fuVar.b();
            long jCurrentTimeMillis = System.currentTimeMillis();
            e = jCurrentTimeMillis;
            j = jCurrentTimeMillis;
            d(context);
        }
    }

    public static void a(Context context, boolean z, fu fuVar) {
        a aVar;
        if (z) {
            aVar = a.DidAgree;
        } else {
            aVar = a.NotAgree;
        }
        a(context, aVar, fuVar);
    }

    private static synchronized void a(Context context, a aVar, fu fuVar) {
        if (context == null || fuVar == null) {
            return;
        }
        if (!l) {
            e(context);
            l = true;
        }
        Boolean bool = Boolean.FALSE;
        if (aVar != f) {
            Boolean bool2 = Boolean.TRUE;
            f = aVar;
            h = fuVar.a();
            i = fuVar.b();
            long jCurrentTimeMillis = System.currentTimeMillis();
            g = jCurrentTimeMillis;
            j = jCurrentTimeMillis;
            d(context);
        }
    }

    public static synchronized fs a(final Context context, fu fuVar) {
        boolean z;
        fs fsVar = null;
        if (context == null || fuVar == null) {
            return new fs(c.IllegalArgument, fuVar);
        }
        if (!l) {
            e(context);
            l = true;
        }
        if (b != d.DidShow) {
            if (b == d.Unknow) {
                fsVar = new fs(c.ShowUnknowCode, fuVar);
            } else if (b == d.NotShow) {
                fsVar = new fs(c.ShowNoShowCode, fuVar);
            }
            z = false;
        } else {
            z = true;
        }
        if (z && a != b.DidContain) {
            if (a == b.Unknow) {
                fsVar = new fs(c.InfoUnknowCode, fuVar);
            } else if (a == b.NotContain) {
                fsVar = new fs(c.InfoNotContainCode, fuVar);
            }
            z = false;
        }
        if (z && f != a.DidAgree) {
            if (f == a.Unknow) {
                fsVar = new fs(c.AgreeUnknowCode, fuVar);
            } else if (f == a.NotAgree) {
                fsVar = new fs(c.AgreeNotAgreeCode, fuVar);
            }
            z = false;
        }
        if (k != j) {
            final long j2 = j;
            k = j;
            try {
                final JSONObject jSONObject = new JSONObject();
                jSONObject.put("privacyInfo", a.a());
                jSONObject.put("privacyShow", b.a());
                jSONObject.put("showTime", e);
                jSONObject.put("show2SDK", c);
                jSONObject.put("show2SDKVer", d);
                jSONObject.put("privacyAgree", f.a());
                jSONObject.put("agreeTime", g);
                jSONObject.put("agree2SDK", h);
                jSONObject.put("agree2SDKVer", i);
                final boolean z2 = m;
                jd.a().a(new je() { // from class: com.amap.api.col.3l.fr.2
                    @Override // com.amap.api.col.p0003l.je
                    public final void runTask() {
                        if (z2) {
                            Iterator it = fr.b(fr.f(context)).iterator();
                            while (it.hasNext()) {
                                fr.a(context, ((File) it.next()).getName());
                            }
                        }
                        fr.d(context);
                        fr.a(context, jSONObject, j2);
                        boolean zB = fr.b(context, jSONObject);
                        if (zB) {
                            fr.b(context, fr.b(j2));
                        }
                        if (z2) {
                            fr.b(context);
                        }
                        if (zB) {
                            return;
                        }
                        fr.a(context, fr.b(j2));
                    }
                });
            } catch (Throwable unused) {
            }
        } else if (m) {
            jd.a().a(new je() { // from class: com.amap.api.col.3l.fr.1
                @Override // com.amap.api.col.p0003l.je
                public final void runTask() {
                    Iterator it = fr.b(fr.f(context)).iterator();
                    while (it.hasNext()) {
                        fr.a(context, ((File) it.next()).getName());
                    }
                    fr.b(context);
                }
            });
        }
        m = false;
        String strF = fj.f(context);
        if (strF == null || strF.length() <= 0) {
            fsVar = new fs(c.InvaildUserKeyCode, fuVar);
            Log.e(fuVar.a(), String.format("获取apikey失败：\nerrorCode : %d\n原因：%s", Integer.valueOf(fsVar.a.a()), fsVar.b));
        }
        if (z) {
            fsVar = new fs(c.SuccessCode, fuVar);
        } else {
            Log.e(fuVar.a(), String.format("隐私合规校验失败：\nerrorCode : %d\n原因：%s", Integer.valueOf(fsVar.a.a()), fsVar.b));
        }
        return fsVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static synchronized void d(Context context) {
        if (context == null) {
            return;
        }
        if (!l) {
            e(context);
            l = true;
        }
        try {
            hl.a(context, "AMap.privacy.data", "AMap.privacy.data", String.format("%d&%d&%d&%s&%s&%d&%d&%s&%s&%d&%d", Integer.valueOf(a.a()), Integer.valueOf(b.a()), Long.valueOf(e), c, d, Integer.valueOf(f.a()), Long.valueOf(g), h, i, Long.valueOf(j), Long.valueOf(k)));
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    private static void e(Context context) {
        if (context == null) {
            return;
        }
        String strA = null;
        try {
            strA = hl.a(context, "AMap.privacy.data", "AMap.privacy.data");
        } catch (Throwable th) {
            th.printStackTrace();
        }
        if (strA == null) {
            return;
        }
        String[] strArrSplit = strA.split("&");
        if (strArrSplit.length != 11) {
            return;
        }
        try {
            a = b.a(Integer.parseInt(strArrSplit[0]));
            b = d.a(Integer.parseInt(strArrSplit[1]));
            e = Long.parseLong(strArrSplit[2]);
            d = strArrSplit[3];
            d = strArrSplit[4];
            f = a.a(Integer.parseInt(strArrSplit[5]));
            g = Long.parseLong(strArrSplit[6]);
            h = strArrSplit[7];
            i = strArrSplit[8];
            j = Long.parseLong(strArrSplit[9]);
            k = Long.parseLong(strArrSplit[10]);
        } catch (Throwable th2) {
            th2.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean b(Context context, JSONObject jSONObject) {
        try {
            hf hfVar = new hf();
            hfVar.b = context;
            hfVar.a = jSONObject;
            new hw();
            ie ieVarA = hw.a(hfVar);
            if (ieVarA == null) {
                return false;
            }
            JSONObject jSONObject2 = new JSONObject(fv.a(ieVarA.a));
            if (jSONObject2.has(NotificationCompat.CATEGORY_STATUS)) {
                return jSONObject2.getInt(NotificationCompat.CATEGORY_STATUS) == 1;
            }
            return false;
        } catch (Throwable th) {
            th.printStackTrace();
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String b(long j2) {
        return String.format("%d-%s", Long.valueOf(j2), "privacy.data");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String f(Context context) {
        return context.getFilesDir().getAbsolutePath() + "/AMap/Privacy/Upload";
    }

    private static String g(Context context) {
        return context.getFilesDir().getAbsolutePath() + "/AMap/Privacy/Reload";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static ArrayList<File> b(String str) {
        ArrayList<File> arrayList = new ArrayList<>();
        if (str != null && str.length() != 0) {
            File file = new File(str);
            if (!file.exists()) {
                return arrayList;
            }
            File[] fileArrListFiles = file.listFiles();
            for (File file2 : fileArrListFiles) {
                if (file2.isFile()) {
                    arrayList.add(file2);
                }
            }
        }
        return arrayList;
    }

    static /* synthetic */ void a(Context context, String str) {
        if (str == null || str.length() == 0) {
            return;
        }
        try {
            File file = new File(f(context) + URLConstant.sp + str);
            if (file.exists()) {
                File file2 = new File(g(context) + URLConstant.sp + str);
                if (!file2.getParentFile().exists()) {
                    file2.getParentFile().mkdirs();
                }
                file.renameTo(file2);
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    static /* synthetic */ void b(Context context) {
        try {
            for (File file : b(g(context))) {
                try {
                    String name = file.getName();
                    if (!name.endsWith("-privacy.data")) {
                        file.delete();
                    } else {
                        String[] strArrSplit = name.split(Constants.ACCEPT_TIME_SEPARATOR_SERVER);
                        if (strArrSplit == null && strArrSplit.length != 2) {
                            file.delete();
                        } else if (Long.parseLong(strArrSplit[0]) <= 0) {
                            file.delete();
                        } else {
                            FileInputStream fileInputStream = new FileInputStream(file);
                            byte[] bArr = new byte[fileInputStream.available()];
                            fileInputStream.read(bArr);
                            if (b(context, new JSONObject(new String(hl.b(context, bArr))))) {
                                file.delete();
                            }
                        }
                    }
                } catch (Throwable th) {
                    th.printStackTrace();
                }
            }
        } catch (Throwable th2) {
            th2.printStackTrace();
        }
    }

    static /* synthetic */ void a(Context context, JSONObject jSONObject, long j2) {
        FileOutputStream fileOutputStream = null;
        try {
            byte[] bArrA = hl.a(context, jSONObject.toString().getBytes());
            String strB = b(j2);
            File file = new File(f(context) + URLConstant.sp + strB);
            if (!file.getParentFile().exists()) {
                file.getParentFile().mkdirs();
            }
            FileOutputStream fileOutputStream2 = new FileOutputStream(file);
            try {
                fileOutputStream2.write(bArrA);
                try {
                    fileOutputStream2.close();
                } catch (Throwable th) {
                    th.printStackTrace();
                }
            } catch (Throwable th2) {
                fileOutputStream = fileOutputStream2;
                th = th2;
                try {
                    th.printStackTrace();
                    if (fileOutputStream != null) {
                        try {
                            fileOutputStream.close();
                        } catch (Throwable th3) {
                            th3.printStackTrace();
                        }
                    }
                } catch (Throwable th4) {
                    if (fileOutputStream != null) {
                        try {
                            fileOutputStream.close();
                        } catch (Throwable th5) {
                            th5.printStackTrace();
                        }
                    }
                    throw th4;
                }
            }
        } catch (Throwable th6) {
            th = th6;
        }
    }

    static /* synthetic */ void b(Context context, String str) {
        if (str == null || str.length() == 0) {
            return;
        }
        try {
            File file = new File(f(context) + URLConstant.sp + str);
            if (file.exists()) {
                file.delete();
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }
}
