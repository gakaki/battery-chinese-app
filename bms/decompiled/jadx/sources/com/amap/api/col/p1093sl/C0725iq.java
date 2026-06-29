package com.amap.api.col.p1093sl;

import android.content.Context;
import android.util.Log;
import com.autonavi.base.amap.mapcore.tools.GLMapStaticValue;
import com.taobao.weex.p023el.parse.Operators;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.util.ArrayList;
import java.util.Iterator;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.iq */
/* JADX INFO: compiled from: Privacy.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0725iq {

    /* JADX INFO: renamed from: a */
    private static volatile b f1637a = b.Unknow;

    /* JADX INFO: renamed from: b */
    private static volatile d f1638b = d.Unknow;

    /* JADX INFO: renamed from: c */
    private static volatile String f1639c = "";

    /* JADX INFO: renamed from: d */
    private static volatile String f1640d = "";

    /* JADX INFO: renamed from: e */
    private static volatile long f1641e = -1;

    /* JADX INFO: renamed from: f */
    private static volatile a f1642f = a.Unknow;

    /* JADX INFO: renamed from: g */
    private static volatile long f1643g = -1;

    /* JADX INFO: renamed from: h */
    private static volatile String f1644h = "";

    /* JADX INFO: renamed from: i */
    private static volatile String f1645i = "";

    /* JADX INFO: renamed from: j */
    private static volatile long f1646j = 0;

    /* JADX INFO: renamed from: k */
    private static volatile long f1647k = 0;

    /* JADX INFO: renamed from: l */
    private static volatile boolean f1648l = false;

    /* JADX INFO: renamed from: m */
    private static volatile boolean f1649m = true;

    /* JADX INFO: renamed from: com.amap.api.col.3sl.iq$d */
    /* JADX INFO: compiled from: Privacy.java */
    public enum d {
        Unknow(-1),
        NotShow(0),
        DidShow(1);


        /* JADX INFO: renamed from: d */
        private int f1680d;

        /* JADX INFO: renamed from: a */
        public final int m2623a() {
            return this.f1680d;
        }

        d(int i) {
            this.f1680d = i;
        }

        /* JADX INFO: renamed from: a */
        public static d m2622a(int i) {
            d dVar = NotShow;
            if (i == dVar.m2623a()) {
                return dVar;
            }
            d dVar2 = DidShow;
            return i == dVar2.m2623a() ? dVar2 : Unknow;
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.iq$b */
    /* JADX INFO: compiled from: Privacy.java */
    public enum b {
        Unknow(-1),
        NotContain(0),
        DidContain(1);


        /* JADX INFO: renamed from: d */
        private int f1664d;

        /* JADX INFO: renamed from: a */
        public final int m2620a() {
            return this.f1664d;
        }

        b(int i) {
            this.f1664d = i;
        }

        /* JADX INFO: renamed from: a */
        public static b m2619a(int i) {
            b bVar = NotContain;
            if (i == bVar.m2620a()) {
                return bVar;
            }
            b bVar2 = DidContain;
            return i == bVar2.m2620a() ? bVar2 : Unknow;
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.iq$a */
    /* JADX INFO: compiled from: Privacy.java */
    public enum a {
        Unknow(-1),
        NotAgree(0),
        DidAgree(1);


        /* JADX INFO: renamed from: d */
        private int f1659d;

        /* JADX INFO: renamed from: a */
        public final int m2618a() {
            return this.f1659d;
        }

        a(int i) {
            this.f1659d = i;
        }

        /* JADX INFO: renamed from: a */
        public static a m2617a(int i) {
            a aVar = NotAgree;
            if (i == aVar.m2618a()) {
                return aVar;
            }
            a aVar2 = DidAgree;
            return i == aVar2.m2618a() ? aVar2 : Unknow;
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.iq$c */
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


        /* JADX INFO: renamed from: j */
        private final int f1675j;

        /* JADX INFO: renamed from: a */
        public final int m2621a() {
            return this.f1675j;
        }

        c(int i) {
            this.f1675j = i;
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m2605a(Context context, boolean z, boolean z2, C0728it c0728it) {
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
        m2601a(context, dVar, bVar, c0728it);
    }

    /* JADX INFO: renamed from: a */
    private static synchronized void m2601a(Context context, d dVar, b bVar, C0728it c0728it) {
        if (context == null || c0728it == null) {
            return;
        }
        if (!f1648l) {
            m2614e(context);
            f1648l = true;
        }
        Boolean bool = Boolean.FALSE;
        if (dVar != f1638b) {
            bool = Boolean.TRUE;
            f1638b = dVar;
        }
        if (bVar != f1637a) {
            bool = Boolean.TRUE;
            f1637a = bVar;
        }
        if (bool.booleanValue()) {
            f1639c = c0728it.m2633a();
            f1640d = c0728it.m2635b();
            long jCurrentTimeMillis = System.currentTimeMillis();
            f1641e = jCurrentTimeMillis;
            f1646j = jCurrentTimeMillis;
            m2613d(context);
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m2604a(Context context, boolean z, C0728it c0728it) {
        a aVar;
        if (z) {
            aVar = a.DidAgree;
        } else {
            aVar = a.NotAgree;
        }
        m2600a(context, aVar, c0728it);
    }

    /* JADX INFO: renamed from: a */
    private static synchronized void m2600a(Context context, a aVar, C0728it c0728it) {
        if (context == null || c0728it == null) {
            return;
        }
        if (!f1648l) {
            m2614e(context);
            f1648l = true;
        }
        Boolean bool = Boolean.FALSE;
        if (aVar != f1642f) {
            Boolean bool2 = Boolean.TRUE;
            f1642f = aVar;
            f1644h = c0728it.m2633a();
            f1645i = c0728it.m2635b();
            long jCurrentTimeMillis = System.currentTimeMillis();
            f1643g = jCurrentTimeMillis;
            f1646j = jCurrentTimeMillis;
            m2613d(context);
        }
    }

    /* JADX INFO: renamed from: a */
    public static synchronized C0726ir m2596a(final Context context, C0728it c0728it) {
        boolean z;
        if (context == null || c0728it == null) {
            return new C0726ir(c.IllegalArgument, c0728it);
        }
        if (!f1648l) {
            m2614e(context);
            f1648l = true;
        }
        C0726ir c0726ir = null;
        if (f1638b != d.DidShow) {
            if (f1638b == d.Unknow) {
                c0726ir = new C0726ir(c.ShowUnknowCode, c0728it);
            } else if (f1638b == d.NotShow) {
                c0726ir = new C0726ir(c.ShowNoShowCode, c0728it);
            }
            z = false;
        } else {
            z = true;
        }
        if (z && f1637a != b.DidContain) {
            if (f1637a == b.Unknow) {
                c0726ir = new C0726ir(c.InfoUnknowCode, c0728it);
            } else if (f1637a == b.NotContain) {
                c0726ir = new C0726ir(c.InfoNotContainCode, c0728it);
            }
            z = false;
        }
        if (z && f1642f != a.DidAgree) {
            if (f1642f == a.Unknow) {
                c0726ir = new C0726ir(c.AgreeUnknowCode, c0728it);
            } else if (f1642f == a.NotAgree) {
                c0726ir = new C0726ir(c.AgreeNotAgreeCode, c0728it);
            }
            z = false;
        }
        if (f1647k != f1646j) {
            final long j = f1646j;
            f1647k = f1646j;
            try {
                final JSONObject jSONObject = new JSONObject();
                jSONObject.put("privacyInfo", f1637a.m2620a());
                jSONObject.put("privacyShow", f1638b.m2623a());
                jSONObject.put("showTime", f1641e);
                jSONObject.put("show2SDK", f1639c);
                jSONObject.put("show2SDKVer", f1640d);
                jSONObject.put("privacyAgree", f1642f.m2618a());
                jSONObject.put("agreeTime", f1643g);
                jSONObject.put("agree2SDK", f1644h);
                jSONObject.put("agree2SDKVer", f1645i);
                final boolean z2 = f1649m;
                C0820md.m3332a().m3341a(new AbstractRunnableC0821me() { // from class: com.amap.api.col.3sl.iq.2
                    @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
                    public final void runTask() {
                        if (z2) {
                            Iterator it = C0725iq.m2608b(C0725iq.m2615f(context)).iterator();
                            while (it.hasNext()) {
                                C0725iq.m2602a(context, ((File) it.next()).getName());
                            }
                        }
                        C0725iq.m2613d(context);
                        C0725iq.m2603a(context, jSONObject, j);
                        boolean zM2611b = C0725iq.m2611b(context, jSONObject);
                        if (zM2611b) {
                            C0725iq.m2610b(context, C0725iq.m2607b(j));
                        }
                        if (z2) {
                            C0725iq.m2609b(context);
                        }
                        if (zM2611b) {
                            return;
                        }
                        C0725iq.m2602a(context, C0725iq.m2607b(j));
                    }
                });
            } catch (Throwable unused) {
            }
        } else if (f1649m) {
            C0820md.m3332a().m3341a(new AbstractRunnableC0821me() { // from class: com.amap.api.col.3sl.iq.1
                @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
                public final void runTask() {
                    Iterator it = C0725iq.m2608b(C0725iq.m2615f(context)).iterator();
                    while (it.hasNext()) {
                        C0725iq.m2602a(context, ((File) it.next()).getName());
                    }
                    C0725iq.m2609b(context);
                }
            });
        }
        f1649m = false;
        String strM2415f = C0716ih.m2415f(context);
        if (strM2415f == null || strM2415f.length() <= 0) {
            c0726ir = new C0726ir(c.InvaildUserKeyCode, c0728it);
            Log.e(c0728it.m2633a(), String.format("获取apikey失败：\nerrorCode : %d\n原因：%s", Integer.valueOf(c0726ir.f1681a.m2621a()), c0726ir.f1682b));
        }
        if (z) {
            c0726ir = new C0726ir(c.SuccessCode, c0728it);
        } else {
            Log.e(c0728it.m2633a(), String.format("隐私合规校验失败：\nerrorCode : %d\n原因：%s", Integer.valueOf(c0726ir.f1681a.m2621a()), c0726ir.f1682b));
        }
        return c0726ir;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: d */
    public static synchronized void m2613d(Context context) {
        if (context == null) {
            return;
        }
        if (!f1648l) {
            m2614e(context);
            f1648l = true;
        }
        try {
            C0773kk.m2981a(context, "AMap.privacy.data", "AMap.privacy.data", String.format("%d&%d&%d&%s&%s&%d&%d&%s&%s&%d&%d", Integer.valueOf(f1637a.m2620a()), Integer.valueOf(f1638b.m2623a()), Long.valueOf(f1641e), f1639c, f1640d, Integer.valueOf(f1642f.m2618a()), Long.valueOf(f1643g), f1644h, f1645i, Long.valueOf(f1646j), Long.valueOf(f1647k)));
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: e */
    private static void m2614e(Context context) {
        String strM2980a;
        if (context == null) {
            return;
        }
        try {
            strM2980a = C0773kk.m2980a(context, "AMap.privacy.data", "AMap.privacy.data");
        } catch (Throwable th) {
            th.printStackTrace();
            strM2980a = null;
        }
        if (strM2980a == null) {
            return;
        }
        String[] strArrSplit = strM2980a.split("&");
        if (strArrSplit.length != 11) {
            return;
        }
        try {
            f1637a = b.m2619a(Integer.parseInt(strArrSplit[0]));
            f1638b = d.m2622a(Integer.parseInt(strArrSplit[1]));
            f1641e = Long.parseLong(strArrSplit[2]);
            f1640d = strArrSplit[3];
            f1640d = strArrSplit[4];
            f1642f = a.m2617a(Integer.parseInt(strArrSplit[5]));
            f1643g = Long.parseLong(strArrSplit[6]);
            f1644h = strArrSplit[7];
            f1645i = strArrSplit[8];
            f1646j = Long.parseLong(strArrSplit[9]);
            f1647k = Long.parseLong(strArrSplit[10]);
        } catch (Throwable th2) {
            th2.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public static boolean m2611b(Context context, JSONObject jSONObject) {
        try {
            C0767ke c0767ke = new C0767ke();
            c0767ke.f1969b = context;
            c0767ke.f1968a = jSONObject;
            new C0784kv();
            C0793ld c0793ldM3057a = C0784kv.m3057a(c0767ke);
            if (c0793ldM3057a == null) {
                return false;
            }
            JSONObject jSONObject2 = new JSONObject(C0729iu.m2657a(c0793ldM3057a.f2185a));
            if (jSONObject2.has("status")) {
                return jSONObject2.getInt("status") == 1;
            }
            return false;
        } catch (Throwable th) {
            th.printStackTrace();
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public static String m2607b(long j) {
        return String.format("%d-%s", Long.valueOf(j), "privacy.data");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: f */
    public static String m2615f(Context context) {
        return context.getFilesDir().getAbsolutePath() + "/AMap/Privacy/Upload";
    }

    /* JADX INFO: renamed from: g */
    private static String m2616g(Context context) {
        return context.getFilesDir().getAbsolutePath() + "/AMap/Privacy/Reload";
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public static ArrayList<File> m2608b(String str) {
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

    /* JADX INFO: renamed from: a */
    static /* synthetic */ void m2602a(Context context, String str) {
        if (str == null || str.length() == 0) {
            return;
        }
        try {
            File file = new File(m2615f(context) + "/" + str);
            if (file.exists()) {
                File file2 = new File(m2616g(context) + "/" + str);
                if (!file2.getParentFile().exists()) {
                    file2.getParentFile().mkdirs();
                }
                file.renameTo(file2);
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: b */
    static /* synthetic */ void m2609b(Context context) {
        try {
            for (File file : m2608b(m2616g(context))) {
                try {
                    String name = file.getName();
                    if (!name.endsWith("-privacy.data")) {
                        file.delete();
                    } else {
                        String[] strArrSplit = name.split(Operators.SUB);
                        if (strArrSplit == null && strArrSplit.length != 2) {
                            file.delete();
                        } else if (Long.parseLong(strArrSplit[0]) <= 0) {
                            file.delete();
                        } else {
                            FileInputStream fileInputStream = new FileInputStream(file);
                            byte[] bArr = new byte[fileInputStream.available()];
                            fileInputStream.read(bArr);
                            if (m2611b(context, new JSONObject(new String(C0773kk.m2993b(context, bArr))))) {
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

    /* JADX INFO: renamed from: a */
    static /* synthetic */ void m2603a(Context context, JSONObject jSONObject, long j) {
        FileOutputStream fileOutputStream = null;
        try {
            byte[] bArrM2990a = C0773kk.m2990a(context, jSONObject.toString().getBytes());
            String strM2607b = m2607b(j);
            File file = new File(m2615f(context) + "/" + strM2607b);
            if (!file.getParentFile().exists()) {
                file.getParentFile().mkdirs();
            }
            FileOutputStream fileOutputStream2 = new FileOutputStream(file);
            try {
                fileOutputStream2.write(bArrM2990a);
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

    /* JADX INFO: renamed from: b */
    static /* synthetic */ void m2610b(Context context, String str) {
        if (str == null || str.length() == 0) {
            return;
        }
        try {
            File file = new File(m2615f(context) + "/" + str);
            if (file.exists()) {
                file.delete();
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }
}
