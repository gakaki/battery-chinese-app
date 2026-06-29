package com.mtxny.ibms.zxingnew.qrcode.zxing;

import android.content.Context;
import android.graphics.Rect;
import android.util.AttributeSet;
import com.google.zxing.BinaryBitmap;
import com.google.zxing.MultiFormatReader;
import com.google.zxing.PlanarYUVLuminanceSource;
import com.google.zxing.Result;
import com.google.zxing.common.HybridBinarizer;
import com.mtxny.ibms.zxingnew.qrcode.core.QRCodeView;

/* JADX INFO: loaded from: classes2.dex */
public class ZXingView extends QRCodeView {
    private MultiFormatReader mMultiFormatReader;

    public ZXingView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public ZXingView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        initMultiFormatReader();
    }

    private void initMultiFormatReader() {
        MultiFormatReader multiFormatReader = new MultiFormatReader();
        this.mMultiFormatReader = multiFormatReader;
        multiFormatReader.setHints(QRCodeDecoder.HINTS);
    }

    @Override // com.mtxny.ibms.zxingnew.qrcode.core.ProcessDataTask.Delegate
    public String processData(byte[] bArr, int i, int i2, boolean z) {
        Result resultDecodeWithState;
        PlanarYUVLuminanceSource planarYUVLuminanceSource;
        try {
            Rect scanBoxAreaRect = this.mScanBoxView.getScanBoxAreaRect(i2);
            if (scanBoxAreaRect != null && !z && scanBoxAreaRect.left + scanBoxAreaRect.width() <= i && scanBoxAreaRect.top + scanBoxAreaRect.height() <= i2) {
                planarYUVLuminanceSource = new PlanarYUVLuminanceSource(bArr, i, i2, scanBoxAreaRect.left, scanBoxAreaRect.top, scanBoxAreaRect.width(), scanBoxAreaRect.height(), false);
            } else {
                planarYUVLuminanceSource = new PlanarYUVLuminanceSource(bArr, i, i2, 0, 0, i, i2, false);
            }
            resultDecodeWithState = this.mMultiFormatReader.decodeWithState(new BinaryBitmap(new HybridBinarizer(planarYUVLuminanceSource)));
            this.mMultiFormatReader.reset();
        } catch (Exception unused) {
            this.mMultiFormatReader.reset();
            resultDecodeWithState = null;
        } catch (Throwable th) {
            this.mMultiFormatReader.reset();
            throw th;
        }
        if (resultDecodeWithState != null) {
            return resultDecodeWithState.getText();
        }
        return null;
    }
}
