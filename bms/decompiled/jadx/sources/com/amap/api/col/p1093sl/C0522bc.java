package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import java.io.File;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: renamed from: com.amap.api.col.3sl.bc */
/* JADX INFO: compiled from: OfflineMapDataVerify.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0522bc extends Thread {

    /* JADX INFO: renamed from: a */
    private Context f408a;

    /* JADX INFO: renamed from: b */
    private C0534bo f409b;

    public C0522bc(Context context) {
        this.f408a = context;
        this.f409b = C0534bo.m1143a(context);
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public final void run() {
        try {
            m1071a();
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    private static C0529bj m1069a(File file) throws Throwable {
        String strM1533a = C0598dy.m1533a(file);
        C0529bj c0529bj = new C0529bj();
        c0529bj.m1124b(strM1533a);
        return c0529bj;
    }

    /* JADX INFO: renamed from: a */
    private void m1071a() {
        C0529bj c0529bjM1070a;
        String strM1202b;
        int iIndexOf;
        boolean z;
        String strM1202b2;
        int iIndexOf2;
        String strM1202b3;
        int iIndexOf3;
        ArrayList<String> arrayList = new ArrayList<>();
        ArrayList<C0529bj> arrayListM1150a = this.f409b.m1150a();
        m1072a(arrayList, "vmap/");
        m1072a(arrayList, "map/");
        m1075b(arrayList, "map/");
        ArrayList<String> arrayListM1074b = m1074b();
        for (C0529bj c0529bj : arrayListM1150a) {
            if (c0529bj != null && c0529bj.m1130c() != null) {
                if (c0529bj.f445l == 4 || c0529bj.f445l == 7) {
                    boolean zContains = arrayList.contains(c0529bj.m1137h());
                    if (!zContains && (strM1202b = C0542bw.m1202b(c0529bj.m1135f())) != null && (iIndexOf = arrayList.indexOf(strM1202b)) != -1) {
                        arrayList.set(iIndexOf, c0529bj.m1137h());
                    } else if (!zContains) {
                        this.f409b.m1154b(c0529bj);
                    }
                } else if (c0529bj.f445l == 0 || c0529bj.f445l == 1) {
                    z = arrayListM1074b.contains(c0529bj.m1134e()) || arrayListM1074b.contains(c0529bj.m1137h());
                    if (!z && (strM1202b2 = C0542bw.m1202b(c0529bj.m1135f())) != null && (iIndexOf2 = arrayListM1074b.indexOf(strM1202b2)) != -1) {
                        arrayListM1074b.set(iIndexOf2, c0529bj.m1137h());
                    } else if (!z) {
                        this.f409b.m1154b(c0529bj);
                    }
                } else if (c0529bj.f445l == 3 && c0529bj.m1136g() != 0) {
                    z = arrayListM1074b.contains(c0529bj.m1134e()) || arrayListM1074b.contains(c0529bj.m1137h());
                    if (!z && (strM1202b3 = C0542bw.m1202b(c0529bj.m1135f())) != null && (iIndexOf3 = arrayListM1074b.indexOf(strM1202b3)) != -1) {
                        arrayListM1074b.set(iIndexOf3, c0529bj.m1137h());
                    } else if (!z) {
                        this.f409b.m1154b(c0529bj);
                    }
                }
            }
        }
        for (String str : arrayList) {
            if (!m1073a(str, arrayListM1150a) && (c0529bjM1070a = m1070a(str)) != null) {
                this.f409b.m1151a(c0529bjM1070a);
            }
        }
        C0518az c0518azM1012a = C0518az.m1012a(this.f408a);
        if (c0518azM1012a != null) {
            c0518azM1012a.m1037b();
        }
    }

    /* JADX INFO: renamed from: a */
    private C0529bj m1070a(String str) throws Throwable {
        if (str.equals("quanguo")) {
            str = "quanguogaiyaotu";
        }
        C0518az c0518azM1012a = C0518az.m1012a(this.f408a);
        C0529bj c0529bjM1069a = null;
        if (c0518azM1012a != null) {
            String strM1051g = c0518azM1012a.m1051g(str);
            File[] fileArrListFiles = new File(C0598dy.m1568c(this.f408a)).listFiles();
            if (fileArrListFiles == null) {
                return null;
            }
            for (File file : fileArrListFiles) {
                if ((file.getName().contains(strM1051g) || file.getName().contains(str)) && file.getName().endsWith(".zip.tmp.dt")) {
                    c0529bjM1069a = m1069a(file);
                    if (c0529bjM1069a.m1130c() != null) {
                        return c0529bjM1069a;
                    }
                }
            }
        }
        return c0529bjM1069a;
    }

    /* JADX INFO: renamed from: a */
    private static boolean m1073a(String str, ArrayList<C0529bj> arrayList) {
        Iterator<C0529bj> it = arrayList.iterator();
        while (it.hasNext()) {
            if (str.equals(it.next().m1137h())) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: a */
    private void m1072a(ArrayList<String> arrayList, String str) {
        File[] fileArrListFiles;
        String name;
        int iLastIndexOf;
        File file = new File(C0598dy.m1560b(this.f408a) + str);
        if (file.exists() && (fileArrListFiles = file.listFiles()) != null) {
            for (File file2 : fileArrListFiles) {
                if (file2.getName().endsWith(".dat") && (iLastIndexOf = (name = file2.getName()).lastIndexOf(46)) >= 0 && iLastIndexOf < name.length()) {
                    String strSubstring = name.substring(0, iLastIndexOf);
                    if (!arrayList.contains(strSubstring)) {
                        arrayList.add(strSubstring);
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: b */
    private void m1075b(ArrayList<String> arrayList, String str) {
        File[] fileArrListFiles;
        String[] list;
        File file = new File(C0598dy.m1532a(this.f408a) + str);
        if (file.exists() && (fileArrListFiles = file.listFiles()) != null) {
            for (File file2 : fileArrListFiles) {
                if (file2.isDirectory()) {
                    String name = file2.getName();
                    if (!TextUtils.isEmpty(name) && (list = file2.list()) != null && list.length > 0 && !arrayList.contains(name)) {
                        if (!name.equals("a0")) {
                            boolean z = false;
                            boolean z2 = false;
                            for (String str2 : list) {
                                if ("m1.ans".equals(str2)) {
                                    z = true;
                                }
                                if ("m3.ans".equals(str2)) {
                                    z2 = true;
                                }
                            }
                            if (z && z2) {
                                arrayList.add(name);
                                break;
                                break;
                            }
                        } else {
                            for (String str3 : list) {
                                if ("m1.ans".equals(str3)) {
                                    arrayList.add(name);
                                    break;
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: b */
    private ArrayList<String> m1074b() {
        File[] fileArrListFiles;
        String name;
        int iLastIndexOf;
        ArrayList<String> arrayList = new ArrayList<>();
        File file = new File(C0598dy.m1568c(this.f408a));
        if (!file.exists() || (fileArrListFiles = file.listFiles()) == null) {
            return arrayList;
        }
        for (File file2 : fileArrListFiles) {
            if (file2.getName().endsWith(".zip") && (iLastIndexOf = (name = file2.getName()).lastIndexOf(46)) >= 0 && iLastIndexOf < name.length()) {
                arrayList.add(name.substring(0, iLastIndexOf));
            }
        }
        return arrayList;
    }
}
