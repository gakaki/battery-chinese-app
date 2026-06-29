package com.taobao.sophix.b;

import android.app.Application;
import com.taobao.sophix.e.i;
import com.taobao.sophix.listener.PatchLoadStatusListener;
import java.io.File;

/* JADX INFO: compiled from: Sophix */
/* JADX INFO: loaded from: classes2.dex */
public class b {
    public static volatile int a;
    public static Application b;
    public static File c;
    public static File d;
    public static File e;
    public static boolean f;
    public static PatchLoadStatusListener g;

    public static void a(int i) {
        a = i;
        i.b(b, "hpatch_version", a);
        com.taobao.sophix.e.d.c("GlobalProperty", "addPatch", "update patch version", Integer.valueOf(a));
    }
}
