package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.col.p1093sl.C0511as;

/* JADX INFO: renamed from: com.amap.api.col.3sl.at */
/* JADX INFO: compiled from: ScaleRotateGestureDetector.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0512at extends C0511as {

    /* JADX INFO: renamed from: com.amap.api.col.3sl.at$a */
    /* JADX INFO: compiled from: ScaleRotateGestureDetector.java */
    public static abstract class a implements C0511as.a {
        /* JADX INFO: renamed from: a */
        public abstract boolean mo807a(C0512at c0512at);

        /* JADX INFO: renamed from: b */
        public abstract boolean mo808b(C0512at c0512at);

        /* JADX INFO: renamed from: c */
        public abstract void mo809c(C0512at c0512at);

        @Override // com.amap.api.col.p1093sl.C0511as.a
        /* JADX INFO: renamed from: a */
        public final boolean mo908a(C0511as c0511as) {
            return mo807a((C0512at) c0511as);
        }

        @Override // com.amap.api.col.p1093sl.C0511as.a
        /* JADX INFO: renamed from: b */
        public final boolean mo909b(C0511as c0511as) {
            return mo808b((C0512at) c0511as);
        }

        @Override // com.amap.api.col.p1093sl.C0511as.a
        /* JADX INFO: renamed from: c */
        public final void mo910c(C0511as c0511as) {
            mo809c((C0512at) c0511as);
        }
    }

    public C0512at(Context context, a aVar) {
        super(context, aVar);
    }

    /* JADX INFO: renamed from: j */
    public final float m911j() {
        return (float) (((Math.atan2(m905g(), m904f()) - Math.atan2(m903e(), m902d())) * 180.0d) / 3.141592653589793d);
    }
}
