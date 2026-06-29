package c.t.m.g;

import android.content.Context;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class x3 {
    public static volatile Context a;

    public static final synchronized void a(Context context) {
        if (a == null || a.getApplicationContext() == null) {
            if (context == null || context.getApplicationContext() == null) {
                throw new NullPointerException("context cannot be null.");
            }
            a = context.getApplicationContext();
        }
    }

    public static final void a(boolean z) {
    }

    public static final synchronized Context a() {
        if (a != null) {
        } else {
            throw new NullPointerException("u should init first.");
        }
        return a;
    }
}
