package com.github.mikephil.charting.components;

import android.graphics.Paint;
import com.github.mikephil.charting.utils.FSize;
import com.github.mikephil.charting.utils.Utils;
import com.github.mikephil.charting.utils.ViewPortHandler;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class Legend extends ComponentBase {
    private Boolean[] mCalculatedLabelBreakPoints;
    private FSize[] mCalculatedLabelSizes;
    private FSize[] mCalculatedLineSizes;
    private int[] mColors;
    private LegendDirection mDirection;
    private int[] mExtraColors;
    private String[] mExtraLabels;
    private float mFormSize;
    private float mFormToTextSpace;
    private boolean mIsLegendCustom;
    private String[] mLabels;
    private float mMaxSizePercent;
    public float mNeededHeight;
    public float mNeededWidth;
    private LegendPosition mPosition;
    private LegendForm mShape;
    private float mStackSpace;
    public float mTextHeightMax;
    public float mTextWidthMax;
    private boolean mWordWrapEnabled;
    private float mXEntrySpace;
    private float mYEntrySpace;

    public enum LegendDirection {
        LEFT_TO_RIGHT,
        RIGHT_TO_LEFT;

        /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
        public static LegendDirection[] valuesCustom() {
            LegendDirection[] legendDirectionArrValuesCustom = values();
            int length = legendDirectionArrValuesCustom.length;
            LegendDirection[] legendDirectionArr = new LegendDirection[length];
            System.arraycopy(legendDirectionArrValuesCustom, 0, legendDirectionArr, 0, length);
            return legendDirectionArr;
        }
    }

    public enum LegendForm {
        SQUARE,
        CIRCLE,
        LINE;

        /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
        public static LegendForm[] valuesCustom() {
            LegendForm[] legendFormArrValuesCustom = values();
            int length = legendFormArrValuesCustom.length;
            LegendForm[] legendFormArr = new LegendForm[length];
            System.arraycopy(legendFormArrValuesCustom, 0, legendFormArr, 0, length);
            return legendFormArr;
        }
    }

    public enum LegendPosition {
        RIGHT_OF_CHART,
        RIGHT_OF_CHART_CENTER,
        RIGHT_OF_CHART_INSIDE,
        LEFT_OF_CHART,
        LEFT_OF_CHART_CENTER,
        LEFT_OF_CHART_INSIDE,
        BELOW_CHART_LEFT,
        BELOW_CHART_RIGHT,
        BELOW_CHART_CENTER,
        ABOVE_CHART_LEFT,
        ABOVE_CHART_RIGHT,
        ABOVE_CHART_CENTER,
        PIECHART_CENTER;

        /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
        public static LegendPosition[] valuesCustom() {
            LegendPosition[] legendPositionArrValuesCustom = values();
            int length = legendPositionArrValuesCustom.length;
            LegendPosition[] legendPositionArr = new LegendPosition[length];
            System.arraycopy(legendPositionArrValuesCustom, 0, legendPositionArr, 0, length);
            return legendPositionArr;
        }
    }

    public Legend() {
        this.mIsLegendCustom = false;
        this.mPosition = LegendPosition.BELOW_CHART_LEFT;
        this.mDirection = LegendDirection.LEFT_TO_RIGHT;
        this.mShape = LegendForm.SQUARE;
        this.mFormSize = 8.0f;
        this.mXEntrySpace = 6.0f;
        this.mYEntrySpace = 0.0f;
        this.mFormToTextSpace = 5.0f;
        this.mStackSpace = 3.0f;
        this.mMaxSizePercent = 0.95f;
        this.mNeededWidth = 0.0f;
        this.mNeededHeight = 0.0f;
        this.mTextHeightMax = 0.0f;
        this.mTextWidthMax = 0.0f;
        this.mWordWrapEnabled = false;
        this.mCalculatedLabelSizes = new FSize[0];
        this.mCalculatedLabelBreakPoints = new Boolean[0];
        this.mCalculatedLineSizes = new FSize[0];
        this.mFormSize = Utils.convertDpToPixel(8.0f);
        this.mXEntrySpace = Utils.convertDpToPixel(6.0f);
        this.mYEntrySpace = Utils.convertDpToPixel(0.0f);
        this.mFormToTextSpace = Utils.convertDpToPixel(5.0f);
        this.mTextSize = Utils.convertDpToPixel(10.0f);
        this.mStackSpace = Utils.convertDpToPixel(3.0f);
        this.mXOffset = Utils.convertDpToPixel(5.0f);
        this.mYOffset = Utils.convertDpToPixel(7.0f);
    }

    public Legend(int[] iArr, String[] strArr) {
        this();
        if (iArr == null || strArr == null) {
            throw new IllegalArgumentException("colors array or labels array is NULL");
        }
        if (iArr.length != strArr.length) {
            throw new IllegalArgumentException("colors array and labels array need to be of same size");
        }
        this.mColors = iArr;
        this.mLabels = strArr;
    }

    public Legend(List<Integer> list, List<String> list2) {
        this();
        if (list == null || list2 == null) {
            throw new IllegalArgumentException("colors array or labels array is NULL");
        }
        if (list.size() != list2.size()) {
            throw new IllegalArgumentException("colors array and labels array need to be of same size");
        }
        this.mColors = Utils.convertIntegers(list);
        this.mLabels = Utils.convertStrings(list2);
    }

    public void setComputedColors(List<Integer> list) {
        this.mColors = Utils.convertIntegers(list);
    }

    public void setComputedLabels(List<String> list) {
        this.mLabels = Utils.convertStrings(list);
    }

    public float getMaximumEntryWidth(Paint paint) {
        float f = 0.0f;
        int i = 0;
        while (true) {
            String[] strArr = this.mLabels;
            if (i < strArr.length) {
                if (strArr[i] != null) {
                    float fCalcTextWidth = Utils.calcTextWidth(paint, strArr[i]);
                    if (fCalcTextWidth > f) {
                        f = fCalcTextWidth;
                    }
                }
                i++;
            } else {
                return f + this.mFormSize + this.mFormToTextSpace;
            }
        }
    }

    public float getMaximumEntryHeight(Paint paint) {
        float f = 0.0f;
        int i = 0;
        while (true) {
            String[] strArr = this.mLabels;
            if (i >= strArr.length) {
                return f;
            }
            if (strArr[i] != null) {
                float fCalcTextHeight = Utils.calcTextHeight(paint, strArr[i]);
                if (fCalcTextHeight > f) {
                    f = fCalcTextHeight;
                }
            }
            i++;
        }
    }

    public int[] getColors() {
        return this.mColors;
    }

    public String[] getLabels() {
        return this.mLabels;
    }

    public String getLabel(int i) {
        return this.mLabels[i];
    }

    public int[] getExtraColors() {
        return this.mExtraColors;
    }

    public String[] getExtraLabels() {
        return this.mExtraLabels;
    }

    public void setExtra(List<Integer> list, List<String> list2) {
        this.mExtraColors = Utils.convertIntegers(list);
        this.mExtraLabels = Utils.convertStrings(list2);
    }

    public void setExtra(int[] iArr, String[] strArr) {
        this.mExtraColors = iArr;
        this.mExtraLabels = strArr;
    }

    public void setCustom(int[] iArr, String[] strArr) {
        if (iArr.length != strArr.length) {
            throw new IllegalArgumentException("colors array and labels array need to be of same size");
        }
        this.mLabels = strArr;
        this.mColors = iArr;
        this.mIsLegendCustom = true;
    }

    public void setCustom(List<Integer> list, List<String> list2) {
        if (list.size() != list2.size()) {
            throw new IllegalArgumentException("colors array and labels array need to be of same size");
        }
        this.mColors = Utils.convertIntegers(list);
        this.mLabels = Utils.convertStrings(list2);
        this.mIsLegendCustom = true;
    }

    public void resetCustom() {
        this.mIsLegendCustom = false;
    }

    public boolean isLegendCustom() {
        return this.mIsLegendCustom;
    }

    public LegendPosition getPosition() {
        return this.mPosition;
    }

    public void setPosition(LegendPosition legendPosition) {
        this.mPosition = legendPosition;
    }

    public LegendDirection getDirection() {
        return this.mDirection;
    }

    public void setDirection(LegendDirection legendDirection) {
        this.mDirection = legendDirection;
    }

    public LegendForm getForm() {
        return this.mShape;
    }

    public void setForm(LegendForm legendForm) {
        this.mShape = legendForm;
    }

    public void setFormSize(float f) {
        this.mFormSize = Utils.convertDpToPixel(f);
    }

    public float getFormSize() {
        return this.mFormSize;
    }

    public float getXEntrySpace() {
        return this.mXEntrySpace;
    }

    public void setXEntrySpace(float f) {
        this.mXEntrySpace = Utils.convertDpToPixel(f);
    }

    public float getYEntrySpace() {
        return this.mYEntrySpace;
    }

    public void setYEntrySpace(float f) {
        this.mYEntrySpace = Utils.convertDpToPixel(f);
    }

    public float getFormToTextSpace() {
        return this.mFormToTextSpace;
    }

    public void setFormToTextSpace(float f) {
        this.mFormToTextSpace = Utils.convertDpToPixel(f);
    }

    public float getStackSpace() {
        return this.mStackSpace;
    }

    public void setStackSpace(float f) {
        this.mStackSpace = f;
    }

    public float getFullWidth(Paint paint) {
        float f;
        float fCalcTextWidth = 0.0f;
        int i = 0;
        while (true) {
            String[] strArr = this.mLabels;
            if (i >= strArr.length) {
                return fCalcTextWidth;
            }
            if (strArr[i] != null) {
                if (this.mColors[i] != -2) {
                    fCalcTextWidth += this.mFormSize + this.mFormToTextSpace;
                }
                fCalcTextWidth += Utils.calcTextWidth(paint, this.mLabels[i]);
                if (i < this.mLabels.length - 1) {
                    f = this.mXEntrySpace;
                    fCalcTextWidth += f;
                }
            } else {
                fCalcTextWidth += this.mFormSize;
                if (i < strArr.length - 1) {
                    f = this.mStackSpace;
                    fCalcTextWidth += f;
                }
            }
            i++;
        }
    }

    public float getFullHeight(Paint paint) {
        float fCalcTextHeight = 0.0f;
        int i = 0;
        while (true) {
            String[] strArr = this.mLabels;
            if (i >= strArr.length) {
                return fCalcTextHeight;
            }
            if (strArr[i] != null) {
                fCalcTextHeight += Utils.calcTextHeight(paint, strArr[i]);
                if (i < this.mLabels.length - 1) {
                    fCalcTextHeight += this.mYEntrySpace;
                }
            }
            i++;
        }
    }

    public void setWordWrapEnabled(boolean z) {
        this.mWordWrapEnabled = z;
    }

    public boolean isWordWrapEnabled() {
        return this.mWordWrapEnabled;
    }

    public float getMaxSizePercent() {
        return this.mMaxSizePercent;
    }

    public void setMaxSizePercent(float f) {
        this.mMaxSizePercent = f;
    }

    public FSize[] getCalculatedLabelSizes() {
        return this.mCalculatedLabelSizes;
    }

    public Boolean[] getCalculatedLabelBreakPoints() {
        return this.mCalculatedLabelBreakPoints;
    }

    public FSize[] getCalculatedLineSizes() {
        return this.mCalculatedLineSizes;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void calculateDimensions(Paint paint, ViewPortHandler viewPortHandler) {
        float f;
        if (this.mPosition == LegendPosition.RIGHT_OF_CHART || this.mPosition == LegendPosition.RIGHT_OF_CHART_CENTER || this.mPosition == LegendPosition.LEFT_OF_CHART || this.mPosition == LegendPosition.LEFT_OF_CHART_CENTER || this.mPosition == LegendPosition.PIECHART_CENTER) {
            this.mNeededWidth = getMaximumEntryWidth(paint);
            this.mNeededHeight = getFullHeight(paint);
            this.mTextWidthMax = this.mNeededWidth;
            this.mTextHeightMax = getMaximumEntryHeight(paint);
            return;
        }
        if (this.mPosition == LegendPosition.BELOW_CHART_LEFT || this.mPosition == LegendPosition.BELOW_CHART_RIGHT || this.mPosition == LegendPosition.BELOW_CHART_CENTER || this.mPosition == LegendPosition.ABOVE_CHART_LEFT || this.mPosition == LegendPosition.ABOVE_CHART_RIGHT || this.mPosition == LegendPosition.ABOVE_CHART_CENTER) {
            int length = this.mLabels.length;
            float lineHeight = Utils.getLineHeight(paint);
            float lineSpacing = Utils.getLineSpacing(paint) + this.mYEntrySpace;
            float fContentWidth = viewPortHandler.contentWidth();
            ArrayList arrayList = new ArrayList(length);
            ArrayList arrayList2 = new ArrayList(length);
            ArrayList arrayList3 = new ArrayList();
            boolean z = false;
            int i = 0;
            float fMax = 0.0f;
            int i2 = -1;
            float f2 = 0.0f;
            float f3 = 0.0f;
            while (i < length) {
                boolean z2 = this.mColors[i] != -2;
                arrayList2.add(Boolean.valueOf(z));
                float f4 = i2 == -1 ? 0.0f : this.mStackSpace + f2;
                String[] strArr = this.mLabels;
                if (strArr[i] != null) {
                    arrayList.add(Utils.calcTextSize(paint, strArr[i]));
                    f = lineSpacing;
                    f2 = f4 + (z2 ? this.mFormToTextSpace + this.mFormSize : 0.0f) + ((FSize) arrayList.get(i)).width;
                } else {
                    f = lineSpacing;
                    arrayList.add(new FSize(0.0f, 0.0f));
                    f2 = f4 + (z2 ? this.mFormSize : 0.0f);
                    if (i2 == -1) {
                        i2 = i;
                    }
                }
                if (this.mLabels[i] != null || i == length - 1) {
                    float f5 = f3 == 0.0f ? 0.0f : this.mXEntrySpace;
                    if (!this.mWordWrapEnabled || f3 == 0.0f || fContentWidth - f3 >= f5 + f2) {
                        f3 += f5 + f2;
                    } else {
                        arrayList3.add(new FSize(f3, lineHeight));
                        float fMax2 = Math.max(fMax, f3);
                        arrayList2.set(i2 > -1 ? i2 : i, true);
                        fMax = fMax2;
                        f3 = f2;
                    }
                    if (i == length - 1) {
                        arrayList3.add(new FSize(f3, lineHeight));
                        fMax = Math.max(fMax, f3);
                    }
                }
                if (this.mLabels[i] != null) {
                    i2 = -1;
                }
                i++;
                lineSpacing = f;
                z = false;
            }
            this.mCalculatedLabelSizes = (FSize[]) arrayList.toArray(new FSize[arrayList.size()]);
            this.mCalculatedLabelBreakPoints = (Boolean[]) arrayList2.toArray(new Boolean[arrayList2.size()]);
            this.mCalculatedLineSizes = (FSize[]) arrayList3.toArray(new FSize[arrayList3.size()]);
            this.mTextWidthMax = getMaximumEntryWidth(paint);
            this.mTextHeightMax = getMaximumEntryHeight(paint);
            this.mNeededWidth = fMax;
            FSize[] fSizeArr = this.mCalculatedLineSizes;
            float length2 = lineHeight * fSizeArr.length;
            int length3 = z;
            if (fSizeArr.length != 0) {
                length3 = fSizeArr.length - 1;
            }
            this.mNeededHeight = length2 + (lineSpacing * length3);
            return;
        }
        this.mNeededWidth = getFullWidth(paint);
        this.mNeededHeight = getMaximumEntryHeight(paint);
        this.mTextWidthMax = getMaximumEntryWidth(paint);
        this.mTextHeightMax = this.mNeededHeight;
    }
}
