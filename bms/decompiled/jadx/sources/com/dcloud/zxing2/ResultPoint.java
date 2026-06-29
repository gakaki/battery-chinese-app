package com.dcloud.zxing2;

import com.dcloud.zxing2.common.detector.MathUtils;
import com.taobao.weex.p023el.parse.Operators;

/* JADX INFO: loaded from: classes.dex */
public class ResultPoint {

    /* JADX INFO: renamed from: x */
    private final float f4575x;

    /* JADX INFO: renamed from: y */
    private final float f4576y;

    public ResultPoint(float f, float f2) {
        this.f4575x = f;
        this.f4576y = f2;
    }

    private static float crossProductZ(ResultPoint resultPoint, ResultPoint resultPoint2, ResultPoint resultPoint3) {
        float f = resultPoint2.f4575x;
        float f2 = resultPoint2.f4576y;
        return ((resultPoint3.f4575x - f) * (resultPoint.f4576y - f2)) - ((resultPoint3.f4576y - f2) * (resultPoint.f4575x - f));
    }

    public static float distance(ResultPoint resultPoint, ResultPoint resultPoint2) {
        return MathUtils.distance(resultPoint.f4575x, resultPoint.f4576y, resultPoint2.f4575x, resultPoint2.f4576y);
    }

    public static void orderBestPatterns(ResultPoint[] resultPointArr) {
        ResultPoint resultPoint;
        ResultPoint resultPoint2;
        ResultPoint resultPoint3;
        float fDistance = distance(resultPointArr[0], resultPointArr[1]);
        float fDistance2 = distance(resultPointArr[1], resultPointArr[2]);
        float fDistance3 = distance(resultPointArr[0], resultPointArr[2]);
        if (fDistance2 >= fDistance && fDistance2 >= fDistance3) {
            resultPoint = resultPointArr[0];
            resultPoint2 = resultPointArr[1];
            resultPoint3 = resultPointArr[2];
        } else if (fDistance3 < fDistance2 || fDistance3 < fDistance) {
            resultPoint = resultPointArr[2];
            resultPoint2 = resultPointArr[0];
            resultPoint3 = resultPointArr[1];
        } else {
            resultPoint = resultPointArr[1];
            resultPoint2 = resultPointArr[0];
            resultPoint3 = resultPointArr[2];
        }
        if (crossProductZ(resultPoint2, resultPoint, resultPoint3) < 0.0f) {
            ResultPoint resultPoint4 = resultPoint3;
            resultPoint3 = resultPoint2;
            resultPoint2 = resultPoint4;
        }
        resultPointArr[0] = resultPoint2;
        resultPointArr[1] = resultPoint;
        resultPointArr[2] = resultPoint3;
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof ResultPoint)) {
            return false;
        }
        ResultPoint resultPoint = (ResultPoint) obj;
        return this.f4575x == resultPoint.f4575x && this.f4576y == resultPoint.f4576y;
    }

    public final float getX() {
        return this.f4575x;
    }

    public final float getY() {
        return this.f4576y;
    }

    public final int hashCode() {
        return (Float.floatToIntBits(this.f4575x) * 31) + Float.floatToIntBits(this.f4576y);
    }

    public final String toString() {
        StringBuilder sb = new StringBuilder(25);
        sb.append(Operators.BRACKET_START);
        sb.append(this.f4575x);
        sb.append(Operators.ARRAY_SEPRATOR);
        sb.append(this.f4576y);
        sb.append(Operators.BRACKET_END);
        return sb.toString();
    }
}
