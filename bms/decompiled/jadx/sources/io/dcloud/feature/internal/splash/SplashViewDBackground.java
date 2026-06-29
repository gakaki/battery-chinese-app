package io.dcloud.feature.internal.splash;

import android.R;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Typeface;
import android.text.TextUtils;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.RelativeLayout;
import android.widget.TextView;
import io.dcloud.base.C1853R;
import io.dcloud.common.util.AppRuntime;

/* JADX INFO: loaded from: classes2.dex */
public class SplashViewDBackground extends RelativeLayout implements ISplash {

    /* JADX INFO: renamed from: a */
    String f5794a;

    /* JADX INFO: renamed from: b */
    C2191b f5795b;

    /* JADX INFO: renamed from: c */
    TextView f5796c;

    /* JADX INFO: renamed from: d */
    boolean f5797d;

    /* JADX INFO: renamed from: e */
    private boolean f5798e;

    public SplashViewDBackground(Context context, Bitmap bitmap, String str, boolean z) {
        super(context);
        this.f5795b = null;
        this.f5796c = null;
        this.f5798e = false;
        this.f5794a = str;
        this.f5797d = z;
        if (AppRuntime.getAppDarkMode(context)) {
            setBackgroundColor(context.getResources().getColor(C1853R.color.nightBG));
        } else {
            setBackgroundColor(-1);
        }
        m6117a(bitmap);
    }

    @Override // android.view.ViewGroup
    public void addView(View view, int i, ViewGroup.LayoutParams layoutParams) {
        if (view instanceof ISplash) {
            this.f5798e = true;
        }
        super.addView(view, i, layoutParams);
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        return true;
    }

    @Override // io.dcloud.feature.internal.splash.ISplash
    public void setImageBitmap(Bitmap bitmap) {
        this.f5795b.setBitmap(bitmap);
    }

    @Override // io.dcloud.feature.internal.splash.ISplash
    public void setNameText(String str) {
        TextView textView = this.f5796c;
        if (textView == null || !TextUtils.isEmpty(textView.getText())) {
            return;
        }
        this.f5796c.setText(str);
    }

    /* JADX INFO: renamed from: a */
    private void m6117a(Bitmap bitmap) {
        float fM6123a;
        if (this.f5798e) {
            return;
        }
        this.f5795b = new C2191b(getContext(), this.f5797d);
        int i = getResources().getDisplayMetrics().heightPixels;
        int iM6123a = (int) this.f5795b.m6123a(6.0f);
        int iM6123a2 = (int) this.f5795b.m6123a(65.0f);
        int iM6123a3 = (int) this.f5795b.m6123a(8.0f);
        if (getResources().getDisplayMetrics().widthPixels >= 1080) {
            fM6123a = this.f5795b.m6123a(6.0f);
        } else {
            if (getResources().getDisplayMetrics().widthPixels < 720) {
                if (getResources().getDisplayMetrics().widthPixels >= 540) {
                    fM6123a = this.f5795b.m6123a(10.0f);
                }
                int i2 = iM6123a3;
                C2191b c2191b = this.f5795b;
                c2191b.m6124a(bitmap, iM6123a2, iM6123a2, (int) c2191b.m6123a(1.0f), 12962246, -5592406);
                RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(iM6123a2, iM6123a2);
                layoutParams.addRule(14);
                layoutParams.topMargin = ((i / 2) - ((iM6123a2 + iM6123a) + i2)) / 2;
                this.f5795b.setId(R.id.button1);
                addView(this.f5795b, layoutParams);
                RelativeLayout.LayoutParams layoutParams2 = new RelativeLayout.LayoutParams(-2, -2);
                layoutParams2.addRule(3, this.f5795b.getId());
                layoutParams2.addRule(13);
                layoutParams2.topMargin = iM6123a;
                TextView textView = new TextView(getContext());
                this.f5796c = textView;
                textView.setSingleLine();
                this.f5796c.setTextSize(i2);
                this.f5796c.setTextColor(-10855846);
                this.f5796c.setId(R.id.button2);
                setNameText(this.f5794a);
                this.f5796c.setTypeface(Typeface.create("宋体", 0));
                addView(this.f5796c, layoutParams2);
            }
            fM6123a = this.f5795b.m6123a(8.0f);
        }
        iM6123a3 = (int) fM6123a;
        int i22 = iM6123a3;
        C2191b c2191b2 = this.f5795b;
        c2191b2.m6124a(bitmap, iM6123a2, iM6123a2, (int) c2191b2.m6123a(1.0f), 12962246, -5592406);
        RelativeLayout.LayoutParams layoutParams3 = new RelativeLayout.LayoutParams(iM6123a2, iM6123a2);
        layoutParams3.addRule(14);
        layoutParams3.topMargin = ((i / 2) - ((iM6123a2 + iM6123a) + i22)) / 2;
        this.f5795b.setId(R.id.button1);
        addView(this.f5795b, layoutParams3);
        RelativeLayout.LayoutParams layoutParams22 = new RelativeLayout.LayoutParams(-2, -2);
        layoutParams22.addRule(3, this.f5795b.getId());
        layoutParams22.addRule(13);
        layoutParams22.topMargin = iM6123a;
        TextView textView2 = new TextView(getContext());
        this.f5796c = textView2;
        textView2.setSingleLine();
        this.f5796c.setTextSize(i22);
        this.f5796c.setTextColor(-10855846);
        this.f5796c.setId(R.id.button2);
        setNameText(this.f5794a);
        this.f5796c.setTypeface(Typeface.create("宋体", 0));
        addView(this.f5796c, layoutParams22);
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        if (this.f5798e) {
            return super.dispatchTouchEvent(motionEvent);
        }
        return true;
    }
}
