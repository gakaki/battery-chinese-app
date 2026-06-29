package com.amap.api.col.p1093sl;

import io.dcloud.feature.weex_amap.adapter.Constant;

/* JADX INFO: renamed from: com.amap.api.col.3sl.cy */
/* JADX INFO: compiled from: StyleElementType.java */
/* JADX INFO: loaded from: classes.dex */
public enum EnumC0571cy {
    STYLE_ELEMENT_LABELFILL_OLD("labels.text.fill", 0),
    STYLE_ELEMENT_LABELSTROKE_OLD("labels.text.stroke", 1),
    STYLE_ELEMENT_GEOMETRYSTROKE_OLD("geometry.stroke", 2),
    STYLE_ELEMENT_GEOMETRYFILL_OLD("geometry.fill", 3),
    STYLE_ELEMENT_LABELFILL("textFillColor", 0),
    STYLE_ELEMENT_LABELSTROKE("textStrokeColor", 1),
    STYLE_ELEMENT_GEOMETRYSTROKE(Constant.Name.STROKE_COLOR, 2),
    STYLE_ELEMENT_GEOMETRYFILL(Constant.Name.FILL_COLOR, 3),
    STYLE_ELEMENT_GEOMETRYFILL1("color", 3),
    STYLE_ELEMENT_GEOMETRYFILL2("textureName", 3),
    STYLE_ELEMENT_BACKGROUNDFILL("backgroundColor", 4),
    STYLE_ELEMENT_VISIBLE("visible", 5);


    /* JADX INFO: renamed from: m */
    private String f581m;

    /* JADX INFO: renamed from: n */
    private int f582n;

    /* JADX INFO: renamed from: a */
    private String m1301a() {
        return this.f581m;
    }

    EnumC0571cy(String str, int i) {
        this.f581m = str;
        this.f582n = i;
    }

    /* JADX INFO: renamed from: a */
    public static int m1300a(String str) {
        for (EnumC0571cy enumC0571cy : values()) {
            if (enumC0571cy.m1301a().equals(str)) {
                return enumC0571cy.f582n;
            }
        }
        return -1;
    }
}
