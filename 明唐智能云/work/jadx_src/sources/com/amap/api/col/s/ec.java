package com.amap.api.col.s;

import com.amap.api.col.s.dq;
import java.io.File;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.json.JSONObject;

/* JADX INFO: compiled from: LogEngine.java */
/* JADX INFO: loaded from: classes.dex */
public final class ec {
    public static void a(String str, byte[] bArr, eb ebVar) throws Throwable {
        dq dqVarA;
        OutputStream outputStreamA = null;
        try {
            if (a(ebVar.a, str)) {
                return;
            }
            File file = new File(ebVar.a);
            if (!file.exists()) {
                file.mkdirs();
            }
            dqVarA = dq.a(file, ebVar.b);
            try {
                dqVarA.a(ebVar.d);
                byte[] bArrB = ebVar.e.b(bArr);
                dq.a aVarB = dqVarA.b(str);
                outputStreamA = aVarB.a();
                outputStreamA.write(bArrB);
                aVarB.b();
                dqVarA.b();
                if (outputStreamA != null) {
                    try {
                        outputStreamA.close();
                    } catch (Throwable th) {
                        th.printStackTrace();
                    }
                }
                try {
                    dqVarA.close();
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
            dqVarA = null;
        }
        if (outputStreamA != null) {
            try {
                outputStreamA.close();
            } catch (Throwable th5) {
                th5.printStackTrace();
            }
        }
        if (dqVarA != null) {
            try {
                dqVarA.close();
                throw th;
            } catch (Throwable th6) {
                th6.printStackTrace();
                throw th;
            }
        }
        throw th;
    }

    public static int a(eb ebVar) {
        dq dqVar = null;
        try {
            try {
                if (ebVar.f.c()) {
                    ebVar.f.a(true);
                    dq dqVarA = dq.a(new File(ebVar.a), ebVar.b);
                    try {
                        ArrayList arrayList = new ArrayList();
                        byte[] bArrA = a(dqVarA, ebVar, arrayList);
                        if (bArrA != null && bArrA.length != 0) {
                            de deVar = new de(bArrA, ebVar.c);
                            dt.a();
                            JSONObject jSONObject = new JSONObject(new String(dt.a(deVar).a));
                            if (jSONObject.has("code") && jSONObject.getInt("code") == 1) {
                                if (ebVar.f != null && bArrA != null) {
                                    ebVar.f.a(bArrA.length);
                                }
                                if (ebVar.f.b() < Integer.MAX_VALUE) {
                                    a(dqVarA, arrayList);
                                } else {
                                    try {
                                        dqVarA.c();
                                    } catch (Throwable th) {
                                        df.c(th, "ofm", "dlo");
                                    }
                                }
                                return bArrA.length;
                            }
                            dqVar = dqVarA;
                        }
                        try {
                            dqVarA.close();
                        } catch (Throwable th2) {
                            th2.printStackTrace();
                        }
                        return -1;
                    } catch (Throwable th3) {
                        th = th3;
                        dqVar = dqVarA;
                        try {
                            df.c(th, "leg", "uts");
                            if (dqVar != null) {
                                dqVar.close();
                            }
                            return -1;
                        } catch (Throwable th4) {
                            if (dqVar != null) {
                                try {
                                    dqVar.close();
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
        if (dqVar != null) {
            dqVar.close();
        }
        return -1;
    }

    private static byte[] a(dq dqVar, eb ebVar, List<String> list) {
        try {
            File fileA = dqVar.a();
            if (fileA != null && fileA.exists()) {
                int length = 0;
                for (String str : fileA.list()) {
                    if (str.contains(".0")) {
                        String str2 = str.split("\\.")[0];
                        byte[] bArrA = eh.a(dqVar, str2);
                        length += bArrA.length;
                        list.add(str2);
                        if (length > ebVar.f.b()) {
                            break;
                        }
                        ebVar.g.b(bArrA);
                    }
                }
                if (length <= 0) {
                    return null;
                }
                return ebVar.g.a();
            }
        } catch (Throwable th) {
            df.c(th, "leg", "gCo");
        }
        return new byte[0];
    }

    private static void a(dq dqVar, List<String> list) {
        if (dqVar != null) {
            try {
                Iterator<String> it = list.iterator();
                while (it.hasNext()) {
                    dqVar.c(it.next());
                }
                dqVar.close();
            } catch (Throwable th) {
                df.c(th, "ofm", "dlo");
            }
        }
    }

    private static boolean a(String str, String str2) {
        try {
            return new File(str, str2 + ".0").exists();
        } catch (Throwable th) {
            df.c(th, "leg", "fet");
            return false;
        }
    }
}
