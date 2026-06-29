package com.taobao.weex.p024ui.component.basic;

import android.view.View;
import com.taobao.weex.dom.CSSShorthand;
import com.taobao.weex.dom.WXAttr;
import com.taobao.weex.dom.WXEvent;
import com.taobao.weex.dom.WXStyle;
import com.taobao.weex.p024ui.action.BasicComponentData;
import io.dcloud.feature.uniapp.p055ui.action.AbsComponentData;
import io.dcloud.feature.uniapp.p055ui.component.AbsBasicComponent;

/* JADX INFO: loaded from: classes2.dex */
public abstract class WXBasicComponent<T extends View> extends AbsBasicComponent {
    public WXBasicComponent(AbsComponentData absComponentData) {
        super(absComponentData);
    }

    @Override // io.dcloud.feature.uniapp.p055ui.component.AbsBasicComponent
    public final WXAttr getAttrs() {
        return (WXAttr) super.getAttrs();
    }

    @Override // io.dcloud.feature.uniapp.p055ui.component.AbsBasicComponent
    public BasicComponentData getBasicComponentData() {
        return (BasicComponentData) super.getBasicComponentData();
    }

    @Override // io.dcloud.feature.uniapp.p055ui.component.AbsBasicComponent
    public final CSSShorthand getBorder() {
        return (CSSShorthand) super.getBorder();
    }

    @Override // io.dcloud.feature.uniapp.p055ui.component.AbsBasicComponent
    public final WXEvent getEvents() {
        return (WXEvent) super.getEvents();
    }

    @Override // io.dcloud.feature.uniapp.p055ui.component.AbsBasicComponent
    public final CSSShorthand getMargin() {
        return (CSSShorthand) super.getMargin();
    }

    @Override // io.dcloud.feature.uniapp.p055ui.component.AbsBasicComponent
    public final CSSShorthand getPadding() {
        return (CSSShorthand) super.getPadding();
    }

    @Override // io.dcloud.feature.uniapp.p055ui.component.AbsBasicComponent
    public final WXStyle getStyles() {
        return (WXStyle) super.getStyles();
    }
}
