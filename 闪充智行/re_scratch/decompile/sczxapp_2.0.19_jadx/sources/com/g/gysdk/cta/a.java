package com.g.gysdk.cta;

import android.app.Activity;
import android.content.Context;
import android.os.Build;
import android.text.SpannableString;
import android.text.TextPaint;
import android.text.style.ClickableSpan;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import androidx.core.view.accessibility.AccessibilityEventCompat;
import com.g.gysdk.a.ao;
import com.g.gysdk.a.ar;
import com.g.gysdk.a.au;
import com.g.gysdk.cta.ELoginThemeConfig;
import com.g.gysdk.view.ELoginWebActivity;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public class a {
    public static int a(Context context, float f) {
        return (int) ((f * context.getResources().getDisplayMetrics().density) + 0.5f);
    }

    public static int a(Context context, String str) {
        return a(context, "drawable", str);
    }

    private static int a(Context context, String str, String str2) {
        int identifier = context.getResources().getIdentifier(str2, str, context.getPackageName());
        if (identifier == 0) {
            ao.c("get " + str + ":" + str2 + " failed, please check andResGuard whiteList");
        }
        return identifier;
    }

    private static SpannableString a(final String str, final String str2, final ELoginThemeConfig.Builder builder, final Context context) {
        SpannableString spannableString = new SpannableString(str);
        spannableString.setSpan(new ClickableSpan() { // from class: com.g.gysdk.cta.a.1
            @Override // android.text.style.ClickableSpan
            public void onClick(View view) {
                b.a().onPrivacyClick(str, str2);
                if (builder.isUseNormalWebActivity()) {
                    try {
                        ELoginWebActivity.start(context, str2, str);
                    } catch (Throwable th) {
                        au.b(th.toString());
                        au.a(th);
                    }
                }
            }

            @Override // android.text.style.ClickableSpan, android.text.style.CharacterStyle
            public void updateDrawState(TextPaint textPaint) {
                try {
                    textPaint.setColor(builder.getClauseColor());
                    textPaint.setUnderlineText(false);
                    textPaint.setTypeface(builder.getPrivacyClauseTextViewTypeface());
                } catch (Throwable th) {
                    au.a(th);
                }
            }
        }, 0, str.length(), 33);
        return spannableString;
    }

    public static void a(Activity activity, int i, int i2, int i3, int i4, boolean z) {
        try {
            Window window = activity.getWindow();
            WindowManager.LayoutParams attributes = window.getAttributes();
            attributes.width = a(activity.getApplicationContext(), i);
            attributes.height = a(activity.getApplicationContext(), i2);
            attributes.x = i3;
            if (z) {
                attributes.gravity = 80;
            } else {
                attributes.y = i4;
            }
            window.setAttributes(attributes);
        } catch (Throwable th) {
            au.b("设置主题失败:" + ar.a(th));
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:22:0x00a0  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static void a(android.widget.TextView r13, java.lang.String r14, java.lang.String r15, com.g.gysdk.cta.ELoginThemeConfig.Builder r16, android.content.Context r17) {
        /*
            Method dump skipped, instruction units count: 206
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.g.gysdk.cta.a.a(android.widget.TextView, java.lang.String, java.lang.String, com.g.gysdk.cta.ELoginThemeConfig$Builder, android.content.Context):void");
    }

    public static void a(Integer num, Integer num2, Activity activity) {
        if (num == null && num2 == null) {
            return;
        }
        try {
            Window window = activity.getWindow();
            window.clearFlags(AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL);
            window.clearFlags(134217728);
            window.addFlags(Integer.MIN_VALUE);
            int systemUiVisibility = window.getDecorView().getSystemUiVisibility();
            int i = systemUiVisibility | 256;
            if (num.intValue() == 0) {
                i = systemUiVisibility | 1280;
            }
            if (num2.intValue() == 0) {
                i |= 512;
            }
            window.getDecorView().setSystemUiVisibility(i);
            if (num != null) {
                window.setStatusBarColor(num.intValue());
            }
            if (num2 != null) {
                window.setNavigationBarColor(num2.intValue());
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    public static void a(boolean z, Activity activity) {
        try {
            if (Build.VERSION.SDK_INT >= 23) {
                Window window = activity.getWindow();
                int systemUiVisibility = window.getDecorView().getSystemUiVisibility();
                window.getDecorView().setSystemUiVisibility(z ? systemUiVisibility | 8192 : systemUiVisibility & (-8193));
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }
}
