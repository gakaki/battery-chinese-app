package com.taobao.monitor.impl.data;

import android.view.View;
import android.widget.TextView;
import java.util.LinkedList;
import java.util.Queue;

/* JADX INFO: compiled from: ViewInfo.java */
/* JADX INFO: loaded from: classes2.dex */
class k {
    private static Queue<k> a = new LinkedList();
    public int bottom;
    public boolean k;
    public int left;
    public int right;
    public int top;

    k() {
    }

    public void recycle() {
        if (a.size() < 100) {
            a.add(this);
        }
    }

    public static k a(View view, View view2) {
        k kVarPoll = a.poll();
        if (kVarPoll == null) {
            kVarPoll = new k();
        }
        int[] iArrM226a = l.m226a(view, view2);
        boolean z = view instanceof TextView;
        int iMax = Math.max(0, iArrM226a[0]);
        int iMin = Math.min(l.g, iArrM226a[0] + view.getWidth());
        int iMax2 = Math.max(0, iArrM226a[1]);
        int iMin2 = Math.min(l.h, iArrM226a[1] + view.getHeight());
        kVarPoll.k = z;
        kVarPoll.left = iMax;
        kVarPoll.right = iMin;
        kVarPoll.top = iMax2;
        kVarPoll.bottom = iMin2;
        return kVarPoll;
    }

    public String toString() {
        return "ViewInfo{top=" + this.top + ", bottom=" + this.bottom + ", left=" + this.left + ", right=" + this.right + '}';
    }
}
