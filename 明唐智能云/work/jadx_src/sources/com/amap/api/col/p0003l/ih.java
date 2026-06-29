package com.amap.api.col.p0003l;

import com.amap.api.col.p0003l.ht;
import java.io.File;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.json.JSONObject;

/* JADX INFO: compiled from: LogEngine.java */
/* JADX INFO: loaded from: classes.dex */
public final class ih {
    public static void a(String str, byte[] bArr, ig igVar) throws Throwable {
        ht htVarA;
        OutputStream outputStreamA = null;
        try {
            if (a(igVar.a, str)) {
                return;
            }
            File file = new File(igVar.a);
            if (!file.exists()) {
                file.mkdirs();
            }
            htVarA = ht.a(file, igVar.b);
            try {
                htVarA.a(igVar.d);
                byte[] bArrB = igVar.e.b(bArr);
                ht.a aVarB = htVarA.b(str);
                outputStreamA = aVarB.a();
                outputStreamA.write(bArrB);
                aVarB.b();
                htVarA.c();
                if (outputStreamA != null) {
                    try {
                        outputStreamA.close();
                    } catch (Throwable th) {
                        th.printStackTrace();
                    }
                }
                try {
                    htVarA.close();
                    return;
                } catch (Throwable th2) {
                    th2.printStackTrace();
                    return;
                }
            } catch (Throwable th3) {
                th = th3;
            }
        } catch (Throwable th4) {
            th = th4;
            htVarA = null;
        }
        if (outputStreamA != null) {
            try {
                outputStreamA.close();
            } catch (Throwable th5) {
                th5.printStackTrace();
            }
        }
        if (htVarA != null) {
            try {
                htVarA.close();
                throw th;
            } catch (Throwable th6) {
                th6.printStackTrace();
                throw th;
            }
        }
        throw th;
    }

    public static int a(ig igVar) {
        ht htVar = null;
        try {
            try {
                if (igVar.f.d()) {
                    igVar.f.a_(true);
                    ht htVarA = ht.a(new File(igVar.a), igVar.b);
                    try {
                        ArrayList arrayList = new ArrayList();
                        byte[] bArrA = a(htVarA, igVar, arrayList);
                        if (bArrA != null && bArrA.length != 0) {
                            gx gxVar = new gx(bArrA, igVar.c);
                            hw.a();
                            JSONObject jSONObject = new JSONObject(new String(hw.a(gxVar).a));
                            if (jSONObject.has("code") && jSONObject.getInt("code") == 1) {
                                if (igVar.f != null && bArrA != null) {
                                    igVar.f.a_(bArrA.length);
                                }
                                if (igVar.f.a() < Integer.MAX_VALUE) {
                                    a(htVarA, arrayList);
                                } else {
                                    try {
                                        htVarA.d();
                                    } catch (Throwable th) {
                                        gy.b(th, "ofm", "dlo");
                                    }
                                }
                                return bArrA.length;
                            }
                            htVar = htVarA;
                        }
                        try {
                            htVarA.close();
                        } catch (Throwable th2) {
                            th2.printStackTrace();
                        }
                        return -1;
                    } catch (Throwable th3) {
                        th = th3;
                        htVar = htVarA;
                        try {
                            gy.b(th, "leg", "uts");
                            if (htVar != null) {
                                htVar.close();
                            }
                            return -1;
                        } catch (Throwable th4) {
                            if (htVar != null) {
                                try {
                                    htVar.close();
                                } catch (Throwable th5) {
                                    th5.printStackTrace();
                                }
                            }
                            throw th4;
                        }
                    }
                }
            } catch (Throwable th6) {
                th6.printStackTrace();
            }
        } catch (Throwable th7) {
            th = th7;
        }
        if (htVar != null) {
            htVar.close();
        }
        return -1;
    }

    private static byte[] a(ht htVar, ig igVar, List<String> list) {
        try {
            File fileB = htVar.b();
            if (fileB != null && fileB.exists()) {
                int length = 0;
                for (String str : fileB.list()) {
                    if (str.contains(".0")) {
                        String str2 = str.split("\\.")[0];
                        byte[] bArrA = in.a(htVar, str2);
                        length += bArrA.length;
                        list.add(str2);
                        if (length > igVar.f.a()) {
                            break;
                        }
                        igVar.g.b(bArrA);
                    }
                }
                if (length <= 0) {
                    return null;
                }
                return igVar.g.a();
            }
        } catch (Throwable th) {
            gy.b(th, "leg", "gCo");
        }
        return new byte[0];
    }

    private static void a(ht htVar, List<String> list) {
        if (htVar != null) {
            try {
                Iterator<String> it = list.iterator();
                while (it.hasNext()) {
                    htVar.c(it.next());
                }
                htVar.close();
            } catch (Throwable th) {
                gy.b(th, "ofm", "dlo");
            }
        }
    }

    private static boolean a(String str, String str2) {
        try {
            return new File(str, str2 + ".0").exists();
        } catch (Throwable th) {
            gy.b(th, "leg", "fet");
            return false;
        }
    }
}
