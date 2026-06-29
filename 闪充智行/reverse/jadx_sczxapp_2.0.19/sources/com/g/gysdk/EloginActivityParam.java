package com.g.gysdk;

import android.app.Activity;
import android.view.View;
import android.widget.CheckBox;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public class EloginActivityParam {
    private Activity a;
    private TextView b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private TextView f410c;
    private View d;
    private CheckBox e;
    private TextView f;
    private View.OnClickListener g;
    private UIErrorListener h;

    public interface UIErrorListener {
        void onError(String str);
    }

    public EloginActivityParam() {
    }

    public EloginActivityParam(EloginActivityParam eloginActivityParam) {
        this.a = eloginActivityParam.a;
        this.b = eloginActivityParam.b;
        this.f410c = eloginActivityParam.f410c;
        this.d = eloginActivityParam.d;
        this.e = eloginActivityParam.e;
        this.f = eloginActivityParam.f;
        this.g = eloginActivityParam.g;
        this.h = eloginActivityParam.h;
    }

    public Activity getActivity() {
        return this.a;
    }

    public View getLoginButton() {
        return this.d;
    }

    public View.OnClickListener getLoginOnClickListener() {
        return this.g;
    }

    public TextView getNumberTextview() {
        return this.b;
    }

    public CheckBox getPrivacyCheckbox() {
        return this.e;
    }

    public TextView getPrivacyTextview() {
        return this.f;
    }

    public TextView getSloganTextview() {
        return this.f410c;
    }

    public UIErrorListener getUiErrorListener() {
        return this.h;
    }

    public boolean isValid() {
        return (this.a == null || this.b == null || this.f410c == null || this.d == null || this.e == null || this.f == null) ? false : true;
    }

    public EloginActivityParam setActivity(Activity activity) {
        this.a = activity;
        return this;
    }

    public EloginActivityParam setLoginButton(View view) {
        this.d = view;
        return this;
    }

    public EloginActivityParam setLoginOnClickListener(View.OnClickListener onClickListener) {
        this.g = onClickListener;
        return this;
    }

    public EloginActivityParam setNumberTextview(TextView textView) {
        this.b = textView;
        return this;
    }

    public EloginActivityParam setPrivacyCheckbox(CheckBox checkBox) {
        this.e = checkBox;
        return this;
    }

    public EloginActivityParam setPrivacyTextview(TextView textView) {
        this.f = textView;
        return this;
    }

    public EloginActivityParam setSloganTextview(TextView textView) {
        this.f410c = textView;
        return this;
    }

    public EloginActivityParam setUiErrorListener(UIErrorListener uIErrorListener) {
        this.h = uIErrorListener;
        return this;
    }
}
