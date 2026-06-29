package com.taobao.weex.p024ui.view.border;

import android.graphics.RectF;

/* JADX INFO: loaded from: classes2.dex */
class TopLeftCorner extends BorderCorner {
    TopLeftCorner() {
    }

    @Override // com.taobao.weex.p024ui.view.border.BorderCorner
    protected void prepareOval() {
        float outerCornerRadius;
        if (hasInnerCorner()) {
            setOvalLeft(getPreBorderWidth() / 2.0f);
            setOvalTop(getPostBorderWidth() / 2.0f);
            setOvalRight((getOuterCornerRadius() * 2.0f) - (getPreBorderWidth() / 2.0f));
            outerCornerRadius = (getOuterCornerRadius() * 2.0f) - (getPostBorderWidth() / 2.0f);
        } else {
            setOvalLeft(getOuterCornerRadius() / 2.0f);
            setOvalTop(getOuterCornerRadius() / 2.0f);
            setOvalRight(getOuterCornerRadius() * 1.5f);
            outerCornerRadius = getOuterCornerRadius() * 1.5f;
        }
        setOvalBottom(outerCornerRadius);
    }

    @Override // com.taobao.weex.p024ui.view.border.BorderCorner
    protected void prepareRoundCorner() {
        if (hasOuterCorner()) {
            setRoundCornerStartX(getPreBorderWidth() / 2.0f);
            setRoundCornerStartY(getOuterCornerRadius());
            setRoundCornerEndX(getOuterCornerRadius());
            setRoundCornerEndY(getPostBorderWidth() / 2.0f);
            return;
        }
        float preBorderWidth = getPreBorderWidth() / 2.0f;
        float postBorderWidth = getPostBorderWidth() / 2.0f;
        setRoundCornerStartX(preBorderWidth);
        setRoundCornerStartY(postBorderWidth);
        setRoundCornerEndX(preBorderWidth);
        setRoundCornerEndY(postBorderWidth);
    }

    void set(float f, float f2, float f3, RectF rectF) {
        set(f, f2, f3, rectF, 225.0f);
    }
}
