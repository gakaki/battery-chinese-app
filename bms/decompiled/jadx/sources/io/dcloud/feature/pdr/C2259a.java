package io.dcloud.feature.pdr;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Matrix;
import android.media.ExifInterface;
import android.text.TextUtils;
import com.taobao.weex.common.Constants;
import io.dcloud.base.C1853R;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.FileUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.ThreadPool;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.lang.reflect.Field;
import java.util.Locale;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.feature.pdr.a */
/* JADX INFO: loaded from: classes2.dex */
public class C2259a {

    /* JADX INFO: renamed from: io.dcloud.feature.pdr.a$a */
    class a implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IWebview f5892a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String[] f5893b;

        a(IWebview iWebview, String[] strArr) {
            this.f5892a = iWebview;
            this.f5893b = strArr;
        }

        @Override // java.lang.Runnable
        public void run() {
            C2259a.m6161a(this.f5892a, this.f5893b);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.pdr.a$b */
    static class b {

        /* JADX INFO: renamed from: a */
        float f5894a;

        /* JADX INFO: renamed from: b */
        float f5895b;

        /* JADX INFO: renamed from: c */
        float f5896c;

        /* JADX INFO: renamed from: d */
        float f5897d;

        /* JADX INFO: renamed from: e */
        float f5898e;

        /* JADX INFO: renamed from: f */
        float f5899f;

        public b(String str, String str2, String str3, String str4, float f, float f2) {
            this.f5898e = f;
            this.f5899f = f2;
            this.f5894a = C2259a.m6156a(str, f2, 0.0f);
            float fM6156a = C2259a.m6156a(str2, this.f5898e, 0.0f);
            this.f5895b = fM6156a;
            float f3 = this.f5898e;
            this.f5896c = C2259a.m6156a(str3, f3, f3 - fM6156a);
            float f4 = this.f5899f;
            float fM6156a2 = C2259a.m6156a(str4, f4, f4 - this.f5894a);
            this.f5897d = fM6156a2;
            float f5 = this.f5896c;
            float f6 = this.f5895b;
            float f7 = f5 + f6;
            float f8 = this.f5898e;
            if (f7 > f8) {
                this.f5896c = f8 - f6;
            }
            float f9 = this.f5894a;
            float f10 = fM6156a2 + f9;
            float f11 = this.f5899f;
            if (f10 > f11) {
                this.f5897d = f11 - f9;
            }
        }

        /* JADX INFO: renamed from: a */
        public boolean m6167a() {
            return this.f5894a <= this.f5899f && this.f5895b <= this.f5898e;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:31:0x00b5 A[Catch: all -> 0x0221, TRY_ENTER, TRY_LEAVE, TryCatch #0 {, blocks: (B:5:0x001b, B:6:0x0020, B:7:0x0025, B:11:0x0032, B:13:0x003d, B:14:0x0041, B:16:0x004d, B:18:0x0053, B:19:0x0068, B:21:0x0070, B:31:0x00b5, B:35:0x00c1, B:37:0x00c5, B:39:0x00cc, B:41:0x00d2, B:43:0x0102, B:45:0x0119, B:47:0x0129, B:49:0x0140, B:51:0x0165, B:57:0x0185, B:59:0x01b0, B:64:0x0209, B:66:0x020f, B:60:0x01f2, B:62:0x01f8, B:63:0x01fb, B:53:0x016b, B:55:0x0181, B:26:0x007b, B:27:0x00a7, B:17:0x0050, B:71:0x0216), top: B:79:0x001b, inners: #2 }] */
    /* JADX WARN: Removed duplicated region for block: B:34:0x00bf  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x01b0 A[Catch: all -> 0x0221, TryCatch #0 {, blocks: (B:5:0x001b, B:6:0x0020, B:7:0x0025, B:11:0x0032, B:13:0x003d, B:14:0x0041, B:16:0x004d, B:18:0x0053, B:19:0x0068, B:21:0x0070, B:31:0x00b5, B:35:0x00c1, B:37:0x00c5, B:39:0x00cc, B:41:0x00d2, B:43:0x0102, B:45:0x0119, B:47:0x0129, B:49:0x0140, B:51:0x0165, B:57:0x0185, B:59:0x01b0, B:64:0x0209, B:66:0x020f, B:60:0x01f2, B:62:0x01f8, B:63:0x01fb, B:53:0x016b, B:55:0x0181, B:26:0x007b, B:27:0x00a7, B:17:0x0050, B:71:0x0216), top: B:79:0x001b, inners: #2 }] */
    /* JADX WARN: Removed duplicated region for block: B:60:0x01f2 A[Catch: all -> 0x0221, TryCatch #0 {, blocks: (B:5:0x001b, B:6:0x0020, B:7:0x0025, B:11:0x0032, B:13:0x003d, B:14:0x0041, B:16:0x004d, B:18:0x0053, B:19:0x0068, B:21:0x0070, B:31:0x00b5, B:35:0x00c1, B:37:0x00c5, B:39:0x00cc, B:41:0x00d2, B:43:0x0102, B:45:0x0119, B:47:0x0129, B:49:0x0140, B:51:0x0165, B:57:0x0185, B:59:0x01b0, B:64:0x0209, B:66:0x020f, B:60:0x01f2, B:62:0x01f8, B:63:0x01fb, B:53:0x016b, B:55:0x0181, B:26:0x007b, B:27:0x00a7, B:17:0x0050, B:71:0x0216), top: B:79:0x001b, inners: #2 }] */
    /* JADX WARN: Removed duplicated region for block: B:66:0x020f A[Catch: all -> 0x0221, TRY_LEAVE, TryCatch #0 {, blocks: (B:5:0x001b, B:6:0x0020, B:7:0x0025, B:11:0x0032, B:13:0x003d, B:14:0x0041, B:16:0x004d, B:18:0x0053, B:19:0x0068, B:21:0x0070, B:31:0x00b5, B:35:0x00c1, B:37:0x00c5, B:39:0x00cc, B:41:0x00d2, B:43:0x0102, B:45:0x0119, B:47:0x0129, B:49:0x0140, B:51:0x0165, B:57:0x0185, B:59:0x01b0, B:64:0x0209, B:66:0x020f, B:60:0x01f2, B:62:0x01f8, B:63:0x01fb, B:53:0x016b, B:55:0x0181, B:26:0x007b, B:27:0x00a7, B:17:0x0050, B:71:0x0216), top: B:79:0x001b, inners: #2 }] */
    /* JADX WARN: Type inference failed for: r7v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r7v1 */
    /* JADX WARN: Type inference failed for: r7v11 */
    /* JADX WARN: Type inference failed for: r7v13 */
    /* JADX WARN: Type inference failed for: r7v15 */
    /* JADX WARN: Type inference failed for: r7v16 */
    /* JADX WARN: Type inference failed for: r7v2 */
    /* JADX WARN: Type inference failed for: r7v3, types: [android.graphics.BitmapFactory$Options] */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static synchronized void m6161a(IWebview iWebview, String[] strArr) {
        Bitmap bitmapM6158a;
        Bitmap bitmapCreateBitmap;
        Matrix matrix;
        Bitmap bitmapCreateBitmap2;
        long jM6157a;
        BitmapFactory.Options options;
        ?? r7 = "文件获取完毕 初始化bitmap 获取文件大小";
        synchronized (C2259a.class) {
            String str = strArr[0];
            String str2 = strArr[1];
            try {
                JSONObject jSONObject = new JSONObject(str);
                c cVar = new c();
                if (cVar.m6170a(jSONObject, iWebview, str2)) {
                    BitmapFactory.Options options2 = new BitmapFactory.Options();
                    options2.inJustDecodeBounds = false;
                    if (cVar.f5904e < 0) {
                        cVar.f5904e = 50;
                    }
                    if (cVar.f5912m > 1500000) {
                        options2.inSampleSize = 2;
                    } else {
                        options2.inSampleSize = 1;
                    }
                    try {
                        Logger.m5244d("CompressImage", "文件获取完毕 初始化bitmap 获取文件大小" + cVar.f5912m);
                    } catch (IOException unused) {
                    }
                    try {
                        options = options2;
                        try {
                            bitmapM6158a = m6158a(iWebview.getContext(), cVar.f5900a, options);
                            r7 = options;
                        } catch (OutOfMemoryError unused2) {
                            Logger.m5244d("CompressImage", "获取bitmap 内存溢出第一次  bitmap路径" + cVar.f5900a);
                            options.inSampleSize = options.inSampleSize * 2;
                            Logger.m5244d("CompressImage", "获取bitmap 内存溢出第一次 第二次获取bitmmap  bitmap路径" + cVar.f5900a);
                            bitmapM6158a = m6158a(iWebview.getContext(), cVar.f5900a, options);
                            r7 = options;
                        }
                    } catch (IOException unused3) {
                        r7 = options2;
                        bitmapM6158a = null;
                        if (bitmapM6158a != null) {
                        }
                    } catch (OutOfMemoryError unused4) {
                        options = options2;
                    }
                    if (bitmapM6158a != null) {
                        m6160a(iWebview, str2, DOMException.MSG_PARAMETER_ERROR, -1);
                        return;
                    }
                    if (!cVar.f5911l || cVar.f5905f <= 0.0f || cVar.f5906g <= 0.0f) {
                        bitmapCreateBitmap = bitmapM6158a;
                    } else {
                        Matrix matrix2 = new Matrix();
                        matrix2.setScale(cVar.f5905f / bitmapM6158a.getWidth(), cVar.f5906g / bitmapM6158a.getHeight());
                        bitmapCreateBitmap = Bitmap.createBitmap(bitmapM6158a, 0, 0, bitmapM6158a.getWidth(), bitmapM6158a.getHeight(), matrix2, false);
                    }
                    Logger.m5244d("CompressImage", "缩放完毕" + cVar.f5900a);
                    if (cVar.f5907h > 0) {
                        Matrix matrix3 = new Matrix();
                        matrix3.postRotate(cVar.f5907h);
                        matrix = matrix3;
                    } else {
                        matrix = null;
                    }
                    Logger.m5244d("CompressImage", "旋转完毕" + cVar.f5900a);
                    b bVar = cVar.f5910k;
                    if (bVar == null) {
                        if (matrix != null) {
                            bitmapCreateBitmap2 = Bitmap.createBitmap(bitmapCreateBitmap, 0, 0, bitmapCreateBitmap.getWidth(), bitmapCreateBitmap.getHeight(), matrix, false);
                            if (bitmapCreateBitmap2 != bitmapCreateBitmap) {
                                bitmapCreateBitmap.recycle();
                            }
                        }
                        Logger.m5244d("CompressImage", "裁剪完毕" + cVar.f5900a);
                        int width = bitmapCreateBitmap.getWidth();
                        int height = bitmapCreateBitmap.getHeight();
                        jM6157a = m6157a(cVar.f5901b, bitmapCreateBitmap, cVar.f5903d, cVar.f5904e);
                        if (jM6157a <= 0) {
                            m6162a(cVar.f5900a, cVar.f5901b);
                            Logger.m5244d("CompressImage", "开始保存图片" + cVar.f5900a);
                            m6159a(iWebview, str2, String.format(Locale.ENGLISH, "{path:'file://%s', w:%d, h:%d, size:%d}", cVar.f5901b, Integer.valueOf(width), Integer.valueOf(height), Long.valueOf(jM6157a)));
                        } else {
                            if (!bitmapCreateBitmap.isRecycled()) {
                                bitmapCreateBitmap.recycle();
                            }
                            m6160a(iWebview, str2, iWebview.getContext().getString(C1853R.string.dcloud_common_zip_image_output_failed), -5);
                        }
                        if (!bitmapM6158a.isRecycled()) {
                            bitmapM6158a.recycle();
                        }
                    }
                    float f = bVar.f5894a;
                    float f2 = ((BitmapFactory.Options) r7).inSampleSize;
                    bitmapCreateBitmap2 = Bitmap.createBitmap(bitmapCreateBitmap, (int) (bVar.f5895b / f2), (int) (f / f2), (int) (bVar.f5896c / f2), (int) (bVar.f5897d / f2), matrix, false);
                    if (bitmapCreateBitmap2 != bitmapCreateBitmap) {
                        bitmapCreateBitmap.recycle();
                    }
                    bitmapCreateBitmap = bitmapCreateBitmap2;
                    Logger.m5244d("CompressImage", "裁剪完毕" + cVar.f5900a);
                    int width2 = bitmapCreateBitmap.getWidth();
                    int height2 = bitmapCreateBitmap.getHeight();
                    jM6157a = m6157a(cVar.f5901b, bitmapCreateBitmap, cVar.f5903d, cVar.f5904e);
                    if (jM6157a <= 0) {
                    }
                    if (!bitmapM6158a.isRecycled()) {
                    }
                }
            } catch (JSONException e) {
                e.printStackTrace();
                m6160a(iWebview, str2, DOMException.MSG_PARAMETER_ERROR, -1);
            }
        }
    }

    /* JADX INFO: renamed from: b */
    public static void m6164b(IWebview iWebview, String[] strArr) {
        ThreadPool.self().addThreadTask(new a(iWebview, strArr));
    }

    /* JADX INFO: renamed from: c */
    public static Bitmap.CompressFormat m6166c(String str) {
        return (str.contains(".jpg") || str.contains(".jpeg")) ? Bitmap.CompressFormat.JPEG : Bitmap.CompressFormat.PNG;
    }

    /* JADX INFO: renamed from: b */
    public static boolean m6165b(String str) {
        try {
            File file = new File(str);
            if (file.exists()) {
                if (file.length() >= 5) {
                    return true;
                }
            }
        } catch (Exception unused) {
        }
        return false;
    }

    /* JADX INFO: renamed from: io.dcloud.feature.pdr.a$c */
    static class c {

        /* JADX INFO: renamed from: a */
        String f5900a;

        /* JADX INFO: renamed from: b */
        String f5901b;

        /* JADX INFO: renamed from: c */
        String f5902c;

        /* JADX INFO: renamed from: d */
        boolean f5903d;

        /* JADX INFO: renamed from: e */
        int f5904e;

        /* JADX INFO: renamed from: f */
        float f5905f;

        /* JADX INFO: renamed from: g */
        float f5906g;

        /* JADX INFO: renamed from: h */
        int f5907h;

        /* JADX INFO: renamed from: i */
        int f5908i;

        /* JADX INFO: renamed from: j */
        int f5909j;

        /* JADX INFO: renamed from: k */
        b f5910k;

        /* JADX INFO: renamed from: l */
        boolean f5911l = false;

        /* JADX INFO: renamed from: m */
        long f5912m;

        c() {
        }

        /* JADX INFO: renamed from: a */
        public boolean m6170a(JSONObject jSONObject, IWebview iWebview, String str) {
            this.f5900a = jSONObject.optString("src");
            this.f5901b = jSONObject.optString("dst");
            if (!m6169a(iWebview, str)) {
                return false;
            }
            this.f5903d = jSONObject.optBoolean("overwrite", false);
            this.f5902c = jSONObject.optString(AbsoluteConst.JSON_KEY_FORMAT);
            this.f5904e = jSONObject.optInt(Constants.Name.QUALITY, -1);
            m6168a(iWebview.getContext(), jSONObject.optString("width", "auto"), jSONObject.optString("height", "auto"));
            this.f5907h = jSONObject.optInt("rotate", -1);
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("clip");
            if (jSONObjectOptJSONObject == null) {
                return true;
            }
            b bVar = new b(jSONObjectOptJSONObject.optString("top"), jSONObjectOptJSONObject.optString("left"), jSONObjectOptJSONObject.optString("width"), jSONObjectOptJSONObject.optString("height"), this.f5905f, this.f5906g);
            this.f5910k = bVar;
            if (bVar.m6167a()) {
                return true;
            }
            C2259a.m6160a(iWebview, str, DOMException.MSG_PARAMETER_ERROR, -1);
            return false;
        }

        /* JADX INFO: renamed from: a */
        public boolean m6169a(IWebview iWebview, String str) {
            if (!TextUtils.isEmpty(this.f5900a) && !TextUtils.isEmpty(this.f5901b)) {
                String strConvert2AbsFullPath = iWebview.obtainFrameView().obtainApp().convert2AbsFullPath(iWebview.obtainFullUrl(), this.f5900a);
                this.f5900a = strConvert2AbsFullPath;
                if (!C2259a.m6165b(strConvert2AbsFullPath)) {
                    C2259a.m6160a(iWebview, str, DOMException.MSG_FILE_NOT_EXIST, -4);
                    return false;
                }
                this.f5901b = iWebview.obtainFrameView().obtainApp().convert2AbsFullPath(iWebview.obtainFullUrl(), this.f5901b);
                return true;
            }
            C2259a.m6160a(iWebview, str, DOMException.MSG_PARAMETER_ERROR, -1);
            return false;
        }

        /* JADX INFO: renamed from: a */
        public void m6168a(Context context, String str, String str2) {
            BitmapFactory.Options options = new BitmapFactory.Options();
            options.inJustDecodeBounds = true;
            try {
                C2259a.m6158a(context, this.f5900a, options);
            } catch (IOException e) {
                e.printStackTrace();
            }
            int i = options.outWidth;
            this.f5908i = i;
            int i2 = options.outHeight;
            this.f5909j = i2;
            if (i2 <= 0 || i <= 0) {
                return;
            }
            this.f5912m = new File(this.f5900a).length();
            if (str.equals("auto") && str2.endsWith("auto")) {
                this.f5911l = false;
                this.f5905f = this.f5908i;
                this.f5906g = this.f5909j;
                return;
            }
            if (str.equals("auto")) {
                this.f5911l = true;
                float f = this.f5909j;
                float f2 = PdrUtil.parseFloat(str2, f, f);
                this.f5906g = f2;
                this.f5905f = (this.f5908i * f2) / this.f5909j;
                return;
            }
            if (str2.equals("auto")) {
                this.f5911l = true;
                float f3 = this.f5908i;
                float f4 = PdrUtil.parseFloat(str, f3, f3);
                this.f5905f = f4;
                this.f5906g = (this.f5909j * f4) / this.f5908i;
                return;
            }
            this.f5911l = true;
            float f5 = this.f5908i;
            this.f5905f = PdrUtil.parseFloat(str, f5, f5);
            float f6 = this.f5909j;
            this.f5906g = PdrUtil.parseFloat(str2, f6, f6);
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m6162a(String str, String str2) {
        Object obj;
        String string;
        String attribute;
        try {
            ExifInterface exifInterface = new ExifInterface(str);
            ExifInterface exifInterface2 = new ExifInterface(str2);
            for (Field field : ExifInterface.class.getFields()) {
                String name = field.getName();
                if (!TextUtils.isEmpty(name) && name.startsWith("TAG") && (obj = field.get(ExifInterface.class)) != null && (attribute = exifInterface.getAttribute((string = obj.toString()))) != null) {
                    exifInterface2.setAttribute(string, attribute);
                }
            }
            exifInterface2.saveAttributes();
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public static Bitmap m6158a(Context context, String str, BitmapFactory.Options options) throws IOException {
        if (!FileUtil.checkPrivatePath(context, str)) {
            InputStream fileInputStream = FileUtil.getFileInputStream(context, str);
            if (fileInputStream == null) {
                return null;
            }
            Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(fileInputStream, null, options);
            fileInputStream.close();
            return bitmapDecodeStream;
        }
        return BitmapFactory.decodeFile(str, options);
    }

    /* JADX INFO: renamed from: a */
    public static void m6160a(IWebview iWebview, String str, String str2, int i) {
        Deprecated_JSUtil.execCallback(iWebview, str, DOMException.toJSON(i, str2), JSUtil.ERROR, true, false);
    }

    /* JADX INFO: renamed from: a */
    public static void m6159a(IWebview iWebview, String str, String str2) {
        Deprecated_JSUtil.execCallback(iWebview, str, str2, JSUtil.f5263OK, true, false);
    }

    /* JADX INFO: renamed from: a */
    public static long m6157a(String str, Bitmap bitmap, boolean z, int i) {
        File file = new File(str);
        if (file.exists()) {
            if (file.length() >= 1 && !z) {
                return -1L;
            }
            file.delete();
        } else if (m6163a(str)) {
            file = new File(str);
        }
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            bitmap.compress(m6166c(str), i, fileOutputStream);
            fileOutputStream.flush();
            fileOutputStream.close();
            if (!bitmap.isRecycled()) {
                bitmap.recycle();
            }
            return file.length();
        } catch (FileNotFoundException e) {
            e.printStackTrace();
            return -1L;
        } catch (IOException e2) {
            e2.printStackTrace();
            return -1L;
        }
    }

    /* JADX INFO: renamed from: a */
    public static boolean m6163a(String str) {
        int iLastIndexOf;
        if (!TextUtils.isEmpty(str) && (iLastIndexOf = str.lastIndexOf("/")) != -1 && iLastIndexOf != 0) {
            try {
                File file = new File(str.substring(0, iLastIndexOf));
                if (file.exists()) {
                    return true;
                }
                file.mkdirs();
                return true;
            } catch (Exception unused) {
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: a */
    public static float m6156a(String str, float f, float f2) {
        return str.equals("auto") ? f2 : PdrUtil.parseFloat(str, f, f2);
    }
}
