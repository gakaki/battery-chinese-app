package cn.com.chinatelecom.account.a;

import android.content.Context;
import android.text.TextUtils;
import cn.com.chinatelecom.account.api.Helper;
import cn.com.chinatelecom.account.api.d.g;
import java.net.URLEncoder;
import java.util.Iterator;
import java.util.List;
import java.util.Queue;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class c extends cn.com.chinatelecom.account.api.c.a {
    private static final String b = "c";

    private static void a(Context context, int i) {
        try {
            cn.com.chinatelecom.account.api.d.c.a(context, "key_c_l_l_v", i);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:4:0x000c  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static void a(android.content.Context r3, java.lang.String r4) {
        /*
            r4.hashCode()
            int r0 = r4.hashCode()
            r1 = 0
            r2 = -1
            switch(r0) {
                case 64897: goto L24;
                case 78159: goto L19;
                case 66247144: goto Le;
                default: goto Lc;
            }
        Lc:
            r4 = -1
            goto L2e
        Le:
            java.lang.String r0 = "ERROR"
            boolean r4 = r4.equals(r0)
            if (r4 != 0) goto L17
            goto Lc
        L17:
            r4 = 2
            goto L2e
        L19:
            java.lang.String r0 = "OFF"
            boolean r4 = r4.equals(r0)
            if (r4 != 0) goto L22
            goto Lc
        L22:
            r4 = 1
            goto L2e
        L24:
            java.lang.String r0 = "ALL"
            boolean r4 = r4.equals(r0)
            if (r4 != 0) goto L2d
            goto Lc
        L2d:
            r4 = 0
        L2e:
            switch(r4) {
                case 0: goto L35;
                case 1: goto L34;
                case 2: goto L32;
                default: goto L31;
            }
        L31:
            goto L35
        L32:
            r1 = -1
            goto L35
        L34:
            r1 = -2
        L35:
            a(r3, r1)
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: cn.com.chinatelecom.account.a.c.a(android.content.Context, java.lang.String):void");
    }

    public static void a(Context context, List<String> list) {
        int iB = b(context);
        if (iB == -2) {
            return;
        }
        b(context, list, iB);
    }

    private static int b(Context context) {
        try {
            return cn.com.chinatelecom.account.api.d.c.b(context, "key_c_l_l_v", 0);
        } catch (Throwable th) {
            th.printStackTrace();
            return 0;
        }
    }

    private static String b(Context context, String str) {
        return a.a(context, g.c(), str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String b(Context context, Queue<String> queue) {
        JSONArray jSONArray = new JSONArray();
        String string = jSONArray.toString();
        if (!queue.isEmpty()) {
            Iterator<String> it = queue.iterator();
            while (it.hasNext()) {
                try {
                    jSONArray.put(new JSONObject(it.next()));
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }
        if (jSONArray.length() <= 0) {
            return "";
        }
        String string2 = jSONArray.toString();
        if (!TextUtils.isEmpty(string2)) {
            try {
                string = URLEncoder.encode(Helper.guulam(context, string2), "UTF-8");
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
        return b(context, string);
    }

    private static void b(final Context context, final List<String> list, final int i) {
        a(new Runnable() { // from class: cn.com.chinatelecom.account.a.c.1
            @Override // java.lang.Runnable
            public void run() throws JSONException {
                try {
                    Queue queueC = c.c(context, list, i);
                    if (queueC.isEmpty()) {
                        return;
                    }
                    String strB = c.b(context, (Queue<String>) queueC);
                    JSONObject jSONObject = null;
                    int i2 = -1;
                    try {
                        if (!TextUtils.isEmpty(strB)) {
                            JSONObject jSONObject2 = new JSONObject(strB);
                            try {
                                i2 = jSONObject2.getInt("code");
                                jSONObject = jSONObject2;
                            } catch (Exception e) {
                                e = e;
                                jSONObject = jSONObject2;
                                e.printStackTrace();
                            }
                        }
                    } catch (Exception e2) {
                        e = e2;
                    }
                    if (jSONObject == null || i2 != 0) {
                        c.b(context, (Queue<String>) queueC, i);
                    } else {
                        c.c(context);
                        queueC.clear();
                    }
                } catch (Throwable th) {
                    th.printStackTrace();
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(Context context, Queue<String> queue, int i) throws Throwable {
        String strEneulret;
        JSONObject jSONObject;
        JSONArray jSONArray = new JSONArray();
        if (queue != null && !queue.isEmpty()) {
            Iterator<String> it = queue.iterator();
            int i2 = 0;
            while (it.hasNext()) {
                try {
                    jSONObject = new JSONObject(it.next());
                } catch (Exception e) {
                    e.printStackTrace();
                }
                if (i != -1 || jSONObject.getInt("rt") != 0) {
                    jSONArray.put(jSONObject);
                    i2++;
                    if (i2 > 10) {
                        break;
                    }
                }
            }
        }
        if (jSONArray.length() > 0) {
            try {
                strEneulret = Helper.eneulret(jSONArray.toString());
            } catch (Exception e2) {
                e2.printStackTrace();
                strEneulret = null;
            }
        } else {
            strEneulret = "";
        }
        if (TextUtils.isEmpty(strEneulret)) {
            return;
        }
        b.a(context, strEneulret);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:20:0x004c A[Catch: all -> 0x0083, TryCatch #1 {, blocks: (B:4:0x0003, B:6:0x0014, B:7:0x0021, B:10:0x002f, B:12:0x0035, B:13:0x003c, B:14:0x003f, B:17:0x0046, B:20:0x004c, B:21:0x0050, B:23:0x0056, B:24:0x005c, B:26:0x0069, B:29:0x006e, B:32:0x0077, B:34:0x007d, B:31:0x0074), top: B:43:0x0003, inners: #0, #2 }] */
    /* JADX WARN: Removed duplicated region for block: B:30:0x0072  */
    /* JADX WARN: Removed duplicated region for block: B:34:0x007d A[Catch: all -> 0x0083, LOOP:2: B:32:0x0077->B:34:0x007d, LOOP_END, TRY_LEAVE, TryCatch #1 {, blocks: (B:4:0x0003, B:6:0x0014, B:7:0x0021, B:10:0x002f, B:12:0x0035, B:13:0x003c, B:14:0x003f, B:17:0x0046, B:20:0x004c, B:21:0x0050, B:23:0x0056, B:24:0x005c, B:26:0x0069, B:29:0x006e, B:32:0x0077, B:34:0x007d, B:31:0x0074), top: B:43:0x0003, inners: #0, #2 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static synchronized java.util.Queue<java.lang.String> c(android.content.Context r7, java.util.List<java.lang.String> r8, int r9) {
        /*
            java.lang.Class<cn.com.chinatelecom.account.a.c> r0 = cn.com.chinatelecom.account.a.c.class
            monitor-enter(r0)
            java.util.concurrent.ConcurrentLinkedQueue r1 = new java.util.concurrent.ConcurrentLinkedQueue     // Catch: java.lang.Throwable -> L83
            r1.<init>()     // Catch: java.lang.Throwable -> L83
            java.lang.String r2 = cn.com.chinatelecom.account.a.b.a(r7)     // Catch: java.lang.Throwable -> L83
            boolean r3 = android.text.TextUtils.isEmpty(r2)     // Catch: java.lang.Throwable -> L83
            r4 = 10
            if (r3 != 0) goto L49
            byte[] r2 = cn.com.chinatelecom.account.api.a.c.a(r2)     // Catch: java.lang.Throwable -> L83
            byte[] r2 = cn.com.chinatelecom.account.api.Helper.dneulret(r2)     // Catch: java.lang.Throwable -> L83
            java.lang.String r3 = new java.lang.String     // Catch: java.lang.Throwable -> L83
            r3.<init>(r2)     // Catch: java.lang.Throwable -> L83
            org.json.JSONArray r2 = new org.json.JSONArray     // Catch: java.lang.Exception -> L45 java.lang.Throwable -> L83
            r2.<init>(r3)     // Catch: java.lang.Exception -> L45 java.lang.Throwable -> L83
            int r3 = r2.length()     // Catch: java.lang.Exception -> L45 java.lang.Throwable -> L83
            r5 = 0
        L2b:
            if (r5 >= r3) goto L3f
            if (r5 > r4) goto L3f
            org.json.JSONObject r6 = r2.getJSONObject(r5)     // Catch: java.lang.Exception -> L45 java.lang.Throwable -> L83
            if (r6 == 0) goto L3c
            java.lang.String r6 = r6.toString()     // Catch: java.lang.Exception -> L45 java.lang.Throwable -> L83
            r1.add(r6)     // Catch: java.lang.Exception -> L45 java.lang.Throwable -> L83
        L3c:
            int r5 = r5 + 1
            goto L2b
        L3f:
            java.lang.String r2 = ""
            cn.com.chinatelecom.account.a.b.a(r7, r2)     // Catch: java.lang.Exception -> L45 java.lang.Throwable -> L83
            goto L49
        L45:
            r7 = move-exception
            r7.printStackTrace()     // Catch: java.lang.Throwable -> L83
        L49:
            r7 = -1
            if (r9 != r7) goto L72
            java.util.Iterator r7 = r8.iterator()     // Catch: java.lang.Throwable -> L83
        L50:
            boolean r8 = r7.hasNext()     // Catch: java.lang.Throwable -> L83
            if (r8 == 0) goto L77
            java.lang.Object r8 = r7.next()     // Catch: java.lang.Throwable -> L83
            java.lang.String r8 = (java.lang.String) r8     // Catch: java.lang.Throwable -> L83
            org.json.JSONObject r9 = new org.json.JSONObject     // Catch: java.lang.Exception -> L6d java.lang.Throwable -> L83
            r9.<init>(r8)     // Catch: java.lang.Exception -> L6d java.lang.Throwable -> L83
            java.lang.String r2 = "rt"
            int r9 = r9.getInt(r2)     // Catch: java.lang.Exception -> L6d java.lang.Throwable -> L83
            if (r9 == 0) goto L50
            r1.add(r8)     // Catch: java.lang.Exception -> L6d java.lang.Throwable -> L83
            goto L50
        L6d:
            r8 = move-exception
            r8.printStackTrace()     // Catch: java.lang.Throwable -> L83
            goto L50
        L72:
            if (r9 != 0) goto L77
            r1.addAll(r8)     // Catch: java.lang.Throwable -> L83
        L77:
            int r7 = r1.size()     // Catch: java.lang.Throwable -> L83
            if (r7 <= r4) goto L81
            r1.poll()     // Catch: java.lang.Throwable -> L83
            goto L77
        L81:
            monitor-exit(r0)
            return r1
        L83:
            r7 = move-exception
            monitor-exit(r0)     // Catch: java.lang.Throwable -> L83
            throw r7
        */
        throw new UnsupportedOperationException("Method not decompiled: cn.com.chinatelecom.account.a.c.c(android.content.Context, java.util.List, int):java.util.Queue");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void c(Context context) throws Throwable {
        b.a(context, "");
    }
}
