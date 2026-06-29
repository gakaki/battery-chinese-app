package com.amap.api.col.p1093sl;

import android.app.Activity;
import android.content.Context;
import android.content.res.AssetManager;
import android.content.res.Resources;
import android.content.res.XmlResourceParser;
import android.os.Environment;
import android.util.DisplayMetrics;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import java.io.File;
import java.io.FileOutputStream;
import java.io.FilenameFilter;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Field;

/* JADX INFO: renamed from: com.amap.api.col.3sl.fc */
/* JADX INFO: compiled from: ServiceUtils.java */
/* JADX INFO: loaded from: classes.dex */
public class C0630fc {

    /* JADX INFO: renamed from: b */
    private static AssetManager f1006b = null;

    /* JADX INFO: renamed from: c */
    private static Resources f1007c = null;

    /* JADX INFO: renamed from: d */
    private static Resources f1008d = null;

    /* JADX INFO: renamed from: e */
    private static boolean f1009e = true;

    /* JADX INFO: renamed from: f */
    private static Context f1010f = null;

    /* JADX INFO: renamed from: g */
    private static String f1011g = "amap_resource";

    /* JADX INFO: renamed from: h */
    private static String f1012h = "1_0_0";

    /* JADX INFO: renamed from: j */
    private static String f1014j = ".jar";

    /* JADX INFO: renamed from: k */
    private static String f1015k = f1011g + f1012h + f1014j;

    /* JADX INFO: renamed from: i */
    private static String f1013i = ".png";

    /* JADX INFO: renamed from: l */
    private static String f1016l = f1011g + f1012h + f1013i;

    /* JADX INFO: renamed from: m */
    private static String f1017m = "";

    /* JADX INFO: renamed from: n */
    private static String f1018n = f1017m + f1015k;

    /* JADX INFO: renamed from: o */
    private static Resources.Theme f1019o = null;

    /* JADX INFO: renamed from: p */
    private static Resources.Theme f1020p = null;

    /* JADX INFO: renamed from: q */
    private static Field f1021q = null;

    /* JADX INFO: renamed from: r */
    private static Field f1022r = null;

    /* JADX INFO: renamed from: s */
    private static Activity f1023s = null;

    /* JADX INFO: renamed from: a */
    public static int f1005a = -1;

    /* JADX INFO: renamed from: a */
    public static boolean m1812a(Context context) {
        try {
            f1010f = context;
            File fileM1813b = m1813b(context);
            if (fileM1813b != null) {
                f1017m = fileM1813b.getAbsolutePath() + "/";
            }
            f1018n = f1017m + f1015k;
            if (!f1009e) {
                return true;
            }
            if (!m1817c(context)) {
                return false;
            }
            AssetManager assetManagerM1807a = m1807a(f1018n);
            f1006b = assetManagerM1807a;
            f1007c = m1809a(context, assetManagerM1807a);
        } catch (Throwable th) {
            th.printStackTrace();
        }
        return true;
    }

    /* JADX INFO: renamed from: b */
    private static File m1813b(Context context) {
        File filesDir;
        try {
            if (context == null) {
                if (context != null) {
                    context.getFilesDir();
                }
                return null;
            }
            try {
                if (Environment.getExternalStorageState().equals("mounted") && Environment.getExternalStorageDirectory().canWrite()) {
                    filesDir = context.getExternalFilesDir("LBS");
                } else {
                    filesDir = context.getFilesDir();
                }
                if (filesDir == null && context != null) {
                    context.getFilesDir();
                }
                return filesDir;
            } catch (Exception e) {
                e.printStackTrace();
                if (0 != 0 || context == null) {
                    return null;
                }
                return context.getFilesDir();
            }
        } catch (Throwable th) {
            if (0 == 0 && context != null) {
                context.getFilesDir();
            }
            throw th;
        }
    }

    /* JADX INFO: renamed from: a */
    public static Resources m1808a() {
        Resources resources = f1007c;
        return resources == null ? f1010f.getResources() : resources;
    }

    /* JADX INFO: renamed from: a */
    private static Resources m1809a(Context context, AssetManager assetManager) {
        DisplayMetrics displayMetrics = new DisplayMetrics();
        displayMetrics.setToDefaults();
        return new Resources(assetManager, displayMetrics, context.getResources().getConfiguration());
    }

