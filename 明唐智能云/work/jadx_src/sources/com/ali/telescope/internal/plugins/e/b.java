package com.ali.telescope.internal.plugins.e;

import android.app.Activity;
import android.content.Context;
import android.graphics.Rect;
import android.graphics.drawable.AnimationDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.DrawableContainer;
import android.graphics.drawable.DrawableWrapper;
import android.graphics.drawable.PictureDrawable;
import android.graphics.drawable.ShapeDrawable;
import android.view.Choreographer;
import android.view.View;
import android.view.ViewTreeObserver;
import com.ali.telescope.data.DeviceInfoManager;
import com.ali.telescope.data.DeviceStatus;
import java.lang.reflect.Field;
import java.util.Arrays;

/* JADX INFO: compiled from: LoadTimeCalculate.java */
/* JADX INFO: loaded from: classes.dex */
public class b {

    /* JADX INFO: renamed from: A, reason: collision with other field name */
    boolean f35A;
    int C;

    /* JADX INFO: renamed from: C, reason: collision with other field name */
    boolean f37C;
    int D;

    /* JADX INFO: renamed from: D, reason: collision with other field name */
    boolean f38D;
    int F;
    int G;
    int I;
    int J;
    int K;
    int L;
    int M;
    int N;
    int O;
    int P;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    Choreographer.FrameCallback f39a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    Choreographer f40a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    protected volatile View f41a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    ViewTreeObserver.OnGlobalLayoutListener f42a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    protected e f43a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    i f44a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    Field f45a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    byte[] f46a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    short[] f48a;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    Choreographer.FrameCallback f49b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    volatile View f50b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    i f51b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    Class f52b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    byte[] f53b;

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    byte[] f54c;
    byte[] d;
    short f;
    short g;
    short h;
    short i;
    short j;
    short k;

    /* JADX INFO: renamed from: l, reason: collision with other field name */
    short f55l;
    long m;

    /* JADX INFO: renamed from: m, reason: collision with other field name */
    short f56m;
    long p;
    long q;
    long r;
    long s;
    long t;

    /* JADX INFO: renamed from: u, reason: collision with other field name */
    long f57u;

    /* JADX INFO: renamed from: w, reason: collision with other field name */
    boolean f59w;

    /* JADX INFO: renamed from: x, reason: collision with other field name */
    boolean f60x;

    /* JADX INFO: renamed from: y, reason: collision with other field name */
    boolean f61y;

    /* JADX INFO: renamed from: z, reason: collision with other field name */
    boolean f62z;
    long l = 0;
    long n = 0;
    long o = 0;
    int u = 0;
    int v = 0;
    int w = 0;
    int x = 0;
    int y = 0;
    int z = 0;
    protected Context mContext = null;

    /* JADX INFO: renamed from: v, reason: collision with other field name */
    boolean f58v = false;
    int A = -1;
    int B = -1;
    short e = 1;
    Rect a = new Rect();
    Rect b = new Rect();
    Rect c = new Rect();

    /* JADX INFO: renamed from: B, reason: collision with other field name */
    boolean f36B = false;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    int[] f47a = new int[2];
    int E = 0;
    int H = 0;

    protected b() {
        try {
            this.f52b = Class.forName("androidx.core.graphics.drawable.DrawableWrapper");
        } catch (Throwable unused) {
        }
    }

