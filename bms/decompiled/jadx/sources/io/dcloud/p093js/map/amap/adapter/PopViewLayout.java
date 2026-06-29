package io.dcloud.p093js.map.amap.adapter;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

/* JADX INFO: loaded from: classes2.dex */
class PopViewLayout extends LinearLayout {
    private ImageView mImageView;
    private TextView mTextView;

    public PopViewLayout(Context context, String label, Drawable icon) {
        super(context);
        this.mTextView = new TextView(context);
        if (!TextUtils.isEmpty(label)) {
            this.mTextView.setText(label);
        }
        ImageView imageView = new ImageView(context);
        this.mImageView = imageView;
        if (icon != null) {
            imageView.setImageDrawable(icon);
        }
        addView(this.mImageView);
        addView(this.mTextView);
    }

    void setBubbleLabel(String label) {
        if (TextUtils.isEmpty(label)) {
            return;
        }
        this.mTextView.setText(label);
    }

    void setBubbleIcon(Drawable drawable) {
        if (drawable != null) {
            this.mImageView.setImageDrawable(drawable);
        }
    }
}
