package com.getui.gtc.base.log.a;

import android.content.Context;
import com.getui.gtc.base.log.ILogController;
import com.getui.gtc.base.log.ILogFormatter;
import java.util.Collections;
import java.util.List;
import org.mozilla.universalchardet.prober.HebrewProber;

/* JADX INFO: loaded from: classes.dex */
public class a implements ILogController {
    private static List<String> b;
    private String a = "sdk.debug";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Context f485c;
    private final ILogFormatter d;
    private boolean e;

    public a(Context context, ILogFormatter iLogFormatter) {
        this.f485c = context;
        this.d = (ILogFormatter) com.getui.gtc.base.log.e.a.a(iLogFormatter);
        a(this.a);
    }

    /* JADX WARN: Can't wrap try/catch for region: R(8:(2:43|6)(4:7|(1:9)(2:10|(1:12)(1:13))|14|(2:49|38)(2:18|19))|41|20|(4:23|(1:60)(3:56|29|61)|57|21)|53|(3:45|32|52)(1:50)|38|3) */
    /* JADX WARN: Removed duplicated region for block: B:45:0x00a4 A[EXC_TOP_SPLITTER, PHI: r4
      0x00a4: PHI (r4v5 java.io.InputStream) = (r4v4 java.io.InputStream), (r4v6 java.io.InputStream) binds: [B:36:0x00ab, B:31:0x00a2] A[DONT_GENERATE, DONT_INLINE], SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:51:0x00ae A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static java.util.List<java.lang.String> a(android.content.Context r9) {
        /*
            java.util.ArrayList r0 = new java.util.ArrayList
            r0.<init>()
            java.lang.StringBuilder r1 = new java.lang.StringBuilder
            r1.<init>()
            java.lang.String r2 = r9.getPackageName()
            r1.append(r2)
            java.lang.String r2 = ".properties"
            r1.append(r2)
            java.lang.String r1 = r1.toString()
            java.io.File r2 = com.getui.gtc.base.util.CommonUtil.getExternalFilesDir(r9)
            r3 = 0
        L1f:
            r4 = 4
            if (r3 >= r4) goto Lb2
            if (r3 != 0) goto L2d
            android.content.res.AssetManager r4 = r9.getAssets()     // Catch: java.lang.Throwable -> Laa
            java.io.InputStream r4 = r4.open(r1)     // Catch: java.lang.Throwable -> Laa
            goto L70
        L2d:
            r4 = 1
            if (r3 != r4) goto L36
            java.io.File r4 = new java.io.File     // Catch: java.lang.Throwable -> Laa
            r4.<init>(r2, r1)     // Catch: java.lang.Throwable -> Laa
            goto L5e
        L36:
            r4 = 2
            if (r3 != r4) goto L43
            java.io.File r4 = new java.io.File     // Catch: java.lang.Throwable -> Laa
            java.io.File r5 = r9.getFilesDir()     // Catch: java.lang.Throwable -> Laa
            r4.<init>(r5, r1)     // Catch: java.lang.Throwable -> Laa
            goto L5e
        L43:
            java.lang.StringBuilder r4 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> Laa
            r4.<init>()     // Catch: java.lang.Throwable -> Laa
            java.lang.String r5 = r9.getPackageName()     // Catch: java.lang.Throwable -> Laa
            r4.append(r5)     // Catch: java.lang.Throwable -> Laa
            java.lang.String r5 = "-online.properties"
            r4.append(r5)     // Catch: java.lang.Throwable -> Laa
            java.lang.String r4 = r4.toString()     // Catch: java.lang.Throwable -> Laa
            java.io.File r5 = new java.io.File     // Catch: java.lang.Throwable -> Laa
            r5.<init>(r2, r4)     // Catch: java.lang.Throwable -> Laa
            r4 = r5
        L5e:
            boolean r5 = r4.exists()     // Catch: java.lang.Throwable -> Laa
            if (r5 == 0) goto Lae
            boolean r5 = r4.canRead()     // Catch: java.lang.Throwable -> Laa
            if (r5 == 0) goto Lae
            java.io.FileInputStream r5 = new java.io.FileInputStream     // Catch: java.lang.Throwable -> Laa
            r5.<init>(r4)     // Catch: java.lang.Throwable -> Laa
            r4 = r5
        L70:
            java.util.Properties r5 = new java.util.Properties     // Catch: java.lang.Throwable -> La8
            r5.<init>()     // Catch: java.lang.Throwable -> La8
            r5.load(r4)     // Catch: java.lang.Throwable -> La8
            java.util.Enumeration r6 = r5.keys()     // Catch: java.lang.Throwable -> La8
        L7c:
            boolean r7 = r6.hasMoreElements()     // Catch: java.lang.Throwable -> La8
            if (r7 == 0) goto La2
            java.lang.Object r7 = r6.nextElement()     // Catch: java.lang.Throwable -> La8
            java.lang.String r7 = (java.lang.String) r7     // Catch: java.lang.Throwable -> La8
            java.lang.String r8 = r5.getProperty(r7)     // Catch: java.lang.Throwable -> La8
            if (r8 == 0) goto L7c
            java.lang.String r8 = r8.trim()     // Catch: java.lang.Throwable -> La8
            boolean r8 = java.lang.Boolean.parseBoolean(r8)     // Catch: java.lang.Throwable -> La8
            if (r8 == 0) goto L7c
            boolean r8 = r0.contains(r7)     // Catch: java.lang.Throwable -> La8
            if (r8 != 0) goto L7c
            r0.add(r7)     // Catch: java.lang.Throwable -> La8
            goto L7c
        La2:
            if (r4 == 0) goto Lae
        La4:
            r4.close()     // Catch: java.io.IOException -> Lae
            goto Lae
        La8:
            goto Lab
        Laa:
            r4 = 0
        Lab:
            if (r4 == 0) goto Lae
            goto La4
        Lae:
            int r3 = r3 + 1
            goto L1f
        Lb2:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.getui.gtc.base.log.a.a.a(android.content.Context):java.util.List");
    }

    private static boolean a(Context context, String str) {
        try {
            if (b == null) {
                synchronized (a.class) {
                    if (b == null) {
                        b = Collections.unmodifiableList(a(context));
                    }
                }
            }
            return b.contains(str);
        } catch (Throwable unused) {
            return false;
        }
    }

    public final void a(String str) {
        this.a = str;
        this.e = a(this.f485c, str);
    }

    @Override // com.getui.gtc.base.log.ILogController
    public boolean isLoggable(int i, String str) {
        int i2 = i & HebrewProber.NORMAL_NUN;
        if (i2 == 0 || i2 == 32) {
            return this.e;
        }
        return false;
    }

    @Override // com.getui.gtc.base.log.ILogController
    public void log(int i, String str, String str2, Throwable th) {
        if ((i & HebrewProber.NORMAL_NUN) != 0) {
            i &= 15;
        }
        this.d.log(i, str, str2, th);
    }
}
