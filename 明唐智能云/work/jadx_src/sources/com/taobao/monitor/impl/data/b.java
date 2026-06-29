package com.taobao.monitor.impl.data;

import android.graphics.drawable.AnimationDrawable;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.DrawableWrapper;
import android.graphics.drawable.NinePatchDrawable;
import android.graphics.drawable.PictureDrawable;
import android.graphics.drawable.ShapeDrawable;
import android.os.Build;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewStub;
import android.webkit.WebView;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: CanvasCalculator.java */
/* JADX INFO: loaded from: classes2.dex */
public class b implements e {
    private final View b;
    private final View c;
    private HashSet<Drawable> a = new HashSet<>();
    private boolean f = false;

    public b(View view, View view2) {
        this.b = view;
        this.c = view2;
    }

    private float a(View view, List<k> list) {
        View view2;
        if (!l.a(view, this.c)) {
            return 0.0f;
        }
        if (view.getHeight() < l.h / 20) {
            return 1.0f;
        }
        if (view.getVisibility() != 0 || (view instanceof ViewStub)) {
            return 0.0f;
        }
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            if (viewGroup instanceof WebView) {
                return c.a.isWebViewLoadFinished((WebView) viewGroup) ? 1.0f : 0.0f;
            }
            if (WebViewProxy.INSTANCE.isWebView(viewGroup)) {
                return WebViewProxy.INSTANCE.isWebViewLoadFinished(viewGroup) ? 1.0f : 0.0f;
            }
            View[] viewArrA = l.a(viewGroup);
            if (viewArrA == null) {
                return 0.0f;
            }
            int length = viewArrA.length;
            byte b = 0;
            int i = 0;
            int i2 = 0;
            for (int i3 = 0; i3 < length && (view2 = viewArrA[i3]) != null; i3++) {
                i++;
                ArrayList arrayList = new ArrayList();
                if (a(view2, arrayList) > 0.8f) {
                    i2++;
                    list.add(k.a(view2, this.c));
                    Iterator it = arrayList.iterator();
                    while (it.hasNext()) {
                        ((k) it.next()).recycle();
                    }
                } else {
                    list.addAll(arrayList);
                }
            }
            if (view.getHeight() < l.h / 8 && (((viewGroup instanceof LinearLayout) || (viewGroup instanceof RelativeLayout)) && i == i2 && i != 0)) {
                return 1.0f;
            }
            float fA = new g(com.taobao.monitor.impl.util.b.a(30)).a(viewGroup, list, this.c);
            if (fA > 0.8f) {
                return 1.0f;
            }
            if (view.getWidth() * view.getHeight() <= ((l.g / 3) * l.h) / 4 && (view.getWidth() < l.g / 3 || view.getHeight() < l.h / 4)) {
                k kVarA = k.a(viewGroup, this.c);
                int i4 = (kVarA.top + kVarA.bottom) / 2;
                int i5 = (kVarA.left + kVarA.right) / 2;
                byte b2 = 0;
                for (k kVar : list) {
                    if (kVar.top < i4 && i4 < kVar.bottom && kVar.left < i5 && i5 < kVar.right) {
                        return 1.0f;
                    }
                    int i6 = (kVar.top + kVar.bottom) / 2;
                    int i7 = (kVar.left + kVar.right) / 2;
                    if (i4 <= i6) {
                        b = (byte) (b | 1);
                    }
                    if (i4 >= i6) {
                        b = (byte) (b | 2);
                    }
                    if (i5 <= i7) {
                        b2 = (byte) (b2 | 1);
                    }
                    if (i5 >= i7) {
                        b2 = (byte) (b2 | 2);
                    }
                    if (b == 3 && b2 == 3) {
                        return 1.0f;
                    }
                }
            }
            return fA;
        }
        if (view instanceof ImageView) {
            Drawable drawable = ((ImageView) view).getDrawable();
            if (Build.VERSION.SDK_INT >= 23 && (drawable instanceof DrawableWrapper)) {
                drawable = ((DrawableWrapper) drawable).getDrawable();
            }
            if (a(drawable) && !this.a.contains(drawable)) {
                this.a.add(drawable);
                return 1.0f;
            }
            Drawable background = view.getBackground();
            if (Build.VERSION.SDK_INT >= 23 && (background instanceof DrawableWrapper)) {
                background = ((DrawableWrapper) drawable).getDrawable();
            }
            if (!a(background) || this.a.contains(background)) {
                return 0.0f;
            }
            this.a.add(background);
            return 1.0f;
        }
        if (view instanceof TextView) {
            if (view instanceof EditText) {
                this.f = view.isFocusable();
                return 1.0f;
            }
            if (TextUtils.isEmpty(((TextView) view).getText().toString())) {
                return 0.0f;
            }
        }
        return 1.0f;
    }

    private boolean a(Drawable drawable) {
        return (drawable instanceof BitmapDrawable) || (drawable instanceof NinePatchDrawable) || (drawable instanceof AnimationDrawable) || (drawable instanceof ShapeDrawable) || (drawable instanceof PictureDrawable);
    }

    @Override // com.taobao.monitor.impl.data.e
    public float a() {
        ArrayList arrayList = new ArrayList();
        float fA = a(this.b, arrayList);
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((k) it.next()).recycle();
        }
        this.a.clear();
        if (this.f) {
            return 1.0f;
        }
        return fA;
    }
}
