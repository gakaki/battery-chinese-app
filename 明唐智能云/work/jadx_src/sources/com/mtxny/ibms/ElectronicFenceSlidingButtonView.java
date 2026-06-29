package com.mtxny.ibms;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.widget.HorizontalScrollView;
import android.widget.TextView;

/* JADX INFO: loaded from: classes2.dex */
public class ElectronicFenceSlidingButtonView extends HorizontalScrollView {
    private Boolean first;
    private int lScrollWidth;
    private TextView lTextView_Delete;

    public ElectronicFenceSlidingButtonView(Context context) {
        this(context, null);
    }

    public ElectronicFenceSlidingButtonView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public ElectronicFenceSlidingButtonView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.first = false;
        setOverScrollMode(2);
    }

    @Override // android.widget.HorizontalScrollView, android.widget.FrameLayout, android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        TextView textView = (TextView) findViewById(R.id.tv_delete);
        this.lTextView_Delete = textView;
        this.lScrollWidth = textView.getMeasuredWidth();
    }

    @Override // android.widget.HorizontalScrollView, android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        if (z) {
            scrollTo(0, 0);
        }
    }

    @Override // android.widget.HorizontalScrollView, android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        int action = motionEvent.getAction();
        if (action == 1 || action == 3) {
            changeScrollx();
            return true;
        }
        return super.onTouchEvent(motionEvent);
    }

    public void changeScrollx() {
        int scrollX = getScrollX();
        int i = this.lScrollWidth;
        if (scrollX >= i / 2) {
            smoothScrollTo(i, 0);
        } else {
            smoothScrollTo(0, 0);
        }
    }
}
