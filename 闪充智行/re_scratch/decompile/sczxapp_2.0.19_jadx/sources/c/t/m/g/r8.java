package c.t.m.g;

import android.content.Context;
import com.dcloud.android.widget.dialog.DCloudAlertDialog;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class r8 implements d6 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static volatile r8 f176c;
    public boolean a = true;
    public v8 b;

    public r8(Context context) {
        this.b = new v8(context);
    }

    public static r8 a(Context context) {
        if (f176c == null) {
            synchronized (r8.class) {
                if (f176c == null) {
                    if (context == null) {
                        throw new NullPointerException("context is null");
                    }
                    f176c = new r8(context);
                }
            }
        }
        return f176c;
    }

    @Override // c.t.m.g.d6
    public double[] getPosition() {
        return this.b.b();
    }

    @Override // c.t.m.g.d6
    public boolean isSupport() {
        return this.b.d();
    }

    @Override // c.t.m.g.d6
    public int startDrEngine(int i) {
        if (!this.a) {
            return -7;
        }
        try {
            return this.b.a(i);
        } catch (Exception unused) {
            return DCloudAlertDialog.DARK_THEME;
        }
    }

    @Override // c.t.m.g.d6
    public void terminateDrEngine() {
        this.b.i();
    }

    @Override // c.t.m.g.d6
    public boolean a() {
        return this.b.c();
    }
}
