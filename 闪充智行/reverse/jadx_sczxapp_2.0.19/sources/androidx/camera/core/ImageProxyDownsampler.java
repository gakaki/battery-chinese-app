package androidx.camera.core;

import android.util.Size;
import androidx.camera.core.ImageProxy;
import com.taobao.weex.el.parse.Operators;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
final class ImageProxyDownsampler {

    enum DownsamplingMethod {
        NEAREST_NEIGHBOR,
        AVERAGING
    }

    private ImageProxyDownsampler() {
    }

    static ForwardingImageProxy downsample(ImageProxy image, int downsampledWidth, int downsampledHeight, DownsamplingMethod downsamplingMethod) {
        byte[] bArr;
        int i;
        byte[] bArr2;
        if (image.getFormat() != 35) {
            throw new UnsupportedOperationException("Only YUV_420_888 format is currently supported.");
        }
        if (image.getWidth() < downsampledWidth || image.getHeight() < downsampledHeight) {
            throw new IllegalArgumentException("Downsampled dimension " + new Size(downsampledWidth, downsampledHeight) + " is not <= original dimension " + new Size(image.getWidth(), image.getHeight()) + Operators.DOT_STR);
        }
        if (image.getWidth() == downsampledWidth && image.getHeight() == downsampledHeight) {
            return new ForwardingImageProxyImpl(image, image.getPlanes(), downsampledWidth, downsampledHeight);
        }
        int[] iArr = {image.getWidth(), image.getWidth() / 2, image.getWidth() / 2};
        int[] iArr2 = {image.getHeight(), image.getHeight() / 2, image.getHeight() / 2};
        int i2 = downsampledWidth / 2;
        int[] iArr3 = {downsampledWidth, i2, i2};
        int i3 = downsampledHeight / 2;
        int[] iArr4 = {downsampledHeight, i3, i3};
        ImageProxy.PlaneProxy[] planeProxyArr = new ImageProxy.PlaneProxy[3];
        for (int i4 = 0; i4 < 3; i4++) {
            ImageProxy.PlaneProxy planeProxy = image.getPlanes()[i4];
            ByteBuffer buffer = planeProxy.getBuffer();
            byte[] bArr3 = new byte[iArr3[i4] * iArr4[i4]];
            int i5 = AnonymousClass2.$SwitchMap$androidx$camera$core$ImageProxyDownsampler$DownsamplingMethod[downsamplingMethod.ordinal()];
            if (i5 == 1) {
                bArr = bArr3;
                int i6 = iArr[i4];
                int pixelStride = planeProxy.getPixelStride();
                int rowStride = planeProxy.getRowStride();
                i = 1;
                resizeNearestNeighbor(buffer, i6, pixelStride, rowStride, iArr2[i4], bArr, iArr3[i4], iArr4[i4]);
            } else if (i5 == 2) {
                bArr = bArr3;
                int i7 = iArr[i4];
                int pixelStride2 = planeProxy.getPixelStride();
                int rowStride2 = planeProxy.getRowStride();
                i = 1;
                resizeAveraging(buffer, i7, pixelStride2, rowStride2, iArr2[i4], bArr, iArr3[i4], iArr4[i4]);
            } else {
                bArr2 = bArr3;
                i = 1;
                planeProxyArr[i4] = createPlaneProxy(iArr3[i4], i, bArr2);
            }
            bArr2 = bArr;
            planeProxyArr[i4] = createPlaneProxy(iArr3[i4], i, bArr2);
        }
        return new ForwardingImageProxyImpl(image, planeProxyArr, downsampledWidth, downsampledHeight);
    }

