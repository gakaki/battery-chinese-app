package io.dcloud.common.p033ui;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.text.Html;
import android.text.SpannableStringBuilder;
import android.text.Spanned;
import android.text.style.ClickableSpan;
import android.text.style.TextAppearanceSpan;
import android.text.style.URLSpan;
import android.view.View;
import androidx.core.app.ActivityOptionsCompat;
import com.autonavi.amap.mapcore.AMapEngineUtils;
import io.dcloud.WebviewActivity;
import io.dcloud.base.C1853R;

/* JADX INFO: renamed from: io.dcloud.common.ui.b */
/* JADX INFO: loaded from: classes.dex */
public class C1996b {

    /* JADX INFO: renamed from: a */
    private static C1996b f5243a;

    /* JADX INFO: renamed from: f */
    Context f5248f;

    /* JADX INFO: renamed from: b */
    int f5244b = -16777216;

    /* JADX INFO: renamed from: c */
    int f5245c = -16777216;

    /* JADX INFO: renamed from: d */
    int f5246d = -16777216;

    /* JADX INFO: renamed from: e */
    int f5247e = 17;

    /* JADX INFO: renamed from: g */
    String f5249g = "isSelected";

    /* JADX INFO: renamed from: io.dcloud.common.ui.b$a */
    /* JADX INFO: loaded from: classes2.dex */
    class a extends ClickableSpan {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ URLSpan f5250a;

        a(URLSpan uRLSpan) {
            this.f5250a = uRLSpan;
        }

        @Override // android.text.style.ClickableSpan
        public void onClick(View view) {
            try {
                String url = this.f5250a.getURL();
                Intent intent = new Intent();
                intent.setClass(C1996b.this.f5248f, WebviewActivity.class);
                intent.putExtra("url", url);
                intent.setData(Uri.parse(url));
                intent.setAction("android.intent.action.VIEW");
                intent.setFlags(AMapEngineUtils.MAX_P20_WIDTH);
                intent.putExtra("ANIM", "POP");
                C1996b.this.f5248f.startActivity(intent, ActivityOptionsCompat.makeCustomAnimation(C1996b.this.f5248f, C1853R.anim.dcloud_pop_in, C1853R.anim.dcloud_pop_in_out).toBundle());
            } catch (Exception unused) {
            }
        }
    }

    public C1996b(Context context) {
        this.f5248f = context;
    }

    /* JADX INFO: renamed from: a */
    public static C1996b m5589a(Context context) {
        if (f5243a == null) {
            f5243a = new C1996b(context);
        }
        return f5243a;
    }

    /* JADX INFO: renamed from: a */
    public CharSequence m5591a(String str) {
        Spanned spannedFromHtml = Html.fromHtml(str);
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder(spannedFromHtml);
        for (URLSpan uRLSpan : (URLSpan[]) spannableStringBuilder.getSpans(0, spannedFromHtml.length(), URLSpan.class)) {
            m5590a(spannableStringBuilder, uRLSpan);
        }
        return spannableStringBuilder;
    }

    /* JADX INFO: renamed from: a */
    private void m5590a(SpannableStringBuilder spannableStringBuilder, URLSpan uRLSpan) {
        int spanStart = spannableStringBuilder.getSpanStart(uRLSpan);
        int spanEnd = spannableStringBuilder.getSpanEnd(uRLSpan);
        spannableStringBuilder.setSpan(new a(uRLSpan), spanStart, spanEnd, spannableStringBuilder.getSpanFlags(uRLSpan));
        spannableStringBuilder.setSpan(new TextAppearanceSpan(this.f5248f, C1853R.style.textAppearance), spanStart, spanEnd, 33);
    }
}