    void g() {
        if (DeviceInfoManager.instance().getApiLevel() < 16 || this.f40a != null) {
            return;
        }
        try {
            Choreographer choreographer = Choreographer.getInstance();
            this.f40a = choreographer;
            Field declaredField = choreographer.getClass().getDeclaredField("mLastFrameTimeNanos");
            this.f45a = declaredField;
            if (declaredField != null) {
                declaredField.setAccessible(true);
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    void h() {
        Choreographer choreographer;
        Field field;
        if (DeviceInfoManager.instance().getApiLevel() < 16 || (choreographer = this.f40a) == null || (field = this.f45a) == null) {
            return;
        }
        try {
            this.r = field.getLong(choreographer);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    void i() {
        Choreographer choreographer;
        if (DeviceInfoManager.instance().getApiLevel() < 16 || (choreographer = this.f40a) == null) {
            return;
        }
        choreographer.postFrameCallback(this.f39a);
    }

    protected void a(Activity activity) {
        if (this.mContext == null) {
            this.mContext = activity.getApplicationContext();
            g();
            if (this.A <= 0) {
                this.A = DeviceInfoManager.instance().getScreenWidth();
                int screenHeight = DeviceInfoManager.instance().getScreenHeight();
                this.B = screenHeight;
                int i = this.A;
                this.F = (int) (i * screenHeight * 0.8f);
                this.G = (i * screenHeight) / 2;
                this.M = (i * screenHeight) / 10;
                this.c.left = 0;
                this.c.right = this.A;
                this.c.top = 0;
                this.c.bottom = this.B;
                int i2 = this.A;
                byte[] bArr = new byte[i2];
                this.f46a = bArr;
                int i3 = this.B;
                byte[] bArr2 = new byte[i3];
                this.f53b = bArr2;
                if (i3 > i2) {
                    this.f54c = bArr2;
                    this.d = bArr;
                } else {
                    this.f54c = bArr;
                    this.d = bArr2;
                }
            }
        }
        this.f44a = this.f43a.f65a;
        if (DeviceInfoManager.instance().getApiLevel() >= 16 && this.f39a == null) {
            this.f39a = new c();
        }
        if (this.f48a != null) {
            int i4 = 0;
            while (true) {
                short[] sArr = this.f48a;
                if (i4 >= sArr.length) {
                    break;
                }
                sArr[i4] = 0;
                i4++;
            }
            this.f56m = (short) 0;
            this.s = System.nanoTime() / 1000000;
        }
        if (DeviceInfoManager.instance().getApiLevel() >= 16 && this.f40a != null) {
            if (this.f49b == null) {
                this.f49b = new a();
            }
            this.t = 0L;
            this.f57u = 0L;
            this.f40a.removeFrameCallback(this.f49b);
            this.f40a.postFrameCallback(this.f49b);
        }
        this.m = this.f43a.b.e;
        this.f38D = false;
        this.f50b = null;
    }

    protected void a(Activity activity, View view) {
        this.f41a = view;
        if (this.f43a.f65a == null || this.f43a.f65a.F) {
            return;
        }
        this.m = System.nanoTime() / 1000000;
    }

    protected void onActivityPaused(Activity activity) {
        this.f50b = null;
        this.f41a = null;
        this.f51b = this.f44a;
        this.f44a = this.f43a.f65a;
        this.e = (short) 1;
        this.n = 0L;
        this.o = 0L;
        this.u = 0;
        this.f = (short) 0;
        this.g = (short) 0;
        this.i = (short) 0;
        this.f59w = false;
        this.f58v = false;
        this.f61y = false;
        this.f60x = false;
        this.f55l = (short) 0;
        this.p = 0L;
        this.q = 0L;
        this.C = 0;
        this.z = 0;
        this.w = 0;
        this.x = 0;
        this.y = 0;
        this.f36B = false;
        this.k = (short) 0;
        this.w = 0;
        this.H = 0;
        byte[] bArr = this.f46a;
        if (bArr != null) {
            Arrays.fill(bArr, 0, bArr.length, (byte) 0);
            byte[] bArr2 = this.f53b;
            Arrays.fill(bArr2, 0, bArr2.length, (byte) 0);
        }
        this.I = 0;
        this.J = 0;
        this.K = 0;
        this.N = 0;
        this.O = 0;
        this.P = 0;
        this.f57u = 0L;
        this.t = 0L;
        j();
    }

    boolean a(Drawable drawable) {
        if (drawable == null) {
            return true;
        }
        if ((drawable instanceof AnimationDrawable) || (drawable instanceof PictureDrawable)) {
            return false;
        }
        if ((DeviceInfoManager.instance().getApiLevel() >= 23 && (drawable instanceof DrawableWrapper)) || (drawable instanceof ColorDrawable) || (drawable instanceof ShapeDrawable) || (drawable instanceof DrawableContainer)) {
            return true;
        }
        Class cls = this.f52b;
        return cls != null && cls.isAssignableFrom(drawable.getClass());
    }

    /* JADX WARN: Removed duplicated region for block: B:105:0x0166  */
    /* JADX WARN: Removed duplicated region for block: B:149:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:88:0x012e  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private int a(android.view.View r9, short r10, short r11, short r12) {
        /*
            Method dump skipped, instruction units count: 434
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.ali.telescope.internal.plugins.e.b.a(android.view.View, short, short, short):int");
    }

    void j() {
        if (DeviceInfoManager.instance().getApiLevel() > 16) {
            try {
                if (this.f39a != null) {
                    Choreographer.getInstance().removeFrameCallback(this.f39a);
                }
                if (this.f49b != null) {
                    Choreographer.getInstance().removeFrameCallback(this.f49b);
                }
            } catch (Exception unused) {
            }
        }
    }

    void a(i iVar) {
        if (iVar == null) {
            return;
        }
        iVar.x = this.m;
        iVar.y = this.p;
        iVar.t = this.f55l;
        iVar.z = this.q;
        iVar.v = this.j;
        iVar.s = this.i;
        iVar.o = this.e;
        iVar.q = this.f;
        iVar.T = (int) this.n;
        iVar.u = this.h;
        iVar.r = this.g;
        iVar.W = this.C;
        iVar.X = this.D;
        if (this.f44a != null) {
            this.f43a.f64a.f66b.getBeanReport().send(new d(System.currentTimeMillis(), this.f44a.e, this.f44a.f, this.f44a.T));
        }
    }

    void k() {
        if (this.f59w || this.f37C || this.f58v || this.J <= 10) {
            return;
        }
        l();
    }

    /* JADX WARN: Removed duplicated region for block: B:19:0x0033  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    void l() {
        /*
            Method dump skipped, instruction units count: 234
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.ali.telescope.internal.plugins.e.b.l():void");
    }

    public static boolean a(Context context) {
        return context.getResources().getConfiguration().orientation == 1;
    }

    ViewTreeObserver.OnGlobalLayoutListener a(int i) {
        return new ViewTreeObserverOnGlobalLayoutListenerC0012b(i);
    }

    /* JADX INFO: renamed from: com.ali.telescope.internal.plugins.e.b$b, reason: collision with other inner class name */
    /* JADX INFO: compiled from: LoadTimeCalculate.java */
    class ViewTreeObserverOnGlobalLayoutListenerC0012b implements ViewTreeObserver.OnGlobalLayoutListener {
        int t;

        public ViewTreeObserverOnGlobalLayoutListenerC0012b(int i) {
            this.t = i;
        }

        @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
        public void onGlobalLayout() {
            if ((b.this.f43a.b == null || this.t == b.this.f43a.b.s) && !b.this.f59w && b.this.f41a != null && b.this.f41a.getViewTreeObserver().isAlive()) {
                if (b.a(b.this.f41a.getContext())) {
                    b bVar = b.this;
                    bVar.f53b = bVar.f54c;
                    b bVar2 = b.this;
                    bVar2.f46a = bVar2.d;
                } else {
                    b bVar3 = b.this;
                    bVar3.f53b = bVar3.d;
                    b bVar4 = b.this;
                    bVar4.f46a = bVar4.f54c;
                }
                b.this.f36B = true;
                b bVar5 = b.this;
                bVar5.k = (short) (bVar5.k + 1);
                if (b.this.f43a.d != null) {
                    b.this.f43a.d.removeMessages(16);
                }
                b.this.e = (short) 1;
                b.this.f = (short) 0;
                b.this.g = (short) 0;
                b.this.i = (short) 0;
                b.this.E = 0;
                b.this.f58v = false;
                b.this.a.set(0, 0, 0, 0);
                b.this.h = (short) 0;
                b.this.j = (short) 0;
                b.this.C = 0;
                b.this.D = 0;
                b.this.f62z = false;
                b.this.f50b = null;
                if (!b.this.f59w) {
                    b bVar6 = b.this;
                    bVar6.f55l = (short) (bVar6.f55l + 1);
                }
                b.this.L = 0;
                b.this.f37C = false;
                b.this.f35A = false;
                b.this.h();
                b.this.i();
                if (DeviceInfoManager.instance().getApiLevel() < 16) {
                    b.this.a(false);
                }
            }
        }
    }

    void a(boolean z) {
        int i;
        int i2;
        int i3;
        if (this.f41a == null) {
            return;
        }
        if ((this.f46a == null || this.f53b == null) && (i = this.A) > 0 && (i2 = this.B) > 0) {
            this.f46a = new byte[i];
            this.f53b = new byte[i2];
        }
        if (this.f46a == null || this.f53b == null) {
            return;
        }
        int i4 = this.C;
        int i5 = this.D;
        try {
            this.v = a(this.f41a, (short) 0, (short) 0, (short) 0);
        } catch (Throwable unused) {
        }
        long jNanoTime = System.nanoTime() / 1000000;
        if (this.o <= 0) {
            this.o = jNanoTime;
        }
        if (this.f60x) {
            this.w++;
        }
        if (this.f61y) {
            this.z++;
        }
        if (!z) {
            if (i4 == this.C && i5 == this.D) {
                this.y++;
            } else {
                this.y = 0;
            }
        }
        int i6 = 0;
        int i7 = 0;
        while (true) {
            byte[] bArr = this.f46a;
            if (i6 >= bArr.length) {
                break;
            }
            if (bArr[i6] > 0) {
                i7++;
            }
            i6++;
        }
        int i8 = 0;
        int i9 = 0;
        while (true) {
            byte[] bArr2 = this.f53b;
            if (i8 >= bArr2.length) {
                break;
            }
            if (bArr2[i8] > 0) {
                i9++;
            }
            i8++;
        }
        int statusBarHeight = DeviceStatus.getStatusBarHeight(this.mContext);
        int length = (i7 * 100) / this.f46a.length;
        int length2 = ((i9 + statusBarHeight) * 100) / this.f53b.length;
        if (length > 60 && length2 >= 80) {
            this.o = jNanoTime;
            l();
            return;
        }
        int length3 = this.f53b.length / 20;
        int length4 = this.f46a.length / 20;
        if (length < 50) {
            i3 = 0;
            for (int i10 = 0; i10 < this.f46a.length; i10 += length4) {
                int i11 = 0;
                int i12 = 0;
                while (true) {
                    if (i11 < length4) {
                        int i13 = i10 + i11;
                        byte[] bArr3 = this.f46a;
                        if (i13 < bArr3.length && bArr3[i13] > 0) {
                            int i14 = i12 + 1;
                            if (i14 == 10) {
                                i3 += length4;
                                break;
                            }
                            i12 = i14;
                        }
                        i11++;
                    }
                }
            }
        } else {
            i3 = 0;
        }
        for (int i15 = 0; i15 < statusBarHeight; i15++) {
            this.f53b[i15] = 1;
        }
        int i16 = 0;
        for (int i17 = 0; i17 < this.f53b.length; i17 += length3) {
            int i18 = 0;
            int i19 = 0;
            while (true) {
                if (i18 < length3) {
                    int i20 = i17 + i18;
                    byte[] bArr4 = this.f53b;
                    if (i20 < bArr4.length && bArr4[i20] > 0 && (i19 = i19 + 1) == 10) {
                        i16 += length3;
                        break;
                    }
                    i18++;
                }
            }
        }
        if (length < 50) {
            length = (i3 * 100) / this.f46a.length;
        }
        int length5 = (i16 * 100) / this.f53b.length;
        if (!z && this.J == length5) {
            this.K++;
        }
        if (length > 60 && (length5 >= 90 || (length5 >= 80 && this.K >= 3 && this.x > 0))) {
            this.o = jNanoTime;
            l();
            return;
        }
        if (this.f62z && this.f35A) {
            l();
            return;
        }
        if (!this.f60x && length >= 50 && length5 >= 50) {
            this.f60x = true;
        }
        if (!this.f61y && length >= 50 && length5 >= 70) {
            this.f61y = true;
        }
        this.I = length;
        this.J = length5;
        if (!z) {
            a(jNanoTime);
            if (this.u == this.v) {
                this.x++;
            } else {
                this.x = 0;
            }
        }
        int i21 = this.u;
        int i22 = this.v;
        this.u = i22;
        if (this.f60x && this.w >= 2 && i22 > i21 && i21 > 0 && ((i22 - i21) * 100) / i21 >= 90) {
            l();
            return;
        }
        if (!z && (i21 <= this.v || jNanoTime - this.o <= 1000)) {
            this.o = jNanoTime;
        }
        if (this.f59w || this.f43a.d == null) {
            return;
        }
        this.f43a.d.sendEmptyMessageDelayed(16, 100L);
    }

    void b(boolean z) {
        if (this.f59w) {
            return;
        }
        if ((this.k == 0 && this.f43a.f65a.F) || this.f41a == null) {
            return;
        }
        long jNanoTime = System.nanoTime() / 1000000;
        long j = jNanoTime - this.o;
        a(true);
        if (this.f59w) {
            return;
        }
        a(jNanoTime);
        if (this.f59w) {
            return;
        }
        if (z) {
            if (this.k < 1 || this.f58v || this.D <= this.v || this.I < 10 || this.J < 5) {
                return;
            }
            l();
            return;
        }
        if (this.f61y || this.f60x) {
            if (this.f60x && j >= 2000) {
                l();
                return;
            } else if (this.f61y && j >= 1000) {
                l();
                return;
            }
        } else if (this.k == 1 && this.D > this.v && !this.f58v && j >= 3000 && this.I >= 33 && this.J >= 10) {
            l();
            return;
        } else if (this.k > 1 && !this.f58v && j >= com.heytap.mcssdk.constant.a.r && this.I >= 33 && this.J >= 5) {
            l();
            return;
        }
        if (this.f43a.d != null) {
            this.f43a.d.removeMessages(16);
            this.f43a.d.sendEmptyMessageDelayed(16, 100L);
        }
    }

    void a(long j) {
        if (j - this.o > 20000 && this.k > 0) {
            l();
            return;
        }
        int i = (this.C / 100) + 1;
        if (i % 100 > 0) {
            i++;
        }
        if (!this.f61y || this.z <= i) {
            return;
        }
        l();
    }

    /* JADX INFO: compiled from: LoadTimeCalculate.java */
    public class c implements Choreographer.FrameCallback {
        public c() {
        }

        @Override // android.view.Choreographer.FrameCallback
        public void doFrame(long j) {
            if (b.this.f36B) {
                b.this.f36B = false;
                long jNanoTime = (System.nanoTime() - b.this.r) / 1000000;
                if (b.this.q < jNanoTime) {
                    b.this.q = jNanoTime;
                }
                b.this.p += jNanoTime;
                if (DeviceInfoManager.instance().getApiLevel() >= 16) {
                    b.this.a(false);
                }
            }
        }
    }

    /* JADX INFO: compiled from: LoadTimeCalculate.java */
    public class a implements Choreographer.FrameCallback {
        public a() {
        }

        @Override // android.view.Choreographer.FrameCallback
        public void doFrame(long j) {
            if (b.this.f43a != null) {
                long jNanoTime = System.nanoTime();
                b.this.O++;
                if (b.this.t == 0) {
                    b.this.t = jNanoTime;
                }
                if (b.this.f57u > 0) {
                    float f = (jNanoTime - b.this.f57u) / 1000000.0f;
                    if (b.this.f48a != null && b.this.f56m < b.this.f48a.length) {
                        b.this.f48a[b.this.f56m] = (short) f;
                        b bVar = b.this;
                        bVar.f56m = (short) (bVar.f56m + 1);
                    }
                }
                Choreographer.getInstance().postFrameCallback(b.this.f49b);
                b.this.f57u = jNanoTime;
            }
        }
    }
}