    /* JADX INFO: renamed from: a */
    private static AssetManager m1807a(String str) {
        AssetManager assetManager = null;
        try {
            Class<?> cls = Class.forName("android.content.res.AssetManager");
            AssetManager assetManager2 = (AssetManager) cls.getConstructor(null).newInstance(null);
            try {
                cls.getDeclaredMethod("addAssetPath", String.class).invoke(assetManager2, str);
                return assetManager2;
            } catch (Throwable th) {
                th = th;
                assetManager = assetManager2;
                C0759jx.m2895c(th, "ResourcesUtil", "getAssetManager(String apkPath)");
                return assetManager;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    /* JADX INFO: renamed from: c */
    private static boolean m1817c(Context context) {
        m1819d(context);
        InputStream inputStreamOpen = null;
        try {
            inputStreamOpen = context.getResources().getAssets().open(f1016l);
            if (m1815b(inputStreamOpen)) {
                return true;
            }
            m1820e();
            OutputStream outputStreamM1811a = m1811a(inputStreamOpen);
            if (inputStreamOpen != null) {
                try {
                    inputStreamOpen.close();
                } catch (IOException e) {
                    e.printStackTrace();
                    C0759jx.m2895c(e, "ResourcesUtil", "copyResourceJarToAppFilesDir(Context ctx)");
                }
            }
            outputStreamM1811a.close();
            return true;
        } catch (Throwable th) {
            try {
                th.printStackTrace();
                C0759jx.m2895c(th, "ResourcesUtil", "copyResourceJarToAppFilesDir(Context ctx)");
                if (inputStreamOpen == null) {
                    return false;
                }
                try {
                    inputStreamOpen.close();
                    return false;
                } catch (IOException e2) {
                    e2.printStackTrace();
                    C0759jx.m2895c(e2, "ResourcesUtil", "copyResourceJarToAppFilesDir(Context ctx)");
                    return false;
                }
            } finally {
                if (inputStreamOpen != null) {
                    try {
                        inputStreamOpen.close();
                    } catch (IOException e3) {
                        e3.printStackTrace();
                        C0759jx.m2895c(e3, "ResourcesUtil", "copyResourceJarToAppFilesDir(Context ctx)");
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private static OutputStream m1811a(InputStream inputStream) throws IOException {
        FileOutputStream fileOutputStream = new FileOutputStream(new File(f1017m, f1015k));
        byte[] bArr = new byte[1024];
        while (true) {
            int i = inputStream.read(bArr);
            if (i <= 0) {
                return fileOutputStream;
            }
            fileOutputStream.write(bArr, 0, i);
        }
    }

    /* JADX INFO: renamed from: b */
    private static boolean m1815b(InputStream inputStream) throws IOException {
        File file = new File(f1018n);
        long length = file.length();
        int iAvailable = inputStream.available();
        if (!file.exists() || length != iAvailable) {
            return false;
        }
        inputStream.close();
        return true;
    }

    /* JADX INFO: renamed from: e */
    private static void m1820e() {
        File[] fileArrListFiles = new File(f1017m).listFiles(new a());
        if (fileArrListFiles == null || fileArrListFiles.length <= 0) {
            return;
        }
        for (File file : fileArrListFiles) {
            file.delete();
        }
    }

    /* JADX INFO: renamed from: d */
    private static void m1819d(Context context) {
        f1017m = context.getFilesDir().getAbsolutePath();
        f1018n = f1017m + "/" + f1015k;
    }

    /* JADX INFO: renamed from: a */
    public static View m1810a(Context context, int i) {
        XmlResourceParser xml = m1808a().getXml(i);
        View viewInflate = null;
        if (!f1009e) {
            return LayoutInflater.from(context).inflate(xml, (ViewGroup) null);
        }
        try {
            int i2 = f1005a;
            if (i2 == -1) {
                i2 = 0;
            }
            viewInflate = LayoutInflater.from(new C0629fb(context, i2, C0630fc.class.getClassLoader())).inflate(xml, (ViewGroup) null);
        } finally {
            try {
            } finally {
            }
        }
        return viewInflate;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.fc$a */
    /* JADX INFO: compiled from: ServiceUtils.java */
    static class a implements FilenameFilter {
        a() {
        }

        @Override // java.io.FilenameFilter
        public final boolean accept(File file, String str) {
            StringBuilder sb = new StringBuilder();
            sb.append(C0630fc.f1012h);
            sb.append(C0630fc.f1014j);
            return str.startsWith(C0630fc.f1011g) && !str.endsWith(sb.toString());
        }
    }
}
