package com.github.mikephil.charting.renderer;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Typeface;
import com.github.mikephil.charting.components.Legend;
import com.github.mikephil.charting.utils.FSize;
import com.github.mikephil.charting.utils.Utils;
import com.github.mikephil.charting.utils.ViewPortHandler;

/* JADX INFO: loaded from: classes.dex */
public class LegendRenderer extends Renderer {
    private static /* synthetic */ int[] $SWITCH_TABLE$com$github$mikephil$charting$components$Legend$LegendForm;
    private static /* synthetic */ int[] $SWITCH_TABLE$com$github$mikephil$charting$components$Legend$LegendPosition;
    protected Legend mLegend;
    protected Paint mLegendFormPaint;
    protected Paint mLegendLabelPaint;

    static /* synthetic */ int[] $SWITCH_TABLE$com$github$mikephil$charting$components$Legend$LegendForm() {
        int[] iArr = $SWITCH_TABLE$com$github$mikephil$charting$components$Legend$LegendForm;
        if (iArr != null) {
            return iArr;
        }
        int[] iArr2 = new int[Legend.LegendForm.valuesCustom().length];
        try {
            iArr2[Legend.LegendForm.CIRCLE.ordinal()] = 2;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr2[Legend.LegendForm.LINE.ordinal()] = 3;
        } catch (NoSuchFieldError unused2) {
        }
        try {
            iArr2[Legend.LegendForm.SQUARE.ordinal()] = 1;
        } catch (NoSuchFieldError unused3) {
        }
        $SWITCH_TABLE$com$github$mikephil$charting$components$Legend$LegendForm = iArr2;
        return iArr2;
    }

    static /* synthetic */ int[] $SWITCH_TABLE$com$github$mikephil$charting$components$Legend$LegendPosition() {
        int[] iArr = $SWITCH_TABLE$com$github$mikephil$charting$components$Legend$LegendPosition;
        if (iArr != null) {
            return iArr;
        }
        int[] iArr2 = new int[Legend.LegendPosition.valuesCustom().length];
        try {
            iArr2[Legend.LegendPosition.ABOVE_CHART_CENTER.ordinal()] = 12;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr2[Legend.LegendPosition.ABOVE_CHART_LEFT.ordinal()] = 10;
        } catch (NoSuchFieldError unused2) {
        }
        try {
            iArr2[Legend.LegendPosition.ABOVE_CHART_RIGHT.ordinal()] = 11;
        } catch (NoSuchFieldError unused3) {
        }
        try {
            iArr2[Legend.LegendPosition.BELOW_CHART_CENTER.ordinal()] = 9;
        } catch (NoSuchFieldError unused4) {
        }
        try {
            iArr2[Legend.LegendPosition.BELOW_CHART_LEFT.ordinal()] = 7;
        } catch (NoSuchFieldError unused5) {
        }
        try {
            iArr2[Legend.LegendPosition.BELOW_CHART_RIGHT.ordinal()] = 8;
        } catch (NoSuchFieldError unused6) {
        }
        try {
            iArr2[Legend.LegendPosition.LEFT_OF_CHART.ordinal()] = 4;
        } catch (NoSuchFieldError unused7) {
        }
        try {
            iArr2[Legend.LegendPosition.LEFT_OF_CHART_CENTER.ordinal()] = 5;
        } catch (NoSuchFieldError unused8) {
        }
        try {
            iArr2[Legend.LegendPosition.LEFT_OF_CHART_INSIDE.ordinal()] = 6;
        } catch (NoSuchFieldError unused9) {
        }
        try {
            iArr2[Legend.LegendPosition.PIECHART_CENTER.ordinal()] = 13;
        } catch (NoSuchFieldError unused10) {
        }
        try {
            iArr2[Legend.LegendPosition.RIGHT_OF_CHART.ordinal()] = 1;
        } catch (NoSuchFieldError unused11) {
        }
        try {
            iArr2[Legend.LegendPosition.RIGHT_OF_CHART_CENTER.ordinal()] = 2;
        } catch (NoSuchFieldError unused12) {
        }
        try {
            iArr2[Legend.LegendPosition.RIGHT_OF_CHART_INSIDE.ordinal()] = 3;
        } catch (NoSuchFieldError unused13) {
        }
        $SWITCH_TABLE$com$github$mikephil$charting$components$Legend$LegendPosition = iArr2;
        return iArr2;
    }

