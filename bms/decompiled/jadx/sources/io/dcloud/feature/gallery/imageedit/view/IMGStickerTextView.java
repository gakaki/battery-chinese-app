package io.dcloud.feature.gallery.imageedit.view;

import android.content.Context;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.View;
import android.widget.TextView;
import io.dcloud.feature.gallery.imageedit.DialogC2121b;
import io.dcloud.feature.gallery.imageedit.p046c.C2125d;

/* JADX INFO: loaded from: classes2.dex */
public class IMGStickerTextView extends IMGStickerView implements DialogC2121b.a {

    /* JADX INFO: renamed from: m */
    private static float f5753m = -1.0f;

    /* JADX INFO: renamed from: n */
    private TextView f5754n;

    /* JADX INFO: renamed from: o */
    private C2125d f5755o;

    /* JADX INFO: renamed from: p */
    private DialogC2121b f5756p;

    public IMGStickerTextView(Context context) {
        this(context, null, 0);
    }

    @Override // io.dcloud.feature.gallery.imageedit.view.IMGStickerView
    /* JADX INFO: renamed from: a */
    public View mo6067a(Context context) {
        TextView textView = new TextView(context);
        this.f5754n = textView;
        textView.setTextSize(f5753m);
        this.f5754n.setPadding(26, 26, 26, 26);
        this.f5754n.setTextColor(-1);
        return this.f5754n;
    }

    @Override // io.dcloud.feature.gallery.imageedit.view.IMGStickerView
    /* JADX INFO: renamed from: c */
    public void mo6069c() {
        DialogC2121b dialog = getDialog();
        dialog.m5918a(this.f5755o);
        dialog.show();
    }

    public C2125d getText() {
        return this.f5755o;
    }

    public IMGStickerTextView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    private DialogC2121b getDialog() {
        if (this.f5756p == null) {
            this.f5756p = new DialogC2121b(getContext(), this);
        }
        return this.f5756p;
    }

    public IMGStickerTextView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    @Override // io.dcloud.feature.gallery.imageedit.view.IMGStickerView
    /* JADX INFO: renamed from: b */
    public void mo6068b(Context context) {
        if (f5753m <= 0.0f) {
            f5753m = TypedValue.applyDimension(2, 24.0f, context.getResources().getDisplayMetrics());
        }
        super.mo6068b(context);
    }

    public void setText(C2125d c2125d) {
        TextView textView;
        this.f5755o = c2125d;
        if (c2125d == null || (textView = this.f5754n) == null) {
            return;
        }
        textView.setText(c2125d.m6000c());
        this.f5754n.setTextColor(this.f5755o.m5999b());
        this.f5754n.setBackgroundColor(this.f5755o.m5998a());
    }

    @Override // io.dcloud.feature.gallery.imageedit.DialogC2121b.a
    /* JADX INFO: renamed from: a */
    public void mo5900a(C2125d c2125d) {
        TextView textView;
        this.f5755o = c2125d;
        if (c2125d == null || (textView = this.f5754n) == null) {
            return;
        }
        textView.setText(c2125d.m6000c());
        this.f5754n.setTextColor(this.f5755o.m5999b());
        this.f5754n.setBackgroundColor(this.f5755o.m5998a());
    }
}
