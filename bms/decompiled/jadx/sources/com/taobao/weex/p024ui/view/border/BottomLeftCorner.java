package com.taobao.weex.p024ui.view.border;

import android.graphics.RectF;

/* JADX INFO: loaded from: classes2.dex */
class BottomLeftCorner extends BorderCorner {
    BottomLeftCorner() {
    }

    @Override // com.taobao.weex.p024ui.view.border.BorderCorner
    protected void prepareOval() {
        float fHeight;
        float outerCornerRadius;
        if (hasInnerCorner()) {
            setOvalLeft(getPostBorderWidth() / 2.0f);
            setOvalTop(getBorderBox().height() - ((getOuterCornerRadius() * 2.0f) - (getPreBorderWidth() / 2.0f)));
            setOvalRight((getOuterCornerRadius() * 2.0f) - (getPostBorderWidth() / 2.0f));
            fHeight = getBorderBox().height();
            outerCornerRadius = getPreBorderWidth();
        } else {
            setOvalLeft(getOuterCornerRadius() / 2.0f);
            setOvalTop(getBorderBox().height() - (getOuterCornerRadius() * 1.5f));
            setOvalRight(getOuterCornerRadius() * 1.5f);
            fHeight = getBorderBox().height();
            outerCornerRadius = getOuterCornerRadius();
        }
        setOvalBottom(fHeight - (outerCornerRadius / 2.0f));
    }

    @Override // com.taobao.weex.p024ui.view.border.BorderCorner
    protected void prepareRoundCorner() {
        if (hasOuterCorner()) {
            setRoundCornerStartX(getOuterCornerRadius());
            setRoundCornerStartY(getBorderBox().height() - (getPreBorderWidth() / 2.0f));
            setRoundCornerEndX(getPostBorderWidth() / 2.0f);
            setRoundCornerEndY(getBorderBox().height() - getOuterCornerRadius());
            return;
        }
        float postBorderWidth = getPostBorderWidth() / 2.0f;
        float fHeight = getBorderBox().height() - (getPreBorderWidth() / 2.0f);
        setRoundCornerStartX(postBorderWidth);
        setRoundCornerStartY(fHeight);
        setRoundCornerEndX(postBorderWidth);
        setRoundCornerEndY(fHeight);
    }

    void set(float f, float f2, float f3, RectF rectF) {
        set(f, f2, f3, rectF, 135.0f);
    }
}
