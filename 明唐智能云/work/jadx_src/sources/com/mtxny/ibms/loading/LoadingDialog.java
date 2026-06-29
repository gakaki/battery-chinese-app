package com.mtxny.ibms.loading;

import android.content.Context;
import android.content.DialogInterface;
import android.os.Bundle;
import android.view.animation.AnimationUtils;
import android.widget.ImageView;
import android.widget.TextView;
import com.mtxny.ibms.R;

/* JADX INFO: loaded from: classes2.dex */
public class LoadingDialog extends BaseDialog {
    private static LoadingDialog mDialog;
    private TextView mTipTextView;

    public static void show(Context context, int i, boolean z, DialogInterface.OnClickListener onClickListener) {
        show(context, context.getResources().getString(i), z, onClickListener);
    }

    public static void show(Context context, String str, boolean z, DialogInterface.OnClickListener onClickListener) {
        if (context == null) {
            return;
        }
        gone();
        LoadingDialog loadingDialog = new LoadingDialog(context, z);
        mDialog = loadingDialog;
        loadingDialog.show(onClickListener);
        mDialog.getWindow().setWindowAnimations(R.style.dialogStyle2);
        mDialog.updateUI(str);
    }

    public static void gone() {
        if (isShow()) {
            mDialog.dismiss();
            mDialog = null;
        }
    }

    public static void update(String str) {
        if (isShow()) {
            mDialog.updateUI(str);
        }
    }

    public static boolean isShow() {
        LoadingDialog loadingDialog = mDialog;
        return loadingDialog != null && loadingDialog.isShowing();
    }

    private LoadingDialog(Context context, boolean z) {
        super(context, R.style.BaseDialogStyle);
        setCanceledOnTouchOutside(z);
        setCancelable(z);
    }

    @Override // com.mtxny.ibms.loading.BaseDialog, android.app.Dialog
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.xllive_loading);
        this.mTipTextView = (TextView) findViewById(R.id.tipTextView);
        ((ImageView) findViewById(R.id.img)).startAnimation(AnimationUtils.loadAnimation(getContext(), R.anim.xllive_loading_circle_ani));
    }

    @Override // android.app.Dialog
    public void onBackPressed() {
        if (this.mOnClickListener == null) {
            super.onBackPressed();
        } else {
            this.mOnClickListener.onClick(this, 0);
        }
    }

    private void updateUI(String str) {
        TextView textView = this.mTipTextView;
        if (textView == null) {
            return;
        }
        textView.setText(str);
        if (str == null || str.length() <= 0) {
            this.mTipTextView.setVisibility(8);
        }
    }
}
