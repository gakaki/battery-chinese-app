package com.alibaba.sdk.android.feedback.util;

import android.app.Activity;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.widget.TextView;
import com.alibaba.sdk.android.feedback.R;
import com.alibaba.sdk.android.feedback.impl.FeedbackAPI;

/* JADX INFO: loaded from: classes.dex */
public class l {
    private static int a;
    private static int b;
    private static Handler c = new Handler(Looper.getMainLooper());

    public static int a() {
        return a;
    }

    public static void a(int i) {
        a = i;
    }

    public static void a(Context context) {
        TextView textView = (TextView) ((Activity) context).findViewById(R.id.title_button);
        if (textView != null) {
            textView.setVisibility(4);
        }
        f(context);
    }

    public static void a(Context context, int i) {
        b = i;
        Activity activity = (Activity) context;
        activity.findViewById(R.id.title).setBackgroundColor(i);
        activity.findViewById(R.id.activityRoot).setBackgroundColor(i);
    }

    public static void a(Context context, String str) {
        TextView textView = (TextView) ((Activity) context).findViewById(R.id.title_button);
        if (textView != null) {
            textView.setTextColor(a());
            textView.setText(str);
            textView.setVisibility(0);
        }
        FeedbackAPI.getFeedbackUnreadCount(new m(context));
    }

    public static void a(boolean z, Context context) {
        c.post(new n(z, context));
    }

    public static void b(int i) {
        b = i;
    }

    public static void b(Context context) {
        ((Activity) context).findViewById(R.id.title).setBackgroundColor(b);
    }

    public static void b(Context context, String str) {
        TextView textView = (TextView) ((Activity) context).findViewById(R.id.title_text);
        if (textView != null) {
            textView.setTextColor(a());
            textView.setText(str);
            textView.setVisibility(0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void e(Context context) {
        View viewFindViewById = ((Activity) context).findViewById(R.id.red_point);
        if (viewFindViewById != null) {
            viewFindViewById.setVisibility(0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void f(Context context) {
        View viewFindViewById = ((Activity) context).findViewById(R.id.red_point);
        if (viewFindViewById != null) {
            viewFindViewById.setVisibility(4);
        }
    }
}
