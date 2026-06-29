package com.zyao89.view.zloading;

import android.app.Dialog;
import android.content.Context;
import android.text.TextUtils;
import android.view.View;
import android.widget.TextView;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes2.dex */
public class ZLoadingDialog {
    private boolean mCancelable;
    private boolean mCanceledOnTouchOutside;
    private final WeakReference<Context> mContext;
    private String mHintText;
    private int mHintTextColor;
    private float mHintTextSize;
    private int mLoadingBuilderColor;
    private Z_TYPE mLoadingBuilderType;
    private final int mThemeResId;
    private Dialog mZLoadingDialog;

    public ZLoadingDialog(Context context) {
        this(context, R.style.alert_dialog);
    }

    public ZLoadingDialog(Context context, int i) {
        this.mHintTextSize = -1.0f;
        this.mHintTextColor = -1;
        this.mCancelable = true;
        this.mCanceledOnTouchOutside = true;
        this.mContext = new WeakReference<>(context);
        this.mThemeResId = i;
    }

    public ZLoadingDialog setLoadingBuilder(Z_TYPE z_type) {
        this.mLoadingBuilderType = z_type;
        return this;
    }

    public ZLoadingDialog setLoadingColor(int i) {
        this.mLoadingBuilderColor = i;
        return this;
    }

    public ZLoadingDialog setHintText(String str) {
        this.mHintText = str;
        return this;
    }

    public ZLoadingDialog setHintTextSize(float f) {
        this.mHintTextSize = f;
        return this;
    }

    public ZLoadingDialog setHintTextColor(int i) {
        this.mHintTextColor = i;
        return this;
    }

    public ZLoadingDialog setCancelable(boolean z) {
        this.mCancelable = z;
        return this;
    }

    public ZLoadingDialog setCanceledOnTouchOutside(boolean z) {
        this.mCanceledOnTouchOutside = z;
        return this;
    }

    private View createContentView() {
        if (isContextNotExist()) {
            throw new RuntimeException("Context is null...");
        }
        return View.inflate(this.mContext.get(), R.layout.z_loading_dialog, null);
    }

    public Dialog create() {
        if (isContextNotExist()) {
            throw new RuntimeException("Context is null...");
        }
        if (this.mZLoadingDialog != null) {
            cancel();
        }
        this.mZLoadingDialog = new Dialog(this.mContext.get(), this.mThemeResId);
        View viewCreateContentView = createContentView();
        ZLoadingView zLoadingView = (ZLoadingView) viewCreateContentView.findViewById(R.id.z_loading_view);
        ZLoadingTextView zLoadingTextView = (ZLoadingTextView) viewCreateContentView.findViewById(R.id.z_text_view);
        TextView textView = (TextView) viewCreateContentView.findViewById(R.id.z_custom_text_view);
        if (this.mHintTextSize > 0.0f && !TextUtils.isEmpty(this.mHintText)) {
            textView.setVisibility(0);
            textView.setText(this.mHintText);
            textView.setTextSize(this.mHintTextSize);
            int i = this.mHintTextColor;
            if (i == -1) {
                i = this.mLoadingBuilderColor;
            }
            textView.setTextColor(i);
        } else if (!TextUtils.isEmpty(this.mHintText)) {
            zLoadingTextView.setVisibility(0);
            zLoadingTextView.setText(this.mHintText);
            int i2 = this.mHintTextColor;
            if (i2 == -1) {
                i2 = this.mLoadingBuilderColor;
            }
            zLoadingTextView.setColorFilter(i2);
        }
        zLoadingView.setLoadingBuilder(this.mLoadingBuilderType);
        zLoadingView.setColorFilter(this.mLoadingBuilderColor);
        this.mZLoadingDialog.setContentView(viewCreateContentView);
        this.mZLoadingDialog.setCancelable(this.mCancelable);
        this.mZLoadingDialog.setCanceledOnTouchOutside(this.mCanceledOnTouchOutside);
        return this.mZLoadingDialog;
    }

    public void show() {
        Dialog dialog = this.mZLoadingDialog;
        if (dialog != null) {
            dialog.show();
        } else {
            create().show();
        }
    }

    public void cancel() {
        Dialog dialog = this.mZLoadingDialog;
        if (dialog != null) {
            dialog.cancel();
        }
        this.mZLoadingDialog = null;
    }

    public void dismiss() {
        Dialog dialog = this.mZLoadingDialog;
        if (dialog != null) {
            dialog.dismiss();
        }
        this.mZLoadingDialog = null;
    }

    private boolean isContextNotExist() {
        return this.mContext.get() == null;
    }
}
