package com.taobao.weex.p024ui.view.border;

import android.graphics.RectF;

/* JADX INFO: loaded from: classes2.dex */
class BottomRightCorner extends BorderCorner {
    BottomRightCorner() {
    }

    @Override // com.taobao.weex.p024ui.view.border.BorderCorner
    protected void prepareOval() {
        float fHeight;
        float outerCornerRadius;
        if (hasInnerCorner()) {
            setOvalLeft(getBorderBox().width() - ((getOuterCornerRadius() * 2.0f) - (getPreBorderWidth() / 2.0f)));
            setOvalTop(getBorderBox().height() - ((getOuterCornerRadius() * 2.0f) - (getPostBorderWidth() / 2.0f)));
            setOvalRight(getBorderBox().width() - (getPreBorderWidth() / 2.0f));
            fHeight = getBorderBox().height();
            outerCornerRadius = getPostBorderWidth();
        } else {
            setOvalLeft(getBorderBox().width() - (getOuterCornerRadius() * 1.5f));
            setOvalTop(getBorderBox().height() - (getOuterCornerRadius() * 1.5f));
            setOvalRight(getBorderBox().width() - (getOuterCornerRadius() / 2.0f));
            fHeight = getBorderBox().height();
            outerCornerRadius = getOuterCornerRadius();
        }
        setOvalBottom(fHeight - (outerCornerRadius / 2.0f));
    }

    @Override // com.taobao.weex.p024ui.view.border.BorderCorner
    protected void prepareRoundCorner() {
        if (hasOuterCorner()) {
            setRoundCornerStartX(getBorderBox().width() - (getPreBorderWidth() / 2.0f));
            setRoundCornerStartY(getBorderBox().height() - getOuterCornerRadius());
            setRoundCornerEndX(getBorderBox().width() - getOuterCornerRadius());
            setRoundCornerEndY(getBorderBox().height() - (getPostBorderWidth() / 2.0f));
            return;
        }
        float fWidth = getBorderBox().width() - (getPreBorderWidth() / 2.0f);
        float fHeight = getBorderBox().height() - (getPostBorderWidth() / 2.0f);
        setRoundCornerStartX(fWidth);
        setRoundCornerStartY(fHeight);
        setRoundCornerEndX(fWidth);
        setRoundCornerEndY(fHeight);
    }

    void set(float f, float f2, float f3, RectF rectF) {
        set(f, f2, f3, rectF, 45.0f);
    }
}
