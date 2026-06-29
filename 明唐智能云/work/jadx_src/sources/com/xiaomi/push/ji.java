package com.xiaomi.push;

/* JADX INFO: loaded from: classes2.dex */
public class ji {
    private static int a = Integer.MAX_VALUE;

    public static void a(jf jfVar, byte b) {
        a(jfVar, b, a);
    }

    public static void a(jf jfVar, byte b, int i) throws iz {
        if (i <= 0) {
            throw new iz("Maximum skip depth exceeded");
        }
        int i2 = 0;
        switch (b) {
            case 2:
                jfVar.mo761a();
                return;
            case 3:
                jfVar.a();
                return;
            case 4:
                jfVar.mo748a();
                return;
            case 5:
            case 7:
            case 9:
            default:
                return;
            case 6:
                jfVar.mo758a();
                return;
            case 8:
                jfVar.mo749a();
                return;
            case 10:
                jfVar.mo750a();
                return;
            case 11:
                jfVar.mo757a();
                return;
            case 12:
                jfVar.mo755a();
                while (true) {
                    jc jcVarMo751a = jfVar.mo751a();
                    if (jcVarMo751a.a == 0) {
                        jfVar.f();
                        return;
                    } else {
                        a(jfVar, jcVarMo751a.a, i - 1);
                        jfVar.g();
                    }
                }
                break;
            case 13:
                je jeVarMo753a = jfVar.mo753a();
                while (i2 < jeVarMo753a.f1272a) {
                    int i3 = i - 1;
                    a(jfVar, jeVarMo753a.a, i3);
                    a(jfVar, jeVarMo753a.b, i3);
                    i2++;
                }
                jfVar.h();
                return;
            case 14:
                jj jjVarMo754a = jfVar.mo754a();
                while (i2 < jjVarMo754a.f1273a) {
                    a(jfVar, jjVarMo754a.a, i - 1);
                    i2++;
                }
                jfVar.j();
                return;
            case 15:
                jd jdVarMo752a = jfVar.mo752a();
                while (i2 < jdVarMo752a.f1271a) {
                    a(jfVar, jdVarMo752a.a, i - 1);
                    i2++;
                }
                jfVar.i();
                return;
        }
    }
}
