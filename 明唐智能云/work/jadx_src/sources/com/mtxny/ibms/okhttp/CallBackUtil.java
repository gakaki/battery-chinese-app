package com.mtxny.ibms.okhttp;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.widget.ImageView;
import com.mtxny.ibms.bean.BaseResponse;
import com.mtxny.ibms.util.GsonUtil;
import com.mtxny.ibms.util.LogUtil;
import java.io.File;
import java.io.IOException;
import okhttp3.Call;
import okhttp3.Response;
import org.greenrobot.eventbus.EventBus;

/* JADX INFO: loaded from: classes2.dex */
public abstract class CallBackUtil<T> {
    public static Handler mMainHandler = new Handler(Looper.getMainLooper());

    public static abstract class CallBackDefault extends CallBackUtil<Response> {
        @Override // com.mtxny.ibms.okhttp.CallBackUtil
        public Response onParseResponse(Call call, Response response) {
            return response;
        }
    }

    public abstract void onFailure(Call call, Exception exc);

    public abstract T onParseResponse(Call call, Response response);

    public void onProgress(float f, long j) {
    }

    public abstract void onResponse(T t);

    public void onError(final Call call, final Exception exc) {
        mMainHandler.post(new Runnable() { // from class: com.mtxny.ibms.okhttp.CallBackUtil.1
            @Override // java.lang.Runnable
            public void run() {
                CallBackUtil.this.onFailure(call, exc);
            }
        });
    }

