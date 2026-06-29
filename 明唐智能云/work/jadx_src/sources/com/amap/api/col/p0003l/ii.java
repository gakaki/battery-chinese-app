package com.amap.api.col.p0003l;

import android.content.Context;
import java.lang.ref.WeakReference;
import org.android.agoo.common.AgooConstants;

/* JADX INFO: compiled from: MarkInfoManager.java */
/* JADX INFO: loaded from: classes.dex */
public class ii {
    static WeakReference<ig> a;

    public static void a(final String str, final Context context) {
        gy.d().submit(new Runnable() { // from class: com.amap.api.col.3l.ii.1
            @Override // java.lang.Runnable
            public final void run() {
                synchronized (ii.class) {
                    try {
                        String strA = fq.a(fv.a(str));
                        ig igVarA = in.a(ii.a);
                        in.a(context, igVarA, gw.j, 50, 102400, AgooConstants.ACK_REMOVE_PACKAGE);
                        if (igVarA.e == null) {
                            igVarA.e = new ho(new hr(new hq()));
                        }
                        ih.a(strA, fv.a(" \"timestamp\":\"" + fv.a(System.currentTimeMillis(), "yyyyMMdd HH:mm:ss") + "\",\"details\":" + str), igVarA);
                    } finally {
                    }
                }
            }
        });
    }
}
