package com.mtxny.ibms.widget;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.widget.LinearLayout;

/* JADX INFO: loaded from: classes2.dex */
public class DispatchLinearLayout extends LinearLayout {
    private DispatchTouchListener listener;

    public interface DispatchTouchListener {
        void call(MotionEvent motionEvent);
    }

    public DispatchLinearLayout(Context context) {
        super(context);
    }

    public DispatchLinearLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public DispatchLinearLayout(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    public void addDispatchTouchListener(DispatchTouchListener dispatchTouchListener) {
        this.listener = dispatchTouchListener;
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        DispatchTouchListener dispatchTouchListener = this.listener;
        if (dispatchTouchListener != null) {
            dispatchTouchListener.call(motionEvent);
        }
        return super.dispatchTouchEvent(motionEvent);
    }
}