    /* JADX INFO: renamed from: androidx.camera.core.ImageProxyDownsampler$2, reason: invalid class name */
    static /* synthetic */ class AnonymousClass2 {
        static final /* synthetic */ int[] $SwitchMap$androidx$camera$core$ImageProxyDownsampler$DownsamplingMethod;

        static {
            int[] iArr = new int[DownsamplingMethod.values().length];
            $SwitchMap$androidx$camera$core$ImageProxyDownsampler$DownsamplingMethod = iArr;
            try {
                iArr[DownsamplingMethod.NEAREST_NEIGHBOR.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$androidx$camera$core$ImageProxyDownsampler$DownsamplingMethod[DownsamplingMethod.AVERAGING.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    private static void resizeNearestNeighbor(ByteBuffer input, int inputWidth, int inputPixelStride, int inputRowStride, int inputHeight, byte[] output, int outputWidth, int outputHeight) {
        float f = inputWidth / outputWidth;
        float f2 = inputHeight / outputHeight;
        byte[] bArr = new byte[inputRowStride];
        int[] iArr = new int[outputWidth];
        for (int i = 0; i < outputWidth; i++) {
            iArr[i] = ((int) (i * f)) * inputPixelStride;
        }
        synchronized (input) {
            input.rewind();
            for (int i2 = 0; i2 < outputHeight; i2++) {
                int i3 = i2 * outputWidth;
                input.position(Math.min((int) (i2 * f2), inputHeight - 1) * inputRowStride);
                input.get(bArr, 0, Math.min(inputRowStride, input.remaining()));
                for (int i4 = 0; i4 < outputWidth; i4++) {
                    output[i3 + i4] = bArr[iArr[i4]];
                }
            }
        }
    }

    private static void resizeAveraging(ByteBuffer input, int inputWidth, int inputPixelStride, int inputRowStride, int inputHeight, byte[] output, int outputWidth, int outputHeight) {
        float f = inputWidth / outputWidth;
        float f2 = inputHeight / outputHeight;
        byte[] bArr = new byte[inputRowStride];
        byte[] bArr2 = new byte[inputRowStride];
        int[] iArr = new int[outputWidth];
        int i = 0;
        for (int i2 = 0; i2 < outputWidth; i2++) {
            iArr[i2] = ((int) (i2 * f)) * inputPixelStride;
        }
        synchronized (input) {
            input.rewind();
            int i3 = 0;
            while (i3 < outputHeight) {
                int i4 = (int) (i3 * f2);
                int i5 = inputHeight - 1;
                int iMin = Math.min(i4, i5) * inputRowStride;
                int iMin2 = Math.min(i4 + 1, i5) * inputRowStride;
                int i6 = i3 * outputWidth;
                input.position(iMin);
                input.get(bArr, i, Math.min(inputRowStride, input.remaining()));
                input.position(iMin2);
                input.get(bArr2, i, Math.min(inputRowStride, input.remaining()));
                for (int i7 = 0; i7 < outputWidth; i7++) {
                    int i8 = iArr[i7];
                    output[i6 + i7] = (byte) ((((((bArr[i8] & 255) + (bArr[i8 + inputPixelStride] & 255)) + (bArr2[i8] & 255)) + (bArr2[i8 + inputPixelStride] & 255)) / 4) & 255);
                }
                i3++;
                i = 0;
            }
        }
    }

    private static ImageProxy.PlaneProxy createPlaneProxy(final int rowStride, final int pixelStride, final byte[] data) {
        return new ImageProxy.PlaneProxy(data, rowStride, pixelStride) { // from class: androidx.camera.core.ImageProxyDownsampler.1
            final ByteBuffer mBuffer;
            final /* synthetic */ byte[] val$data;
            final /* synthetic */ int val$pixelStride;
            final /* synthetic */ int val$rowStride;

            {
                this.val$data = data;
                this.val$rowStride = rowStride;
                this.val$pixelStride = pixelStride;
                this.mBuffer = ByteBuffer.wrap(data);
            }

            @Override // androidx.camera.core.ImageProxy.PlaneProxy
            public int getRowStride() {
                return this.val$rowStride;
            }

            @Override // androidx.camera.core.ImageProxy.PlaneProxy
            public int getPixelStride() {
                return this.val$pixelStride;
            }

            @Override // androidx.camera.core.ImageProxy.PlaneProxy
            public ByteBuffer getBuffer() {
                return this.mBuffer;
            }
        };
    }

    private static final class ForwardingImageProxyImpl extends ForwardingImageProxy {
        private final int mDownsampledHeight;
        private final ImageProxy.PlaneProxy[] mDownsampledPlanes;
        private final int mDownsampledWidth;

        ForwardingImageProxyImpl(ImageProxy originalImage, ImageProxy.PlaneProxy[] downsampledPlanes, int downsampledWidth, int downsampledHeight) {
            super(originalImage);
            this.mDownsampledPlanes = downsampledPlanes;
            this.mDownsampledWidth = downsampledWidth;
            this.mDownsampledHeight = downsampledHeight;
        }

        @Override // androidx.camera.core.ForwardingImageProxy, androidx.camera.core.ImageProxy
        public synchronized int getWidth() {
            return this.mDownsampledWidth;
        }

        @Override // androidx.camera.core.ForwardingImageProxy, androidx.camera.core.ImageProxy
        public synchronized int getHeight() {
            return this.mDownsampledHeight;
        }

        @Override // androidx.camera.core.ForwardingImageProxy, androidx.camera.core.ImageProxy
        public synchronized ImageProxy.PlaneProxy[] getPlanes() {
            return this.mDownsampledPlanes;
        }
    }
}