    public void onSuccess(Call call, Response response) {
        final T tOnParseResponse = onParseResponse(call, response);
        if (tOnParseResponse == null) {
            return;
        }
        mMainHandler.post(new Runnable() { // from class: com.mtxny.ibms.okhttp.CallBackUtil.2
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.lang.Runnable
            public void run() {
                try {
                    CallBackUtil.this.onResponse(tOnParseResponse);
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        });
    }

    public static abstract class CallBackString extends CallBackUtil<String> {
        @Override // com.mtxny.ibms.okhttp.CallBackUtil
        public String onParseResponse(Call call, Response response) {
            try {
                String strString = response.body().string();
                LogUtil.i("接口数据返回: ", call.request().url().toString() + "   " + strString);
                String unExceptionStr = StringCallbackHelper.getUnExceptionStr(strString);
                BaseResponse baseResponse = (BaseResponse) GsonUtil.GsonToBean(unExceptionStr, BaseResponse.class);
                if (!TextUtils.equals(baseResponse.getCode(), "-200")) {
                    return unExceptionStr;
                }
                EventBus.getDefault().post(baseResponse);
                return null;
            } catch (IOException unused) {
                new RuntimeException("failure");
                return "";
            } catch (Exception e) {
                e.printStackTrace();
                return "";
            }
        }
    }

    public static abstract class CallBackBitmap extends CallBackUtil<Bitmap> {
        private int mTargetHeight;
        private int mTargetWidth;

        public CallBackBitmap() {
        }

        public CallBackBitmap(int i, int i2) {
            this.mTargetWidth = i;
            this.mTargetHeight = i2;
        }

        public CallBackBitmap(ImageView imageView) {
            int width = imageView.getWidth();
            int height = imageView.getHeight();
            if (width <= 0 || height <= 0) {
                throw new RuntimeException("无法获取ImageView的width或height");
            }
            this.mTargetWidth = width;
            this.mTargetHeight = height;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.mtxny.ibms.okhttp.CallBackUtil
        public Bitmap onParseResponse(Call call, Response response) {
            if (this.mTargetWidth == 0 || this.mTargetHeight == 0) {
                return BitmapFactory.decodeStream(response.body().byteStream());
            }
            return getZoomBitmap(response);
        }

        private Bitmap getZoomBitmap(Response response) {
            byte[] bArrBytes;
            try {
                bArrBytes = response.body().bytes();
            } catch (IOException e) {
                e.printStackTrace();
                bArrBytes = null;
            }
            BitmapFactory.Options options = new BitmapFactory.Options();
            options.inJustDecodeBounds = true;
            BitmapFactory.decodeByteArray(bArrBytes, 0, bArrBytes.length, options);
            int i = options.outWidth;
            int i2 = options.outHeight;
            int iFloor = (int) Math.floor(i / this.mTargetWidth);
            int iFloor2 = (int) Math.floor(i2 / this.mTargetHeight);
            options.inSampleSize = (iFloor > 1 || iFloor2 > 1) ? Math.max(iFloor, iFloor2) : 1;
            options.inJustDecodeBounds = false;
            Bitmap bitmapDecodeByteArray = BitmapFactory.decodeByteArray(bArrBytes, 0, bArrBytes.length, options);
            if (bitmapDecodeByteArray != null) {
                return bitmapDecodeByteArray;
            }
            throw new RuntimeException("Failed to decode stream.");
        }
    }

    public static abstract class CallBackFile extends CallBackUtil<File> {
        private final String mDestFileDir;
        private final String mdestFileName;

        public CallBackFile(String str, String str2) {
            this.mDestFileDir = str;
            this.mdestFileName = str2;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        /* JADX WARN: Not initialized variable reg: 9, insn: 0x0093: MOVE (r8 I:??[OBJECT, ARRAY]) = (r9 I:??[OBJECT, ARRAY]), block:B:40:0x0093 */
        /* JADX WARN: Removed duplicated region for block: B:32:0x0086 A[Catch: IOException -> 0x008a, TRY_LEAVE, TryCatch #0 {IOException -> 0x008a, blocks: (B:30:0x007d, B:32:0x0086), top: B:53:0x007d }] */
        /* JADX WARN: Removed duplicated region for block: B:43:0x009d A[Catch: IOException -> 0x00a1, TRY_LEAVE, TryCatch #6 {IOException -> 0x00a1, blocks: (B:41:0x0094, B:43:0x009d), top: B:62:0x0094 }] */
        /* JADX WARN: Removed duplicated region for block: B:55:0x00a4 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Removed duplicated region for block: B:64:0x008d A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Removed duplicated region for block: B:72:? A[SYNTHETIC] */
        /* JADX WARN: Removed duplicated region for block: B:74:? A[RETURN, SYNTHETIC] */
        @Override // com.mtxny.ibms.okhttp.CallBackUtil
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public java.io.File onParseResponse(okhttp3.Call r18, okhttp3.Response r19) throws java.lang.Throwable {
            /*
                r17 = this;
                r7 = r17
                r0 = 8192(0x2000, float:1.148E-41)
                byte[] r0 = new byte[r0]
                okhttp3.ResponseBody r1 = r19.body()     // Catch: java.lang.Throwable -> L73 java.lang.Exception -> L77
                java.io.InputStream r9 = r1.byteStream()     // Catch: java.lang.Throwable -> L73 java.lang.Exception -> L77
                okhttp3.ResponseBody r1 = r19.body()     // Catch: java.lang.Throwable -> L6e java.lang.Exception -> L71
                long r10 = r1.contentLength()     // Catch: java.lang.Throwable -> L6e java.lang.Exception -> L71
                r1 = 0
                java.io.File r3 = new java.io.File     // Catch: java.lang.Throwable -> L6e java.lang.Exception -> L71
                java.lang.String r4 = r7.mDestFileDir     // Catch: java.lang.Throwable -> L6e java.lang.Exception -> L71
                r3.<init>(r4)     // Catch: java.lang.Throwable -> L6e java.lang.Exception -> L71
                boolean r4 = r3.exists()     // Catch: java.lang.Throwable -> L6e java.lang.Exception -> L71
                if (r4 != 0) goto L28
                r3.mkdirs()     // Catch: java.lang.Throwable -> L6e java.lang.Exception -> L71
            L28:
                java.io.File r12 = new java.io.File     // Catch: java.lang.Throwable -> L6e java.lang.Exception -> L71
                java.lang.String r4 = r7.mdestFileName     // Catch: java.lang.Throwable -> L6e java.lang.Exception -> L71
                r12.<init>(r3, r4)     // Catch: java.lang.Throwable -> L6e java.lang.Exception -> L71
                java.io.FileOutputStream r13 = new java.io.FileOutputStream     // Catch: java.lang.Throwable -> L6e java.lang.Exception -> L71
                r13.<init>(r12)     // Catch: java.lang.Throwable -> L6e java.lang.Exception -> L71
            L34:
                int r3 = r9.read(r0)     // Catch: java.lang.Exception -> L6c java.lang.Throwable -> L92
                r4 = -1
                if (r3 == r4) goto L59
                long r4 = (long) r3     // Catch: java.lang.Exception -> L6c java.lang.Throwable -> L92
                long r14 = r1 + r4
                r1 = 0
                r13.write(r0, r1, r3)     // Catch: java.lang.Exception -> L6c java.lang.Throwable -> L92
                android.os.Handler r5 = com.mtxny.ibms.okhttp.CallBackUtil.CallBackFile.mMainHandler     // Catch: java.lang.Exception -> L6c java.lang.Throwable -> L92
                com.mtxny.ibms.okhttp.CallBackUtil$CallBackFile$1 r6 = new com.mtxny.ibms.okhttp.CallBackUtil$CallBackFile$1     // Catch: java.lang.Exception -> L6c java.lang.Throwable -> L92
                r1 = r6
                r2 = r17
                r3 = r14
                r16 = r0
                r8 = r5
                r0 = r6
                r5 = r10
                r1.<init>()     // Catch: java.lang.Exception -> L6c java.lang.Throwable -> L92
                r8.post(r0)     // Catch: java.lang.Exception -> L6c java.lang.Throwable -> L92
                r1 = r14
                r0 = r16
                goto L34
            L59:
                r13.flush()     // Catch: java.lang.Exception -> L6c java.lang.Throwable -> L92
                okhttp3.ResponseBody r0 = r19.body()     // Catch: java.io.IOException -> L68
                r0.close()     // Catch: java.io.IOException -> L68
                if (r9 == 0) goto L68
                r9.close()     // Catch: java.io.IOException -> L68
            L68:
                r13.close()     // Catch: java.io.IOException -> L6b
            L6b:
                return r12
            L6c:
                r0 = move-exception
                goto L7a
            L6e:
                r0 = move-exception
                r8 = r9
                goto L75
            L71:
                r0 = move-exception
                goto L79
            L73:
                r0 = move-exception
                r8 = 0
            L75:
                r13 = 0
                goto L94
            L77:
                r0 = move-exception
                r9 = 0
            L79:
                r13 = 0
            L7a:
                r0.printStackTrace()     // Catch: java.lang.Throwable -> L92
                okhttp3.ResponseBody r0 = r19.body()     // Catch: java.io.IOException -> L8a
                r0.close()     // Catch: java.io.IOException -> L8a
                if (r9 == 0) goto L8b
                r9.close()     // Catch: java.io.IOException -> L8a
                goto L8b
            L8a:
            L8b:
                if (r13 == 0) goto L90
                r13.close()     // Catch: java.io.IOException -> L90
            L90:
                r1 = 0
                return r1
            L92:
                r0 = move-exception
                r8 = r9
            L94:
                okhttp3.ResponseBody r1 = r19.body()     // Catch: java.io.IOException -> La1
                r1.close()     // Catch: java.io.IOException -> La1
                if (r8 == 0) goto La2
                r8.close()     // Catch: java.io.IOException -> La1
                goto La2
            La1:
            La2:
                if (r13 == 0) goto La7
                r13.close()     // Catch: java.io.IOException -> La7
            La7:
                throw r0
            */
            throw new UnsupportedOperationException("Method not decompiled: com.mtxny.ibms.okhttp.CallBackUtil.CallBackFile.onParseResponse(okhttp3.Call, okhttp3.Response):java.io.File");
        }
    }
}
