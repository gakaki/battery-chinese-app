package com.github.mikephil.charting.buffer;

import com.github.mikephil.charting.data.BarEntry;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class BarBuffer extends AbstractBuffer<BarEntry> {
    protected float mBarSpace;
    protected boolean mContainsStacks;
    protected int mDataSetCount;
    protected int mDataSetIndex;
    protected float mGroupSpace;
    protected boolean mInverted;

    public BarBuffer(int i, float f, int i2, boolean z) {
        super(i);
        this.mBarSpace = 0.0f;
        this.mGroupSpace = 0.0f;
        this.mDataSetIndex = 0;
        this.mDataSetCount = 1;
        this.mContainsStacks = false;
        this.mInverted = false;
        this.mGroupSpace = f;
        this.mDataSetCount = i2;
        this.mContainsStacks = z;
    }

    public void setBarSpace(float f) {
        this.mBarSpace = f;
    }

    public void setDataSet(int i) {
        this.mDataSetIndex = i;
    }

    public void setInverted(boolean z) {
        this.mInverted = z;
    }

    protected void addBar(float f, float f2, float f3, float f4) {
        float[] fArr = this.buffer;
        int i = this.index;
        this.index = i + 1;
        fArr[i] = f;
        float[] fArr2 = this.buffer;
        int i2 = this.index;
        this.index = i2 + 1;
        fArr2[i2] = f2;
        float[] fArr3 = this.buffer;
        int i3 = this.index;
        this.index = i3 + 1;
        fArr3[i3] = f3;
        float[] fArr4 = this.buffer;
        int i4 = this.index;
        this.index = i4 + 1;
        fArr4[i4] = f4;
    }

    @Override // com.github.mikephil.charting.buffer.AbstractBuffer
    public void feed(List<BarEntry> list) {
        float f;
        float f2;
        float f3;
        float fAbs;
        float fAbs2;
        float f4;
        float f5;
        float size = list.size() * this.phaseX;
        int i = this.mDataSetCount - 1;
        float f6 = this.mBarSpace / 2.0f;
        float f7 = this.mGroupSpace / 2.0f;
        int i2 = 0;
        while (i2 < size) {
            BarEntry barEntry = list.get(i2);
            float xIndex = barEntry.getXIndex() + (barEntry.getXIndex() * i) + this.mDataSetIndex + (this.mGroupSpace * barEntry.getXIndex()) + f7;
            float val = barEntry.getVal();
            float[] vals = barEntry.getVals();
            float f8 = 0.0f;
            float f9 = 0.5f;
            if (!this.mContainsStacks || vals == null) {
                f = size;
                float f10 = (xIndex - 0.5f) + f6;
                float f11 = (xIndex + 0.5f) - f6;
                if (this.mInverted) {
                    f2 = 0.0f;
                    f3 = val >= 0.0f ? val : 0.0f;
                    if (val > 0.0f) {
                        val = 0.0f;
                    }
                } else {
                    f2 = 0.0f;
                    float f12 = val >= 0.0f ? val : 0.0f;
                    if (val > 0.0f) {
                        val = 0.0f;
                    }
                    float f13 = val;
                    val = f12;
                    f3 = f13;
                }
                if (val > f2) {
                    val *= this.phaseY;
                } else {
                    f3 *= this.phaseY;
                }
                addBar(f10, val, f11, f3);
            } else {
                float f14 = -barEntry.getNegativeSum();
                int i3 = 0;
                float f15 = 0.0f;
                while (i3 < vals.length) {
                    float f16 = vals[i3];
                    if (f16 >= f8) {
                        fAbs = f16 + f15;
                        fAbs2 = f14;
                        f14 = f15;
                        f15 = fAbs;
                    } else {
                        fAbs = f14 + Math.abs(f16);
                        fAbs2 = Math.abs(f16) + f14;
                    }
                    float f17 = (xIndex - f9) + f6;
                    float f18 = (xIndex + f9) - f6;
                    if (this.mInverted) {
                        f5 = f14 >= fAbs ? f14 : fAbs;
                        if (f14 > fAbs) {
                            f14 = fAbs;
                        }
                        f4 = size;
                    } else {
                        float f19 = f14 >= fAbs ? f14 : fAbs;
                        if (f14 > fAbs) {
                            f14 = fAbs;
                        }
                        f4 = size;
                        float f20 = f19;
                        f5 = f14;
                        f14 = f20;
                    }
                    addBar(f17, f14 * this.phaseY, f18, f5 * this.phaseY);
                    i3++;
                    f14 = fAbs2;
                    size = f4;
                    f8 = 0.0f;
                    f9 = 0.5f;
                }
                f = size;
            }
            i2++;
            size = f;
        }
        reset();
    }
}
