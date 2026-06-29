package com.zyao89.view.zloading;

import android.content.Context;
import android.content.res.TypedArray;
import android.text.TextUtils;
import android.util.AttributeSet;
import com.zyao89.view.zloading.text.TextBuilder;

/* JADX INFO: loaded from: classes2.dex */
public class ZLoadingTextView extends ZLoadingView {
    private String mText;

    public ZLoadingTextView(Context context) {
        this(context, null);
    }

    public ZLoadingTextView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, -1);
    }

    public ZLoadingTextView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mText = "Zyao89";
        init(context, attributeSet);
    }

    @Override // com.zyao89.view.zloading.ZLoadingView
    @Deprecated
    public void setLoadingBuilder(Z_TYPE z_type) {
        super.setLoadingBuilder(Z_TYPE.TEXT);
    }

    public void setText(String str) {
        this.mText = str;
        if (this.mZLoadingBuilder instanceof TextBuilder) {
            ((TextBuilder) this.mZLoadingBuilder).setText(this.mText);
        }
    }

    private void init(Context context, AttributeSet attributeSet) {
        super.setLoadingBuilder(Z_TYPE.TEXT);
        try {
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.ZLoadingTextView);
            String string = typedArrayObtainStyledAttributes.getString(R.styleable.ZLoadingTextView_z_text);
            typedArrayObtainStyledAttributes.recycle();
            if (TextUtils.isEmpty(string)) {
                return;
            }
            this.mText = string;
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override // com.zyao89.view.zloading.ZLoadingView, android.widget.ImageView, android.view.View
    protected void onAttachedToWindow() {
        setText(this.mText);
        super.onAttachedToWindow();
    }
}
