package com.github.mikephil.charting.renderer;

import android.graphics.Canvas;
import android.graphics.Paint;
import com.github.mikephil.charting.animation.ChartAnimator;
import com.github.mikephil.charting.buffer.CandleBodyBuffer;
import com.github.mikephil.charting.buffer.CandleShadowBuffer;
import com.github.mikephil.charting.data.CandleData;
import com.github.mikephil.charting.data.CandleDataSet;
import com.github.mikephil.charting.data.CandleEntry;
import com.github.mikephil.charting.data.DataSet;
import com.github.mikephil.charting.highlight.Highlight;
import com.github.mikephil.charting.interfaces.CandleDataProvider;
import com.github.mikephil.charting.utils.Transformer;
import com.github.mikephil.charting.utils.Utils;
import com.github.mikephil.charting.utils.ViewPortHandler;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class CandleStickChartRenderer extends LineScatterCandleRadarRenderer {
    private CandleBodyBuffer[] mBodyBuffers;
    protected CandleDataProvider mChart;
    private CandleShadowBuffer[] mShadowBuffers;

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawExtras(Canvas canvas) {
    }

    public CandleStickChartRenderer(CandleDataProvider candleDataProvider, ChartAnimator chartAnimator, ViewPortHandler viewPortHandler) {
        super(chartAnimator, viewPortHandler);
        this.mChart = candleDataProvider;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void initBuffers() {
        CandleData candleData = this.mChart.getCandleData();
        this.mShadowBuffers = new CandleShadowBuffer[candleData.getDataSetCount()];
        this.mBodyBuffers = new CandleBodyBuffer[candleData.getDataSetCount()];
        for (int i = 0; i < this.mShadowBuffers.length; i++) {
            CandleDataSet candleDataSet = (CandleDataSet) candleData.getDataSetByIndex(i);
            this.mShadowBuffers[i] = new CandleShadowBuffer(candleDataSet.getValueCount() * 4);
            this.mBodyBuffers[i] = new CandleBodyBuffer(candleDataSet.getValueCount() * 4);
        }
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawData(Canvas canvas) {
        for (T t : this.mChart.getCandleData().getDataSets()) {
            if (t.isVisible() && t.getEntryCount() > 0) {
                drawDataSet(canvas, t);
            }
        }
    }

    protected void drawDataSet(Canvas canvas, CandleDataSet candleDataSet) {
        int shadowColor;
        int shadowColor2;
        int increasingColor;
        int decreasingColor;
        Transformer transformer = this.mChart.getTransformer(candleDataSet.getAxisDependency());
        float phaseX = this.mAnimator.getPhaseX();
        float phaseY = this.mAnimator.getPhaseY();
        int indexOfDataSet = this.mChart.getCandleData().getIndexOfDataSet(candleDataSet);
        List<T> yVals = candleDataSet.getYVals();
        int iMax = Math.max(this.mMinX, 0);
        int iMin = Math.min(this.mMaxX + 1, yVals.size());
        int i = (iMin - iMax) * 4;
        int iCeil = (int) Math.ceil((r10 * phaseX) + iMax);
        CandleBodyBuffer candleBodyBuffer = this.mBodyBuffers[indexOfDataSet];
        candleBodyBuffer.setBodySpace(candleDataSet.getBodySpace());
        candleBodyBuffer.setPhases(phaseX, phaseY);
        candleBodyBuffer.limitFrom(iMax);
        candleBodyBuffer.limitTo(iMin);
        candleBodyBuffer.feed(yVals);
        transformer.pointValuesToPixel(candleBodyBuffer.buffer);
        CandleShadowBuffer candleShadowBuffer = this.mShadowBuffers[indexOfDataSet];
        candleShadowBuffer.setPhases(phaseX, phaseY);
        candleShadowBuffer.limitFrom(iMax);
        candleShadowBuffer.limitTo(iMin);
        candleShadowBuffer.feed(yVals);
        transformer.pointValuesToPixel(candleShadowBuffer.buffer);
        this.mRenderPaint.setStrokeWidth(candleDataSet.getShadowWidth());
        for (int i2 = 0; i2 < i; i2 += 4) {
            int i3 = (i2 / 4) + iMax;
            CandleEntry candleEntry = (CandleEntry) yVals.get(i3);
            if (fitsBounds(candleEntry.getXIndex(), this.mMinX, iCeil)) {
                if (!candleDataSet.getShadowColorSameAsCandle()) {
                    Paint paint = this.mRenderPaint;
                    if (candleDataSet.getShadowColor() == -1) {
                        shadowColor = candleDataSet.getColor(i2);
                    } else {
                        shadowColor = candleDataSet.getShadowColor();
                    }
                    paint.setColor(shadowColor);
                } else if (candleEntry.getOpen() > candleEntry.getClose()) {
                    Paint paint2 = this.mRenderPaint;
                    if (candleDataSet.getDecreasingColor() == -1) {
                        decreasingColor = candleDataSet.getColor(i2);
                    } else {
                        decreasingColor = candleDataSet.getDecreasingColor();
                    }
                    paint2.setColor(decreasingColor);
                } else if (candleEntry.getOpen() < candleEntry.getClose()) {
                    Paint paint3 = this.mRenderPaint;
                    if (candleDataSet.getIncreasingColor() == -1) {
                        increasingColor = candleDataSet.getColor(i2);
                    } else {
                        increasingColor = candleDataSet.getIncreasingColor();
                    }
                    paint3.setColor(increasingColor);
                } else {
                    Paint paint4 = this.mRenderPaint;
                    if (candleDataSet.getShadowColor() == -1) {
                        shadowColor2 = candleDataSet.getColor(i2);
                    } else {
                        shadowColor2 = candleDataSet.getShadowColor();
                    }
                    paint4.setColor(shadowColor2);
                }
                this.mRenderPaint.setStyle(Paint.Style.STROKE);
                int i4 = i2 + 1;
                int i5 = i2 + 2;
                int i6 = i2 + 3;
                canvas.drawLine(candleShadowBuffer.buffer[i2], candleShadowBuffer.buffer[i4], candleShadowBuffer.buffer[i5], candleShadowBuffer.buffer[i6], this.mRenderPaint);
                float f = candleBodyBuffer.buffer[i2];
                float f2 = candleBodyBuffer.buffer[i4];
                float f3 = candleBodyBuffer.buffer[i5];
                float f4 = candleBodyBuffer.buffer[i6];
                if (f2 > f4) {
                    if (candleDataSet.getDecreasingColor() == -1) {
                        this.mRenderPaint.setColor(candleDataSet.getColor(i3));
                    } else {
                        this.mRenderPaint.setColor(candleDataSet.getDecreasingColor());
                    }
                    this.mRenderPaint.setStyle(candleDataSet.getDecreasingPaintStyle());
                    canvas.drawRect(f, f4, f3, f2, this.mRenderPaint);
                } else if (f2 < f4) {
                    if (candleDataSet.getIncreasingColor() == -1) {
                        this.mRenderPaint.setColor(candleDataSet.getColor(i3));
                    } else {
                        this.mRenderPaint.setColor(candleDataSet.getIncreasingColor());
                    }
                    this.mRenderPaint.setStyle(candleDataSet.getIncreasingPaintStyle());
                    canvas.drawRect(f, f2, f3, f4, this.mRenderPaint);
                } else {
                    this.mRenderPaint.setColor(candleDataSet.getShadowColor());
                    canvas.drawLine(f, f2, f3, f4, this.mRenderPaint);
                }
            }
        }
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawValues(Canvas canvas) {
        int i;
        if (this.mChart.getCandleData().getYValCount() < this.mChart.getMaxVisibleCount() * this.mViewPortHandler.getScaleX()) {
            List<T> dataSets = this.mChart.getCandleData().getDataSets();
            for (int i2 = 0; i2 < dataSets.size(); i2++) {
                DataSet<?> dataSet = (CandleDataSet) dataSets.get(i2);
                if (dataSet.isDrawValuesEnabled() && dataSet.getEntryCount() != 0) {
                    applyValueTextStyle(dataSet);
                    Transformer transformer = this.mChart.getTransformer(dataSet.getAxisDependency());
                    List<T> yVals = dataSet.getYVals();
                    int iMax = Math.max(this.mMinX, 0);
                    float[] fArrGenerateTransformedValuesCandle = transformer.generateTransformedValuesCandle(yVals, this.mAnimator.getPhaseX(), this.mAnimator.getPhaseY(), iMax, Math.min(this.mMaxX + 1, yVals.size()));
                    float fConvertDpToPixel = Utils.convertDpToPixel(5.0f);
                    int i3 = 0;
                    while (i3 < fArrGenerateTransformedValuesCandle.length) {
                        float f = fArrGenerateTransformedValuesCandle[i3];
                        float f2 = fArrGenerateTransformedValuesCandle[i3 + 1];
                        if (!this.mViewPortHandler.isInBoundsRight(f)) {
                            break;
                        }
                        if (this.mViewPortHandler.isInBoundsLeft(f) && this.mViewPortHandler.isInBoundsY(f2)) {
                            CandleEntry candleEntry = (CandleEntry) yVals.get((i3 / 2) + iMax);
                            i = i3;
                            drawValue(canvas, dataSet.getValueFormatter(), candleEntry.getHigh(), candleEntry, i2, f, f2 - fConvertDpToPixel);
                        } else {
                            i = i3;
                        }
                        i3 = i + 2;
                    }
                }
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawHighlighted(Canvas canvas, Highlight[] highlightArr) {
        CandleEntry candleEntry;
        for (int i = 0; i < highlightArr.length; i++) {
            int xIndex = highlightArr[i].getXIndex();
            CandleDataSet candleDataSet = (CandleDataSet) this.mChart.getCandleData().getDataSetByIndex(highlightArr[i].getDataSetIndex());
            if (candleDataSet != null && candleDataSet.isHighlightEnabled() && (candleEntry = (CandleEntry) candleDataSet.getEntryForXIndex(xIndex)) != null && candleEntry.getXIndex() == xIndex) {
                float low = ((candleEntry.getLow() * this.mAnimator.getPhaseY()) + (candleEntry.getHigh() * this.mAnimator.getPhaseY())) / 2.0f;
                this.mChart.getYChartMin();
                this.mChart.getYChartMax();
                float[] fArr = {xIndex, low};
                this.mChart.getTransformer(candleDataSet.getAxisDependency()).pointValuesToPixel(fArr);
                drawHighlightLines(canvas, fArr, candleDataSet);
            }
        }
    }
}
