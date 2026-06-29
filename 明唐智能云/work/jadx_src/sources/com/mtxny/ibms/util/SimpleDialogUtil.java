package com.mtxny.ibms.util;

import android.app.AlertDialog;
import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.mtxny.ibms.R;

/* JADX INFO: loaded from: classes2.dex */
public class SimpleDialogUtil {

    public interface OnDialogListener {
        void onCancel(String str);

        void onConfirm(String str);
    }

    public static void showBaseDialog(String str, Context context, OnDialogListener onDialogListener) {
        showBaseDialog(str, "", "", "", context, onDialogListener);
    }

    public static void showBaseDialog(String str, String str2, String str3, final String str4, Context context, final OnDialogListener onDialogListener) {
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(context, R.style.dialog).create();
        alertDialogCreate.setView((LinearLayout) ((LayoutInflater) context.getSystemService("layout_inflater")).inflate(R.layout.dialog_base, (ViewGroup) null));
        alertDialogCreate.show();
        Window window = alertDialogCreate.getWindow();
        window.setGravity(17);
        window.setContentView(R.layout.dialog_base);
        TextView textView = (TextView) window.findViewById(R.id.tv_content);
        TextView textView2 = (TextView) window.findViewById(R.id.tv_cancel);
        TextView textView3 = (TextView) window.findViewById(R.id.tv_confirm);
        if (str2.equals("-1")) {
            textView2.setVisibility(8);
        } else if (!str2.isEmpty()) {
            textView2.setText(str2);
        }
        if (str3.equals("-1")) {
            textView3.setVisibility(8);
        } else if (!str3.isEmpty()) {
            textView3.setText(str3);
        }
        textView.setText(str);
        window.findViewById(R.id.tv_confirm).setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.util.SimpleDialogUtil.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                alertDialogCreate.dismiss();
                OnDialogListener onDialogListener2 = onDialogListener;
                if (onDialogListener2 != null) {
                    onDialogListener2.onConfirm(str4);
                }
            }
        });
        window.findViewById(R.id.tv_cancel).setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.util.SimpleDialogUtil.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                alertDialogCreate.dismiss();
                OnDialogListener onDialogListener2 = onDialogListener;
                if (onDialogListener2 != null) {
                    onDialogListener2.onCancel(str4);
                }
            }
        });
    }
}
