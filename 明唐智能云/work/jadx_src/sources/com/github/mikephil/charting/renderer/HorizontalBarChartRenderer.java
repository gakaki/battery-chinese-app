package com.github.mikephil.charting.renderer;

import android.graphics.Canvas;
import android.graphics.Paint;
import com.github.mikephil.charting.animation.ChartAnimator;
import com.github.mikephil.charting.buffer.BarBuffer;
import com.github.mikephil.charting.buffer.HorizontalBarBuffer;
import com.github.mikephil.charting.data.BarData;
import com.github.mikephil.charting.data.BarDataSet;
import com.github.mikephil.charting.data.BarEntry;
import com.github.mikephil.charting.formatter.ValueFormatter;
import com.github.mikephil.charting.interfaces.BarDataProvider;
import com.github.mikephil.charting.utils.Transformer;
import com.github.mikephil.charting.utils.Utils;
import com.github.mikephil.charting.utils.ViewPortHandler;
import java.util.List;
import org.android.agoo.common.AgooConstants;

/* JADX INFO: loaded from: classes.dex */
public class HorizontalBarChartRenderer extends BarChartRenderer {
    public HorizontalBarChartRenderer(BarDataProvider barDataProvider, ChartAnimator chartAnimator, ViewPortHandler viewPortHandler) {
        super(barDataProvider, chartAnimator, viewPortHandler);
        this.mValuePaint.setTextAlign(Paint.Align.LEFT);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.github.mikephil.charting.renderer.BarChartRenderer, com.github.mikephil.charting.renderer.DataRenderer
    public void initBuffers() {
        BarData barData = this.mChart.getBarData();
        this.mBarBuffers = new HorizontalBarBuffer[barData.getDataSetCount()];
        for (int i = 0; i < this.mBarBuffers.length; i++) {
            BarDataSet barDataSet = (BarDataSet) barData.getDataSetByIndex(i);
            this.mBarBuffers[i] = new HorizontalBarBuffer(barDataSet.getValueCount() * 4 * barDataSet.getStackSize(), barData.getGroupSpace(), barData.getDataSetCount(), barDataSet.isStacked());
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.github.mikephil.charting.renderer.BarChartRenderer
    protected void drawDataSet(Canvas canvas, BarDataSet barDataSet, int i) {
        Transformer transformer = this.mChart.getTransformer(barDataSet.getAxisDependency());
        this.mShadowPaint.setColor(barDataSet.getBarShadowColor());
        float phaseX = this.mAnimator.getPhaseX();
        float phaseY = this.mAnimator.getPhaseY();
        List<T> yVals = barDataSet.getYVals();
        BarBuffer barBuffer = this.mBarBuffers[i];
        barBuffer.setPhases(phaseX, phaseY);
        barBuffer.setBarSpace(barDataSet.getBarSpace());
        barBuffer.setDataSet(i);
        barBuffer.setInverted(this.mChart.isInverted(barDataSet.getAxisDependency()));
        barBuffer.feed(yVals);
        transformer.pointValuesToPixel(barBuffer.buffer);
        for (int i2 = 0; i2 < barBuffer.size(); i2 += 4) {
            int i3 = i2 + 3;
            if (!this.mViewPortHandler.isInBoundsTop(barBuffer.buffer[i3])) {
                return;
            }
            int i4 = i2 + 1;
            if (this.mViewPortHandler.isInBoundsBottom(barBuffer.buffer[i4])) {
                if (this.mChart.isDrawBarShadowEnabled()) {
                    canvas.drawRect(this.mViewPortHandler.contentLeft(), barBuffer.buffer[i4], this.mViewPortHandler.contentRight(), barBuffer.buffer[i3], this.mShadowPaint);
                }
                this.mRenderPaint.setColor(barDataSet.getColor(i2 / 4));
                canvas.drawRect(barBuffer.buffer[i2], barBuffer.buffer[i4], barBuffer.buffer[i2 + 2], barBuffer.buffer[i3], this.mRenderPaint);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.github.mikephil.charting.renderer.BarChartRenderer, com.github.mikephil.charting.renderer.DataRenderer
    public void drawValues(Canvas canvas) {
        List list;
        boolean z;
        List list2;
        ValueFormatter valueFormatter;
        Transformer transformer;
        float f;
        float f2;
        List list3;
        boolean z2;
        if (passesCheck()) {
            List dataSets = this.mChart.getBarData().getDataSets();
            float fConvertDpToPixel = Utils.convertDpToPixel(5.0f);
            boolean zIsDrawValueAboveBarEnabled = this.mChart.isDrawValueAboveBarEnabled();
            int i = 0;
            while (i < this.mChart.getBarData().getDataSetCount()) {
                BarDataSet barDataSet = (BarDataSet) dataSets.get(i);
                if (!barDataSet.isDrawValuesEnabled() || barDataSet.getEntryCount() == 0) {
                    list = dataSets;
                    z = zIsDrawValueAboveBarEnabled;
                } else {
                    boolean zIsInverted = this.mChart.isInverted(barDataSet.getAxisDependency());
                    applyValueTextStyle(barDataSet);
                    float fCalcTextHeight = Utils.calcTextHeight(this.mValuePaint, AgooConstants.ACK_REMOVE_PACKAGE) / 2.0f;
                    ValueFormatter valueFormatter2 = barDataSet.getValueFormatter();
                    Transformer transformer2 = this.mChart.getTransformer(barDataSet.getAxisDependency());
                    List yVals = barDataSet.getYVals();
                    float[] transformedValues = getTransformedValues(transformer2, yVals, i);
                    if (barDataSet.isStacked()) {
                        list = dataSets;
                        z = zIsDrawValueAboveBarEnabled;
                        int i2 = 0;
                        while (i2 < (transformedValues.length - 1) * this.mAnimator.getPhaseX()) {
                            BarEntry barEntry = (BarEntry) yVals.get(i2 / 2);
                            float[] vals = barEntry.getVals();
                            if (vals == null) {
                                int i3 = i2 + 1;
                                if (!this.mViewPortHandler.isInBoundsTop(transformedValues[i3])) {
                                    break;
                                }
                                if (this.mViewPortHandler.isInBoundsX(transformedValues[i2]) && this.mViewPortHandler.isInBoundsBottom(transformedValues[i3])) {
                                    String formattedValue = valueFormatter2.getFormattedValue(barEntry.getVal(), barEntry, i, this.mViewPortHandler);
                                    float fCalcTextWidth = Utils.calcTextWidth(this.mValuePaint, formattedValue);
                                    float f3 = z ? fConvertDpToPixel : -(fCalcTextWidth + fConvertDpToPixel);
                                    list2 = yVals;
                                    float f4 = z ? -(fCalcTextWidth + fConvertDpToPixel) : fConvertDpToPixel;
                                    if (zIsInverted) {
                                        f3 = (-f3) - fCalcTextWidth;
                                        f4 = (-f4) - fCalcTextWidth;
                                    }
                                    float f5 = transformedValues[i2];
                                    if (barEntry.getVal() >= 0.0f) {
                                        f4 = f3;
                                    }
                                    drawValue(canvas, formattedValue, f5 + f4, transformedValues[i3] + fCalcTextHeight);
                                    valueFormatter = valueFormatter2;
                                    transformer = transformer2;
                                } else {
                                    valueFormatter = valueFormatter2;
                                    transformer = transformer2;
                                    list2 = yVals;
                                }
                            } else {
                                list2 = yVals;
                                int length = vals.length * 2;
                                float[] fArr = new float[length];
                                float f6 = -barEntry.getNegativeSum();
                                int i4 = 0;
                                float f7 = 0.0f;
                                int i5 = 0;
                                while (i4 < length) {
                                    BarEntry barEntry2 = barEntry;
                                    int i6 = length;
                                    ValueFormatter valueFormatter3 = valueFormatter2;
                                    Transformer transformer3 = transformer2;
                                    float f8 = vals[i5];
                                    if (f8 >= 0.0f) {
                                        f2 = f7 + f8;
                                        f = f2;
                                    } else {
                                        float f9 = f6;
                                        f6 -= f8;
                                        f = f7;
                                        f2 = f9;
                                    }
                                    fArr[i4] = f2 * this.mAnimator.getPhaseY();
                                    i4 += 2;
                                    i5++;
                                    f7 = f;
                                    length = i6;
                                    barEntry = barEntry2;
                                    valueFormatter2 = valueFormatter3;
                                    transformer2 = transformer3;
                                }
                                transformer2.pointValuesToPixel(fArr);
                                int i7 = 0;
                                while (i7 < length) {
                                    float f10 = vals[i7 / 2];
                                    int i8 = length;
                                    String formattedValue2 = valueFormatter2.getFormattedValue(f10, barEntry, i, this.mViewPortHandler);
                                    BarEntry barEntry3 = barEntry;
                                    float fCalcTextWidth2 = Utils.calcTextWidth(this.mValuePaint, formattedValue2);
                                    valueFormatter = valueFormatter2;
                                    float f11 = z ? fConvertDpToPixel : -(fCalcTextWidth2 + fConvertDpToPixel);
                                    transformer = transformer2;
                                    float f12 = z ? -(fCalcTextWidth2 + fConvertDpToPixel) : fConvertDpToPixel;
                                    if (zIsInverted) {
                                        f11 = (-f11) - fCalcTextWidth2;
                                        f12 = (-f12) - fCalcTextWidth2;
                                    }
                                    float f13 = fArr[i7];
                                    if (f10 < 0.0f) {
                                        f11 = f12;
                                    }
                                    float f14 = f13 + f11;
                                    float f15 = transformedValues[i2 + 1];
                                    if (!this.mViewPortHandler.isInBoundsTop(f15)) {
                                        break;
                                    }
                                    if (this.mViewPortHandler.isInBoundsX(f14) && this.mViewPortHandler.isInBoundsBottom(f15)) {
                                        drawValue(canvas, formattedValue2, f14, f15 + fCalcTextHeight);
                                    }
                                    i7 += 2;
                                    length = i8;
                                    barEntry = barEntry3;
                                    valueFormatter2 = valueFormatter;
                                    transformer2 = transformer;
                                }
                                valueFormatter = valueFormatter2;
                                transformer = transformer2;
                            }
                            i2 += 2;
                            yVals = list2;
                            valueFormatter2 = valueFormatter;
                            transformer2 = transformer;
                        }
                    } else {
                        int i9 = 0;
                        while (i9 < transformedValues.length * this.mAnimator.getPhaseX()) {
                            int i10 = i9 + 1;
                            if (!this.mViewPortHandler.isInBoundsTop(transformedValues[i10])) {
                                break;
                            }
                            if (this.mViewPortHandler.isInBoundsX(transformedValues[i9]) && this.mViewPortHandler.isInBoundsBottom(transformedValues[i10])) {
                                BarEntry barEntry4 = (BarEntry) yVals.get(i9 / 2);
                                float val = barEntry4.getVal();
                                String formattedValue3 = valueFormatter2.getFormattedValue(val, barEntry4, i, this.mViewPortHandler);
                                float fCalcTextWidth3 = Utils.calcTextWidth(this.mValuePaint, formattedValue3);
                                list3 = dataSets;
                                float f16 = zIsDrawValueAboveBarEnabled ? fConvertDpToPixel : -(fCalcTextWidth3 + fConvertDpToPixel);
                                z2 = zIsDrawValueAboveBarEnabled;
                                float f17 = zIsDrawValueAboveBarEnabled ? -(fCalcTextWidth3 + fConvertDpToPixel) : fConvertDpToPixel;
                                if (zIsInverted) {
                                    f16 = (-f16) - fCalcTextWidth3;
                                    f17 = (-f17) - fCalcTextWidth3;
                                }
                                float f18 = transformedValues[i9];
                                if (val < 0.0f) {
                                    f16 = f17;
                                }
                                drawValue(canvas, formattedValue3, f18 + f16, transformedValues[i10] + fCalcTextHeight);
                            } else {
                                list3 = dataSets;
                                z2 = zIsDrawValueAboveBarEnabled;
                            }
                            i9 += 2;
                            dataSets = list3;
                            zIsDrawValueAboveBarEnabled = z2;
                        }
                        list = dataSets;
                        z = zIsDrawValueAboveBarEnabled;
                    }
                }
                i++;
                dataSets = list;
                zIsDrawValueAboveBarEnabled = z;
            }
        }
    }

    protected void drawValue(Canvas canvas, String str, float f, float f2) {
        canvas.drawText(str, f, f2, this.mValuePaint);
    }

    @Override // com.github.mikephil.charting.renderer.BarChartRenderer
    protected void prepareBarHighlight(float f, float f2, float f3, float f4, Transformer transformer) {
        this.mBarRect.set(f2, (f - 0.5f) + f4, f3, (f + 0.5f) - f4);
        transformer.rectValueToPixelHorizontal(this.mBarRect, this.mAnimator.getPhaseY());
    }

    @Override // com.github.mikephil.charting.renderer.BarChartRenderer
    public float[] getTransformedValues(Transformer transformer, List<BarEntry> list, int i) {
        return transformer.generateTransformedValuesHorizontalBarChart(list, i, this.mChart.getBarData(), this.mAnimator.getPhaseY());
    }

    @Override // com.github.mikephil.charting.renderer.BarChartRenderer
    protected boolean passesCheck() {
        return ((float) this.mChart.getBarData().getYValCount()) < ((float) this.mChart.getMaxVisibleCount()) * this.mViewPortHandler.getScaleY();
    }
}