    public LegendRenderer(ViewPortHandler viewPortHandler, Legend legend) {
        super(viewPortHandler);
        this.mLegend = legend;
        Paint paint = new Paint(1);
        this.mLegendLabelPaint = paint;
        paint.setTextSize(Utils.convertDpToPixel(9.0f));
        this.mLegendLabelPaint.setTextAlign(Paint.Align.LEFT);
        Paint paint2 = new Paint(1);
        this.mLegendFormPaint = paint2;
        paint2.setStyle(Paint.Style.FILL);
        this.mLegendFormPaint.setStrokeWidth(3.0f);
    }

    public Paint getLabelPaint() {
        return this.mLegendLabelPaint;
    }

    public Paint getFormPaint() {
        return this.mLegendFormPaint;
    }

    /* JADX WARN: Removed duplicated region for block: B:30:0x00ab  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void computeLegend(com.github.mikephil.charting.data.ChartData<?> r12) {
        /*
            Method dump skipped, instruction units count: 338
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.github.mikephil.charting.renderer.LegendRenderer.computeLegend(com.github.mikephil.charting.data.ChartData):void");
    }

    public void renderLegend(Canvas canvas) {
        float fContentTop;
        float chartHeight;
        float f;
        int i;
        float fCalcTextWidth;
        float fContentLeft;
        float f2;
        int i2;
        FSize[] fSizeArr;
        float f3;
        int i3;
        float f4;
        int i4;
        Legend.LegendPosition legendPosition;
        float f5;
        Legend.LegendDirection legendDirection;
        float f6;
        if (this.mLegend.isEnabled()) {
            Typeface typeface = this.mLegend.getTypeface();
            if (typeface != null) {
                this.mLegendLabelPaint.setTypeface(typeface);
            }
            this.mLegendLabelPaint.setTextSize(this.mLegend.getTextSize());
            this.mLegendLabelPaint.setColor(this.mLegend.getTextColor());
            float lineHeight = Utils.getLineHeight(this.mLegendLabelPaint);
            float lineSpacing = Utils.getLineSpacing(this.mLegendLabelPaint) + this.mLegend.getYEntrySpace();
            float fCalcTextHeight = lineHeight - (Utils.calcTextHeight(this.mLegendLabelPaint, "ABC") / 2.0f);
            String[] labels = this.mLegend.getLabels();
            int[] colors = this.mLegend.getColors();
            float formToTextSpace = this.mLegend.getFormToTextSpace();
            float xEntrySpace = this.mLegend.getXEntrySpace();
            Legend.LegendDirection direction = this.mLegend.getDirection();
            float formSize = this.mLegend.getFormSize();
            float stackSpace = this.mLegend.getStackSpace();
            float yOffset = this.mLegend.getYOffset();
            float xOffset = this.mLegend.getXOffset();
            Legend.LegendPosition position = this.mLegend.getPosition();
            float chartHeight2 = 0.0f;
            switch ($SWITCH_TABLE$com$github$mikephil$charting$components$Legend$LegendPosition()[position.ordinal()]) {
                case 1:
                case 2:
                case 3:
                case 4:
                case 5:
                case 6:
                case 13:
                    if (position == Legend.LegendPosition.PIECHART_CENTER) {
                        float chartWidth = (this.mViewPortHandler.getChartWidth() / 2.0f) + ((direction == Legend.LegendDirection.LEFT_TO_RIGHT ? -this.mLegend.mTextWidthMax : this.mLegend.mTextWidthMax) / 2.0f);
                        chartHeight = ((this.mViewPortHandler.getChartHeight() / 2.0f) - (this.mLegend.mNeededHeight / 2.0f)) + this.mLegend.getYOffset();
                        f = chartWidth;
                    } else {
                        if (position == Legend.LegendPosition.RIGHT_OF_CHART || position == Legend.LegendPosition.RIGHT_OF_CHART_CENTER || position == Legend.LegendPosition.RIGHT_OF_CHART_INSIDE) {
                            xOffset = this.mViewPortHandler.getChartWidth() - xOffset;
                            if (direction == Legend.LegendDirection.LEFT_TO_RIGHT) {
                                xOffset -= this.mLegend.mTextWidthMax;
                            }
                        } else if (direction == Legend.LegendDirection.RIGHT_TO_LEFT) {
                            xOffset += this.mLegend.mTextWidthMax;
                        }
                        if (position == Legend.LegendPosition.RIGHT_OF_CHART || position == Legend.LegendPosition.LEFT_OF_CHART) {
                            fContentTop = this.mViewPortHandler.contentTop();
                        } else if (position == Legend.LegendPosition.RIGHT_OF_CHART_CENTER || position == Legend.LegendPosition.LEFT_OF_CHART_CENTER) {
                            chartHeight = (this.mViewPortHandler.getChartHeight() / 2.0f) - (this.mLegend.mNeededHeight / 2.0f);
                            f = xOffset;
                        } else {
                            fContentTop = this.mViewPortHandler.contentTop();
                        }
                        chartHeight = fContentTop + yOffset;
                        f = xOffset;
                    }
                    float f7 = chartHeight;
                    float f8 = 0.0f;
                    boolean z = false;
                    for (int i5 = 0; i5 < labels.length; i5 = i + 1) {
                        Boolean boolValueOf = Boolean.valueOf(colors[i5] != -2);
                        if (boolValueOf.booleanValue()) {
                            fCalcTextWidth = direction == Legend.LegendDirection.LEFT_TO_RIGHT ? f + f8 : f - (formSize - f8);
                            i = i5;
                            drawForm(canvas, fCalcTextWidth, f7 + fCalcTextHeight, i5, this.mLegend);
                            if (direction == Legend.LegendDirection.LEFT_TO_RIGHT) {
                                fCalcTextWidth += formSize;
                            }
                        } else {
                            i = i5;
                            fCalcTextWidth = f;
                        }
                        if (labels[i] != null) {
                            if (boolValueOf.booleanValue() && !z) {
                                fCalcTextWidth += direction == Legend.LegendDirection.LEFT_TO_RIGHT ? formToTextSpace : -formToTextSpace;
                            } else if (z) {
                                fCalcTextWidth = f;
                            }
                            if (direction == Legend.LegendDirection.RIGHT_TO_LEFT) {
                                fCalcTextWidth -= Utils.calcTextWidth(this.mLegendLabelPaint, labels[i]);
                            }
                            float f9 = fCalcTextWidth;
                            if (!z) {
                                drawLabel(canvas, f9, f7 + lineHeight, labels[i]);
                            } else {
                                f7 += lineHeight + lineSpacing;
                                drawLabel(canvas, f9, f7 + lineHeight, labels[i]);
                            }
                            f7 += lineHeight + lineSpacing;
                            f8 = 0.0f;
                        } else {
                            f8 += formSize + stackSpace;
                            z = true;
                        }
                    }
                    break;
                case 7:
                case 8:
                case 9:
                case 10:
                case 11:
                case 12:
                    float fContentWidth = this.mViewPortHandler.contentWidth();
                    if (position == Legend.LegendPosition.BELOW_CHART_LEFT || position == Legend.LegendPosition.ABOVE_CHART_LEFT) {
                        fContentLeft = xOffset + this.mViewPortHandler.contentLeft();
                        if (direction == Legend.LegendDirection.RIGHT_TO_LEFT) {
                            f2 = this.mLegend.mNeededWidth;
                            fContentLeft += f2;
                        }
                    } else if (position == Legend.LegendPosition.BELOW_CHART_RIGHT || position == Legend.LegendPosition.ABOVE_CHART_RIGHT) {
                        fContentLeft = this.mViewPortHandler.contentRight() - xOffset;
                        if (direction == Legend.LegendDirection.LEFT_TO_RIGHT) {
                            fContentLeft -= this.mLegend.mNeededWidth;
                        }
                    } else {
                        fContentLeft = this.mViewPortHandler.contentLeft();
                        f2 = fContentWidth / 2.0f;
                        fContentLeft += f2;
                    }
                    float f10 = fContentLeft;
                    FSize[] calculatedLineSizes = this.mLegend.getCalculatedLineSizes();
                    FSize[] calculatedLabelSizes = this.mLegend.getCalculatedLabelSizes();
                    Boolean[] calculatedLabelBreakPoints = this.mLegend.getCalculatedLabelBreakPoints();
                    float f11 = stackSpace;
                    if (position != Legend.LegendPosition.ABOVE_CHART_LEFT && position != Legend.LegendPosition.ABOVE_CHART_RIGHT && position != Legend.LegendPosition.ABOVE_CHART_CENTER) {
                        chartHeight2 = (this.mViewPortHandler.getChartHeight() - yOffset) - this.mLegend.mNeededHeight;
                    }
                    int length = labels.length;
                    float f12 = f10;
                    float f13 = xEntrySpace;
                    int i6 = 0;
                    int i7 = 0;
                    while (i6 < length) {
                        int i8 = length;
                        if (i6 < calculatedLabelBreakPoints.length && calculatedLabelBreakPoints[i6].booleanValue()) {
                            chartHeight2 += lineHeight + lineSpacing;
                            f12 = f10;
                        }
                        if (f12 == f10 && position == Legend.LegendPosition.BELOW_CHART_CENTER && i7 < calculatedLineSizes.length) {
                            f12 += (direction == Legend.LegendDirection.RIGHT_TO_LEFT ? calculatedLineSizes[i7].width : -calculatedLineSizes[i7].width) / 2.0f;
                            i7++;
                        }
                        Boolean[] boolArr = calculatedLabelBreakPoints;
                        boolean z2 = colors[i6] != -2;
                        boolean z3 = labels[i6] == null;
                        if (z2) {
                            if (direction == Legend.LegendDirection.RIGHT_TO_LEFT) {
                                f12 -= formSize;
                            }
                            i2 = i6;
                            fSizeArr = calculatedLineSizes;
                            f3 = f10;
                            legendPosition = position;
                            i3 = i7;
                            f4 = f11;
                            i4 = i8;
                            f5 = lineSpacing;
                            legendDirection = direction;
                            drawForm(canvas, f12, chartHeight2 + fCalcTextHeight, i2, this.mLegend);
                            if (legendDirection == Legend.LegendDirection.LEFT_TO_RIGHT) {
                                f12 += formSize;
                            }
                        } else {
                            i2 = i6;
                            fSizeArr = calculatedLineSizes;
                            f3 = f10;
                            i3 = i7;
                            f4 = f11;
                            i4 = i8;
                            legendPosition = position;
                            f5 = lineSpacing;
                            legendDirection = direction;
                        }
                        if (!z3) {
                            if (z2) {
                                f12 += legendDirection == Legend.LegendDirection.RIGHT_TO_LEFT ? -formToTextSpace : formToTextSpace;
                            }
                            if (legendDirection == Legend.LegendDirection.RIGHT_TO_LEFT) {
                                f12 -= calculatedLabelSizes[i2].width;
                            }
                            float f14 = f12;
                            drawLabel(canvas, f14, chartHeight2 + lineHeight, labels[i2]);
                            if (legendDirection == Legend.LegendDirection.LEFT_TO_RIGHT) {
                                f14 += calculatedLabelSizes[i2].width;
                            }
                            f6 = f13;
                            f12 = f14 + (legendDirection == Legend.LegendDirection.RIGHT_TO_LEFT ? -f6 : f6);
                        } else {
                            f6 = f13;
                            f12 += legendDirection == Legend.LegendDirection.RIGHT_TO_LEFT ? -f4 : f4;
                        }
                        i6 = i2 + 1;
                        f13 = f6;
                        direction = legendDirection;
                        position = legendPosition;
                        length = i4;
                        lineSpacing = f5;
                        calculatedLabelBreakPoints = boolArr;
                        calculatedLineSizes = fSizeArr;
                        f10 = f3;
                        f11 = f4;
                        i7 = i3;
                    }
                    break;
            }
        }
    }

    protected void drawForm(Canvas canvas, float f, float f2, int i, Legend legend) {
        if (legend.getColors()[i] == -2) {
            return;
        }
        this.mLegendFormPaint.setColor(legend.getColors()[i]);
        float formSize = legend.getFormSize();
        float f3 = formSize / 2.0f;
        int i2 = $SWITCH_TABLE$com$github$mikephil$charting$components$Legend$LegendForm()[legend.getForm().ordinal()];
        if (i2 == 1) {
            canvas.drawRect(f, f2 - f3, f + formSize, f2 + f3, this.mLegendFormPaint);
        } else if (i2 == 2) {
            canvas.drawCircle(f + f3, f2, f3, this.mLegendFormPaint);
        } else {
            if (i2 != 3) {
                return;
            }
            canvas.drawLine(f, f2, f + formSize, f2, this.mLegendFormPaint);
        }
    }

    protected void drawLabel(Canvas canvas, float f, float f2, String str) {
        canvas.drawText(str, f, f2, this.mLegendLabelPaint);
    }
}
