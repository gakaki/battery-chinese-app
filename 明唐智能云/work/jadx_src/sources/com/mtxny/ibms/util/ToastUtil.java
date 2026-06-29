package com.mtxny.ibms.util;

import android.content.Context;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import com.mtxny.ibms.BaseApplication;
import com.mtxny.ibms.R;

/* JADX INFO: loaded from: classes2.dex */
public class ToastUtil {
    private static Toast mToast;

    public static void showMsg(String str) {
        if (str == null || TextUtils.isEmpty(str)) {
            return;
        }
        Toast toast = mToast;
        if (toast != null) {
            toast.cancel();
            mToast = null;
        }
        mToast = new Toast(BaseApplication.instance.getContext());
        LinearLayout linearLayout = (LinearLayout) LayoutInflater.from(BaseApplication.instance.getContext()).inflate(R.layout.toast1, (ViewGroup) null);
        ((TextView) linearLayout.findViewById(R.id.tv_title)).setText(str);
        mToast.setView(linearLayout);
        mToast.setGravity(119, 0, 0);
        mToast.setDuration(0);
        mToast.show();
    }

    public static void showMsg(Context context, int i) {
        if (context == null) {
            return;
        }
        showMsg(context.getString(i));
    }

    public static void showMsg(Context context, String str) {
        showMsg(str);
    }

    public static void showMsgCenter(Context context, String str) {
        if (str == null || TextUtils.isEmpty(str)) {
            return;
        }
        Toast toast = mToast;
        if (toast != null) {
            toast.cancel();
            mToast = null;
        }
        mToast = new Toast(BaseApplication.instance.getContext());
        LinearLayout linearLayout = (LinearLayout) LayoutInflater.from(BaseApplication.instance.getContext()).inflate(R.layout.toast1, (ViewGroup) null);
        ((TextView) linearLayout.findViewById(R.id.tv_title)).setText(str);
        mToast.setView(linearLayout);
        mToast.setGravity(17, 0, 0);
        mToast.setDuration(0);
        mToast.show();
    }

    public static void dismiss() {
        Toast toast = mToast;
        if (toast != null) {
            toast.cancel();
        }
    }
}
