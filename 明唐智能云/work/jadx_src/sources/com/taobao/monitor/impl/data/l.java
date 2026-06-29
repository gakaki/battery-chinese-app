package com.taobao.monitor.impl.data;

import android.view.Display;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import com.taobao.monitor.impl.common.Global;
import java.lang.reflect.Field;

/* JADX INFO: compiled from: ViewUtils.java */
/* JADX INFO: loaded from: classes2.dex */
class l {
    private static Field a;
    static int g;
    static int h;

    static {
        Display defaultDisplay = ((WindowManager) Global.instance().context().getSystemService("window")).getDefaultDisplay();
        h = defaultDisplay.getHeight();
        g = defaultDisplay.getWidth();
        try {
            Field declaredField = ViewGroup.class.getDeclaredField("mChildren");
            a = declaredField;
            declaredField.setAccessible(true);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    static View[] a(ViewGroup viewGroup) {
        try {
            return (View[]) a.get(viewGroup);
        } catch (Throwable unused) {
            int childCount = viewGroup.getChildCount();
            if (childCount <= 0) {
                return null;
            }
            View[] viewArr = new View[childCount];
            for (int i = 0; i < childCount; i++) {
                viewArr[i] = viewGroup.getChildAt(i);
            }
            return viewArr;
        }
    }

    static boolean a(View view, View view2) {
        int[] iArrM226a = m226a(view, view2);
        int i = iArrM226a[1];
        int height = iArrM226a[1] + view.getHeight();
        return i <= h && height >= 0 && iArrM226a[0] + view.getWidth() >= 0 && iArrM226a[0] <= g && height - i > 0;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    static int[] m226a(View view, View view2) {
        int[] iArr = {0, 0};
        while (view != view2) {
            iArr[1] = iArr[1] + view.getTop();
            iArr[0] = iArr[0] + view.getLeft();
            Object parent = view.getParent();
            if (!(parent instanceof View)) {
                break;
            }
            view = (View) parent;
        }
        return iArr;
    }
}
