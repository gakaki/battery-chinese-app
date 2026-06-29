package com.amap.api.col.p1093sl;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.eg */
/* JADX INFO: compiled from: IndoorFloorSwitchView.java */
/* JADX INFO: loaded from: classes.dex */
public class C0607eg extends ScrollView {

    /* JADX INFO: renamed from: a */
    public static final String f769a = "eg";

    /* JADX INFO: renamed from: b */
    int f770b;

    /* JADX INFO: renamed from: c */
    private Context f771c;

    /* JADX INFO: renamed from: d */
    private LinearLayout f772d;

    /* JADX INFO: renamed from: e */
    private int f773e;

    /* JADX INFO: renamed from: f */
    private List<String> f774f;

    /* JADX INFO: renamed from: g */
    private int f775g;

    /* JADX INFO: renamed from: h */
    private int f776h;

    /* JADX INFO: renamed from: i */
    private Bitmap f777i;

    /* JADX INFO: renamed from: j */
    private int f778j;

    /* JADX INFO: renamed from: k */
    private int f779k;

    /* JADX INFO: renamed from: l */
    private int f780l;

    /* JADX INFO: renamed from: m */
    private int f781m;

    /* JADX INFO: renamed from: n */
    private int f782n;

    /* JADX INFO: renamed from: o */
    private int f783o;

    /* JADX INFO: renamed from: p */
    private Runnable f784p;

    /* JADX INFO: renamed from: q */
    private int f785q;

    /* JADX INFO: renamed from: r */
    private a f786r;

