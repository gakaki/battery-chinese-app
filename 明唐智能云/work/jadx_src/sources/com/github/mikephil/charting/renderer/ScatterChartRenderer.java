package com.github.mikephil.charting.renderer;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import com.github.mikephil.charting.animation.ChartAnimator;
import com.github.mikephil.charting.buffer.ScatterBuffer;
import com.github.mikephil.charting.charts.ScatterChart;
import com.github.mikephil.charting.data.ScatterData;
import com.github.mikephil.charting.data.ScatterDataSet;
import com.github.mikephil.charting.highlight.Highlight;
import com.github.mikephil.charting.interfaces.ScatterDataProvider;
import com.github.mikephil.charting.utils.Transformer;
import com.github.mikephil.charting.utils.Utils;
import com.github.mikephil.charting.utils.ViewPortHandler;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class ScatterChartRenderer extends LineScatterCandleRadarRenderer {
    private static /* synthetic */ int[] $SWITCH_TABLE$com$github$mikephil$charting$charts$ScatterChart$ScatterShape;
    protected ScatterDataProvider mChart;
    protected ScatterBuffer[] mScatterBuffers;

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawExtras(Canvas canvas) {
    }

    static /* synthetic */ int[] $SWITCH_TABLE$com$github$mikephil$charting$charts$ScatterChart$ScatterShape() {
        int[] iArr = $SWITCH_TABLE$com$github$mikephil$charting$charts$ScatterChart$ScatterShape;
        if (iArr != null) {
            return iArr;
        }
        int[] iArr2 = new int[ScatterChart.ScatterShape.valuesCustom().length];
        try {
            iArr2[ScatterChart.ScatterShape.CIRCLE.ordinal()] = 3;
        } catch (NoSuchFieldError unused) {
        }
        try {
            iArr2[ScatterChart.ScatterShape.CROSS.ordinal()] = 1;
        } catch (NoSuchFieldError unused2) {
        }
        try {
            iArr2[ScatterChart.ScatterShape.SQUARE.ordinal()] = 4;
        } catch (NoSuchFieldError unused3) {
        }
        try {
            iArr2[ScatterChart.ScatterShape.TRIANGLE.ordinal()] = 2;
        } catch (NoSuchFieldError unused4) {
        }
        $SWITCH_TABLE$com$github$mikephil$charting$charts$ScatterChart$ScatterShape = iArr2;
        return iArr2;
    }

    public ScatterChartRenderer(ScatterDataProvider scatterDataProvider, ChartAnimator chartAnimator, ViewPortHandler viewPortHandler) {
        super(chartAnimator, viewPortHandler);
        this.mChart = scatterDataProvider;
        this.mRenderPaint.setStrokeWidth(Utils.convertDpToPixel(1.0f));
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void initBuffers() {
        ScatterData scatterData = this.mChart.getScatterData();
        this.mScatterBuffers = new ScatterBuffer[scatterData.getDataSetCount()];
        for (int i = 0; i < this.mScatterBuffers.length; i++) {
            this.mScatterBuffers[i] = new ScatterBuffer(((ScatterDataSet) scatterData.getDataSetByIndex(i)).getEntryCount() * 2);
        }
    }

    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawData(Canvas canvas) {
        for (T t : this.mChart.getScatterData().getDataSets()) {
            if (t.isVisible()) {
                drawDataSet(canvas, t);
            }
        }
    }

    protected void drawDataSet(Canvas canvas, ScatterDataSet scatterDataSet) {
        Transformer transformer = this.mChart.getTransformer(scatterDataSet.getAxisDependency());
        float phaseX = this.mAnimator.getPhaseX();
        float phaseY = this.mAnimator.getPhaseY();
        List<T> yVals = scatterDataSet.getYVals();
        float scatterShapeSize = scatterDataSet.getScatterShapeSize() / 2.0f;
        ScatterChart.ScatterShape scatterShape = scatterDataSet.getScatterShape();
        ScatterBuffer scatterBuffer = this.mScatterBuffers[this.mChart.getScatterData().getIndexOfDataSet(scatterDataSet)];
        scatterBuffer.setPhases(phaseX, phaseY);
        scatterBuffer.feed(yVals);
        transformer.pointValuesToPixel(scatterBuffer.buffer);
        int i = $SWITCH_TABLE$com$github$mikephil$charting$charts$ScatterChart$ScatterShape()[scatterShape.ordinal()];
        int i2 = 0;
        if (i == 1) {
            this.mRenderPaint.setStyle(Paint.Style.STROKE);
            while (i2 < scatterBuffer.size() && this.mViewPortHandler.isInBoundsRight(scatterBuffer.buffer[i2])) {
                if (this.mViewPortHandler.isInBoundsLeft(scatterBuffer.buffer[i2])) {
                    int i3 = i2 + 1;
                    if (this.mViewPortHandler.isInBoundsY(scatterBuffer.buffer[i3])) {
                        this.mRenderPaint.setColor(scatterDataSet.getColor(i2 / 2));
                        canvas.drawLine(scatterBuffer.buffer[i2] - scatterShapeSize, scatterBuffer.buffer[i3], scatterBuffer.buffer[i2] + scatterShapeSize, scatterBuffer.buffer[i3], this.mRenderPaint);
                        canvas.drawLine(scatterBuffer.buffer[i2], scatterBuffer.buffer[i3] - scatterShapeSize, scatterBuffer.buffer[i2], scatterBuffer.buffer[i3] + scatterShapeSize, this.mRenderPaint);
                    }
                }
                i2 += 2;
            }
            return;
        }
        if (i == 2) {
            this.mRenderPaint.setStyle(Paint.Style.FILL);
            Path path = new Path();
            while (i2 < scatterBuffer.size() && this.mViewPortHandler.isInBoundsRight(scatterBuffer.buffer[i2])) {
                if (this.mViewPortHandler.isInBoundsLeft(scatterBuffer.buffer[i2])) {
                    int i4 = i2 + 1;
                    if (this.mViewPortHandler.isInBoundsY(scatterBuffer.buffer[i4])) {
                        this.mRenderPaint.setColor(scatterDataSet.getColor(i2 / 2));
                        path.moveTo(scatterBuffer.buffer[i2], scatterBuffer.buffer[i4] - scatterShapeSize);
                        path.lineTo(scatterBuffer.buffer[i2] + scatterShapeSize, scatterBuffer.buffer[i4] + scatterShapeSize);
                        path.lineTo(scatterBuffer.buffer[i2] - scatterShapeSize, scatterBuffer.buffer[i4] + scatterShapeSize);
                        path.close();
                        canvas.drawPath(path, this.mRenderPaint);
                        path.reset();
                    }
                }
                i2 += 2;
            }
            return;
        }
        if (i == 3) {
            this.mRenderPaint.setStyle(Paint.Style.FILL);
            while (i2 < scatterBuffer.size() && this.mViewPortHandler.isInBoundsRight(scatterBuffer.buffer[i2])) {
                if (this.mViewPortHandler.isInBoundsLeft(scatterBuffer.buffer[i2])) {
                    int i5 = i2 + 1;
                    if (this.mViewPortHandler.isInBoundsY(scatterBuffer.buffer[i5])) {
                        this.mRenderPaint.setColor(scatterDataSet.getColor(i2 / 2));
                        canvas.drawCircle(scatterBuffer.buffer[i2], scatterBuffer.buffer[i5], scatterShapeSize, this.mRenderPaint);
                    }
                }
                i2 += 2;
            }
            return;
        }
        if (i != 4) {
            return;
        }
        this.mRenderPaint.setStyle(Paint.Style.FILL);
        while (i2 < scatterBuffer.size() && this.mViewPortHandler.isInBoundsRight(scatterBuffer.buffer[i2])) {
            if (this.mViewPortHandler.isInBoundsLeft(scatterBuffer.buffer[i2])) {
                int i6 = i2 + 1;
                if (this.mViewPortHandler.isInBoundsY(scatterBuffer.buffer[i6])) {
                    this.mRenderPaint.setColor(scatterDataSet.getColor(i2 / 2));
                    canvas.drawRect(scatterBuffer.buffer[i2] - scatterShapeSize, scatterBuffer.buffer[i6] - scatterShapeSize, scatterBuffer.buffer[i2] + scatterShapeSize, scatterBuffer.buffer[i6] + scatterShapeSize, this.mRenderPaint);
                }
            }
            i2 += 2;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:26:0x00c5  */
    @Override // com.github.mikephil.charting.renderer.DataRenderer
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void drawValues(android.graphics.Canvas r19) {
        /*
            Method dump skipped, instruction units count: 207
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.github.mikephil.charting.renderer.ScatterChartRenderer.drawValues(android.graphics.Canvas):void");
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.github.mikephil.charting.renderer.DataRenderer
    public void drawHighlighted(Canvas canvas, Highlight[] highlightArr) {
        for (int i = 0; i < highlightArr.length; i++) {
            ScatterDataSet scatterDataSet = (ScatterDataSet) this.mChart.getScatterData().getDataSetByIndex(highlightArr[i].getDataSetIndex());
            if (scatterDataSet != null && scatterDataSet.isHighlightEnabled()) {
                int xIndex = highlightArr[i].getXIndex();
                float f = xIndex;
                if (f <= this.mChart.getXChartMax() * this.mAnimator.getPhaseX()) {
                    float yValForXIndex = scatterDataSet.getYValForXIndex(xIndex);
                    if (yValForXIndex != Float.NaN) {
                        float[] fArr = {f, yValForXIndex * this.mAnimator.getPhaseY()};
                        this.mChart.getTransformer(scatterDataSet.getAxisDependency()).pointValuesToPixel(fArr);
                        drawHighlightLines(canvas, fArr, scatterDataSet);
                    }
                }
            }
        }
    }
}