    /* JADX INFO: renamed from: com.amap.api.col.3sl.eg$a */
    /* JADX INFO: compiled from: IndoorFloorSwitchView.java */
    public interface a {
        /* JADX INFO: renamed from: a */
        void mo1663a(int i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: e */
    public int[] m1644e() {
        int i = this.f773e;
        int i2 = this.f781m;
        return new int[]{i * i2, i * (i2 + 1)};
    }

    /* JADX INFO: renamed from: a */
    public final void m1655a(a aVar) {
        this.f786r = aVar;
    }

    @Override // android.view.View
    public void setBackgroundColor(int i) {
        this.f778j = i;
    }

    public C0607eg(Context context) {
        super(context);
        this.f773e = 0;
        this.f775g = -1;
        this.f777i = null;
        this.f778j = Color.parseColor("#eeffffff");
        this.f779k = Color.parseColor("#44383838");
        this.f780l = 4;
        this.f781m = 1;
        this.f770b = 1;
        this.f785q = 50;
        m1635a(context);
    }

    /* JADX INFO: renamed from: a */
    private void m1635a(Context context) {
        this.f771c = context;
        setVerticalScrollBarEnabled(false);
        try {
            if (this.f777i == null) {
                InputStream inputStreamOpen = C0592ds.m1478a(context).open("map_indoor_select.png");
                this.f777i = BitmapFactory.decodeStream(inputStreamOpen);
                inputStreamOpen.close();
            }
        } catch (Throwable unused) {
        }
        LinearLayout linearLayout = new LinearLayout(context);
        this.f772d = linearLayout;
        linearLayout.setOrientation(1);
        addView(this.f772d);
        this.f784p = new Runnable() { // from class: com.amap.api.col.3sl.eg.1
            @Override // java.lang.Runnable
            public final void run() {
                if (C0607eg.this.f783o - C0607eg.this.getScrollY() == 0) {
                    if (C0607eg.this.f773e == 0) {
                        return;
                    }
                    final int i = C0607eg.this.f783o % C0607eg.this.f773e;
                    final int i2 = C0607eg.this.f783o / C0607eg.this.f773e;
                    if (i == 0) {
                        C0607eg c0607eg = C0607eg.this;
                        c0607eg.f770b = i2 + c0607eg.f781m;
                        C0607eg.this.m1646f();
                        return;
                    } else if (i > C0607eg.this.f773e / 2) {
                        C0607eg.this.post(new Runnable() { // from class: com.amap.api.col.3sl.eg.1.1
                            @Override // java.lang.Runnable
                            public final void run() {
                                C0607eg.this.smoothScrollTo(0, (C0607eg.this.f783o - i) + C0607eg.this.f773e);
                                C0607eg.this.f770b = i2 + C0607eg.this.f781m + 1;
                                C0607eg.this.m1646f();
                            }
                        });
                        return;
                    } else {
                        C0607eg.this.post(new Runnable() { // from class: com.amap.api.col.3sl.eg.1.2
                            @Override // java.lang.Runnable
                            public final void run() {
                                C0607eg.this.smoothScrollTo(0, C0607eg.this.f783o - i);
                                C0607eg.this.f770b = i2 + C0607eg.this.f781m;
                                C0607eg.this.m1646f();
                            }
                        });
                        return;
                    }
                }
                C0607eg c0607eg2 = C0607eg.this;
                c0607eg2.f783o = c0607eg2.getScrollY();
                C0607eg c0607eg3 = C0607eg.this;
                c0607eg3.postDelayed(c0607eg3.f784p, C0607eg.this.f785q);
            }
        };
    }

    /* JADX INFO: renamed from: c */
    private void m1640c() {
        this.f783o = getScrollY();
        postDelayed(this.f784p, this.f785q);
    }

    /* JADX INFO: renamed from: d */
    private void m1641d() {
        List<String> list = this.f774f;
        if (list == null || list.size() == 0) {
            return;
        }
        this.f772d.removeAllViews();
        this.f782n = (this.f781m * 2) + 1;
        for (int size = this.f774f.size() - 1; size >= 0; size--) {
            this.f772d.addView(m1637b(this.f774f.get(size)));
        }
        m1634a(0);
    }

    /* JADX INFO: renamed from: b */
    private TextView m1637b(String str) {
        TextView textView = new TextView(this.f771c);
        textView.setLayoutParams(new FrameLayout.LayoutParams(-1, -2));
        textView.setSingleLine(true);
        textView.setTextSize(2, 16.0f);
        textView.setText(str);
        textView.setGravity(17);
        textView.getPaint().setFakeBoldText(true);
        int iM1630a = m1630a(this.f771c, 8.0f);
        int iM1630a2 = m1630a(this.f771c, 6.0f);
        textView.setPadding(iM1630a, iM1630a2, iM1630a, iM1630a2);
        if (this.f773e == 0) {
            this.f773e = m1631a(textView);
            this.f772d.setLayoutParams(new FrameLayout.LayoutParams(-2, this.f773e * this.f782n));
            setLayoutParams(new LinearLayout.LayoutParams(-2, this.f773e * this.f782n));
        }
        return textView;
    }

    /* JADX INFO: renamed from: a */
    private void m1634a(int i) {
        int i2 = this.f773e;
        if (i2 == 0) {
            return;
        }
        int i3 = this.f781m;
        int i4 = (i / i2) + i3;
        int i5 = i % i2;
        int i6 = i / i2;
        if (i5 == 0) {
            i4 = i6 + i3;
        } else if (i5 > i2 / 2) {
            i4 = i6 + i3 + 1;
        }
        int childCount = this.f772d.getChildCount();
        for (int i7 = 0; i7 < childCount; i7++) {
            TextView textView = (TextView) this.f772d.getChildAt(i7);
            if (textView == null) {
                return;
            }
            if (i4 == i7) {
                textView.setTextColor(Color.parseColor("#0288ce"));
            } else {
                textView.setTextColor(Color.parseColor("#bbbbbb"));
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1658a(String[] strArr) {
        if (this.f774f == null) {
            this.f774f = new ArrayList();
        }
        this.f774f.clear();
        for (String str : strArr) {
            this.f774f.add(str);
        }
        for (int i = 0; i < this.f781m; i++) {
            this.f774f.add(0, "");
            this.f774f.add("");
        }
        m1641d();
    }

    /* JADX INFO: renamed from: a */
    public final void m1654a() {
        Bitmap bitmap = this.f777i;
        if (bitmap != null && !bitmap.isRecycled()) {
            C0598dy.m1538a(this.f777i);
            this.f777i = null;
        }
        if (this.f786r != null) {
            this.f786r = null;
        }
    }

    @Override // android.view.View
    public void setBackgroundDrawable(Drawable drawable) {
        if (this.f776h == 0) {
            try {
                WindowManager windowManager = (WindowManager) this.f771c.getSystemService("window");
                if (windowManager != null) {
                    this.f776h = windowManager.getDefaultDisplay().getWidth();
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
        super.setBackgroundDrawable(new Drawable() { // from class: com.amap.api.col.3sl.eg.2
            @Override // android.graphics.drawable.Drawable
            public final int getOpacity() {
                return 0;
            }

            @Override // android.graphics.drawable.Drawable
            public final void setAlpha(int i) {
            }

            @Override // android.graphics.drawable.Drawable
            public final void setColorFilter(ColorFilter colorFilter) {
            }

            @Override // android.graphics.drawable.Drawable
            public final void draw(Canvas canvas) {
                try {
                    m1660a(canvas);
                    m1661b(canvas);
                    m1662c(canvas);
                } catch (Throwable unused) {
                }
            }

            /* JADX INFO: renamed from: a */
            private void m1660a(Canvas canvas) {
                canvas.drawColor(C0607eg.this.f778j);
            }

            /* JADX INFO: renamed from: b */
            private void m1661b(Canvas canvas) {
                Paint paint = new Paint();
                Rect rect = new Rect();
                Rect rect2 = new Rect();
                rect.left = 0;
                rect.top = 0;
                rect.right = C0607eg.this.f777i.getWidth();
                rect.bottom = C0607eg.this.f777i.getHeight();
                rect2.left = 0;
                rect2.top = C0607eg.this.m1644e()[0];
                rect2.right = C0607eg.this.f776h;
                rect2.bottom = C0607eg.this.m1644e()[1];
                canvas.drawBitmap(C0607eg.this.f777i, rect, rect2, paint);
            }

            /* JADX INFO: renamed from: c */
            private void m1662c(Canvas canvas) {
                Paint paint = new Paint();
                Rect clipBounds = canvas.getClipBounds();
                paint.setColor(C0607eg.this.f779k);
                paint.setStyle(Paint.Style.STROKE);
                paint.setStrokeWidth(C0607eg.this.f780l);
                canvas.drawRect(clipBounds, paint);
            }
        });
    }

    @Override // android.widget.ScrollView, android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        this.f776h = i;
        try {
            setBackgroundDrawable(null);
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    @Override // android.view.View
    protected void onScrollChanged(int i, int i2, int i3, int i4) {
        super.onScrollChanged(i, i2, i3, i4);
        m1634a(i2);
        if (i2 > i4) {
            this.f775g = 1;
        } else {
            this.f775g = 0;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: f */
    public void m1646f() {
        a aVar = this.f786r;
        if (aVar != null) {
            try {
                aVar.mo1663a(m1647g());
            } catch (Throwable unused) {
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1656a(String str) {
        List<String> list = this.f774f;
        if (list == null || list.size() == 0) {
            return;
        }
        int iIndexOf = this.f774f.indexOf(str);
        int size = this.f774f.size();
        final int i = ((size - r1) - 1) - iIndexOf;
        this.f770b = this.f781m + i;
        post(new Runnable() { // from class: com.amap.api.col.3sl.eg.3
            @Override // java.lang.Runnable
            public final void run() {
                C0607eg c0607eg = C0607eg.this;
                c0607eg.smoothScrollTo(0, i * c0607eg.f773e);
            }
        });
    }

    /* JADX INFO: renamed from: g */
    private int m1647g() {
        List<String> list = this.f774f;
        if (list == null || list.size() == 0) {
            return 0;
        }
        return Math.min(this.f774f.size() - (this.f781m * 2), Math.max(0, ((this.f774f.size() - 1) - this.f770b) - this.f781m));
    }

    @Override // android.widget.ScrollView
    public void fling(int i) {
        super.fling(i / 3);
    }

    @Override // android.widget.ScrollView, android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getAction() == 1) {
            m1640c();
        }
        return super.onTouchEvent(motionEvent);
    }

    /* JADX INFO: renamed from: a */
    private static int m1630a(Context context, float f) {
        return (int) ((f * context.getResources().getDisplayMetrics().density) + 0.5f);
    }

    /* JADX INFO: renamed from: a */
    private static int m1631a(View view) {
        m1638b(view);
        return view.getMeasuredHeight();
    }

    /* JADX INFO: renamed from: b */
    private static void m1638b(View view) {
        view.measure(View.MeasureSpec.makeMeasureSpec(0, 0), View.MeasureSpec.makeMeasureSpec(536870911, Integer.MIN_VALUE));
    }

    /* JADX INFO: renamed from: a */
    public final void m1657a(boolean z) {
        setVisibility(z ? 0 : 8);
    }

    /* JADX INFO: renamed from: b */
    public final boolean m1659b() {
        return getVisibility() == 0;
    }
}
