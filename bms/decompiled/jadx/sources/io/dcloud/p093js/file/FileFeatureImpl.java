package io.dcloud.p093js.file;

import android.content.ClipData;
import android.content.Context;
import android.content.Intent;
import android.graphics.BitmapFactory;
import android.graphics.drawable.Drawable;
import android.media.ExifInterface;
import android.media.MediaExtractor;
import android.media.MediaFormat;
import android.media.MediaMetadataRetriever;
import android.net.Uri;
import android.os.Build;
import android.text.TextUtils;
import android.util.Base64;
import android.webkit.MimeTypeMap;
import com.bumptech.glide.Glide;
import com.bumptech.glide.request.target.CustomTarget;
import com.bumptech.glide.request.transition.Transition;
import com.taobao.weex.common.Constants;
import io.dcloud.base.C1853R;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IFeature;
import io.dcloud.common.DHInterface.ISysEventListener;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p028io.DHFile;
import io.dcloud.common.adapter.p028io.UnicodeInputStream;
import io.dcloud.common.adapter.util.AsyncTaskHandler;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.adapter.util.PermissionUtil;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.AppRuntime;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.FileUtil;
import io.dcloud.common.util.IOUtil;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.Md5Utils;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import io.dcloud.common.util.ThreadPool;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.math.BigDecimal;
import java.nio.charset.Charset;
import java.util.Locale;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class FileFeatureImpl implements IFeature {

    /* JADX INFO: renamed from: a */
    private static String f6741a;

    /* JADX INFO: renamed from: b */
    private static String f6742b;

    /* JADX INFO: renamed from: c */
    private static String f6743c;

    /* JADX INFO: renamed from: d */
    private static String f6744d;

    /* JADX INFO: renamed from: e */
    private static String f6745e;

    /* JADX INFO: renamed from: io.dcloud.js.file.FileFeatureImpl$a */
    class C2546a implements AsyncTaskHandler.IAsyncTaskListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String f6746a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ int f6747b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ int f6748c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ String f6749d;

        /* JADX INFO: renamed from: e */
        final /* synthetic */ IWebview f6750e;

        /* JADX INFO: renamed from: f */
        final /* synthetic */ String f6751f;

        C2546a(String str, int i, int i2, String str2, IWebview iWebview, String str3) {
            this.f6746a = str;
            this.f6747b = i;
            this.f6748c = i2;
            this.f6749d = str2;
            this.f6750e = iWebview;
            this.f6751f = str3;
        }

        @Override // io.dcloud.common.adapter.util.AsyncTaskHandler.IAsyncTaskListener
        public void onCancel() {
        }

        @Override // io.dcloud.common.adapter.util.AsyncTaskHandler.IAsyncTaskListener
        public void onExecuteBegin() {
        }

        @Override // io.dcloud.common.adapter.util.AsyncTaskHandler.IAsyncTaskListener
        public void onExecuteEnd(Object obj) {
            if (obj != null) {
                Deprecated_JSUtil.execCallback(this.f6750e, this.f6751f, String.valueOf(obj), JSUtil.f5263OK, true, false);
            } else {
                FileFeatureImpl.this.m7137a(10, this.f6750e, this.f6751f);
            }
        }

        /* JADX WARN: Removed duplicated region for block: B:47:0x0098 A[Catch: IOException -> 0x0094, TRY_LEAVE, TryCatch #5 {IOException -> 0x0094, blocks: (B:43:0x0090, B:47:0x0098), top: B:72:0x0090 }] */
        /* JADX WARN: Removed duplicated region for block: B:60:0x00b1 A[Catch: IOException -> 0x00ad, TRY_LEAVE, TryCatch #8 {IOException -> 0x00ad, blocks: (B:56:0x00a9, B:60:0x00b1), top: B:74:0x00a9 }] */
        /* JADX WARN: Removed duplicated region for block: B:72:0x0090 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Removed duplicated region for block: B:74:0x00a9 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        @Override // io.dcloud.common.adapter.util.AsyncTaskHandler.IAsyncTaskListener
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public Object onExecuting() throws Throwable {
            InputStream inputStream;
            Exception e;
            Exception exc;
            InputStream inputStream2;
            Object obj;
            ByteArrayOutputStream byteArrayOutputStream;
            Throwable th;
            int iAvailable;
            ByteArrayOutputStream byteArrayOutputStream2 = null;
            try {
                inputStream = DHFile.getInputStream(DHFile.createFileHandler(this.f6746a));
                try {
                    try {
                        iAvailable = inputStream.available();
                        try {
                            inputStream = new UnicodeInputStream(inputStream, Charset.defaultCharset().name());
                        } catch (Exception e2) {
                            e2.printStackTrace();
                        }
                        byteArrayOutputStream = new ByteArrayOutputStream();
                    } catch (Exception e3) {
                        e = e3;
                        exc = e;
                        inputStream2 = inputStream;
                        obj = null;
                        try {
                            exc.printStackTrace();
                            if (inputStream2 != null) {
                                try {
                                    inputStream2.close();
                                } catch (IOException e4) {
                                    e4.printStackTrace();
                                    return obj;
                                }
                            }
                            if (byteArrayOutputStream2 != null) {
                                byteArrayOutputStream2.close();
                            }
                            return obj;
                        } catch (Throwable th2) {
                            byteArrayOutputStream = byteArrayOutputStream2;
                            th = th2;
                            inputStream = inputStream2;
                            th = th;
                            byteArrayOutputStream2 = byteArrayOutputStream;
                            if (inputStream != null) {
                                try {
                                    inputStream.close();
                                } catch (IOException e5) {
                                    e5.printStackTrace();
                                    throw th;
                                }
                            }
                            if (byteArrayOutputStream2 != null) {
                                byteArrayOutputStream2.close();
                            }
                            throw th;
                        }
                    }
                } catch (Throwable th3) {
                    th = th3;
                    if (inputStream != null) {
                    }
                    if (byteArrayOutputStream2 != null) {
                    }
                    throw th;
                }
            } catch (Exception e6) {
                e = e6;
                inputStream = null;
            } catch (Throwable th4) {
                th = th4;
                inputStream = null;
            }
            try {
                int i = this.f6747b;
                if (i > 0) {
                    if (i >= iAvailable) {
                        i = iAvailable - 1;
                    }
                    int i2 = this.f6748c;
                    int i3 = (i - i2) + 1;
                    byte[] bArr = new byte[i3];
                    inputStream.skip(i2);
                    inputStream.read(bArr, 0, i3);
                    byteArrayOutputStream.write(bArr, 0, i3);
                } else {
                    while (true) {
                        byte[] bArr2 = new byte[DHFile.BUF_SIZE];
                        int i4 = inputStream.read(bArr2);
                        if (i4 == -1) {
                            break;
                        }
                        byteArrayOutputStream.write(bArr2, 0, i4);
                    }
                }
                String jSONableString = JSONUtil.toJSONableString(PdrUtil.isEmpty(this.f6749d) ? byteArrayOutputStream.toString() : byteArrayOutputStream.toString(this.f6749d));
                try {
                    inputStream.close();
                    byteArrayOutputStream.close();
                    return jSONableString;
                } catch (IOException e7) {
                    e7.printStackTrace();
                    return jSONableString;
                }
            } catch (Exception e8) {
                InputStream inputStream3 = inputStream;
                obj = null;
                byteArrayOutputStream2 = byteArrayOutputStream;
                exc = e8;
                inputStream2 = inputStream3;
                exc.printStackTrace();
                if (inputStream2 != null) {
                }
                if (byteArrayOutputStream2 != null) {
                }
                return obj;
            } catch (Throwable th5) {
                th = th5;
                th = th;
                byteArrayOutputStream2 = byteArrayOutputStream;
                if (inputStream != null) {
                }
                if (byteArrayOutputStream2 != null) {
                }
                throw th;
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.js.file.FileFeatureImpl$b */
    class C2547b implements AsyncTaskHandler.IAsyncTaskListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String f6753a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ int f6754b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ int f6755c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ IWebview f6756d;

        /* JADX INFO: renamed from: e */
        final /* synthetic */ String f6757e;

        C2547b(String str, int i, int i2, IWebview iWebview, String str2) {
            this.f6753a = str;
            this.f6754b = i;
            this.f6755c = i2;
            this.f6756d = iWebview;
            this.f6757e = str2;
        }

        @Override // io.dcloud.common.adapter.util.AsyncTaskHandler.IAsyncTaskListener
        public void onCancel() {
        }

        @Override // io.dcloud.common.adapter.util.AsyncTaskHandler.IAsyncTaskListener
        public void onExecuteBegin() {
        }

        @Override // io.dcloud.common.adapter.util.AsyncTaskHandler.IAsyncTaskListener
        public void onExecuteEnd(Object obj) {
            if (obj != null) {
                Deprecated_JSUtil.execCallback(this.f6756d, this.f6757e, String.valueOf(obj), JSUtil.f5263OK, true, false);
            } else {
                FileFeatureImpl.this.m7137a(10, this.f6756d, this.f6757e);
            }
        }

        /* JADX WARN: Removed duplicated region for block: B:43:0x008f A[Catch: IOException -> 0x008b, TRY_LEAVE, TryCatch #8 {IOException -> 0x008b, blocks: (B:39:0x0087, B:43:0x008f), top: B:65:0x0087 }] */
        /* JADX WARN: Removed duplicated region for block: B:65:0x0087 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        @Override // io.dcloud.common.adapter.util.AsyncTaskHandler.IAsyncTaskListener
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public Object onExecuting() throws Throwable {
            InputStream inputStream;
            String str;
            ByteArrayOutputStream byteArrayOutputStream;
            String strEncodeToString;
            String mimeType = PdrUtil.getMimeType(this.f6753a);
            ByteArrayOutputStream byteArrayOutputStream2 = null;
            String str2 = null;
            ByteArrayOutputStream byteArrayOutputStream3 = null;
            byteArrayOutputStream2 = null;
            try {
                try {
                    inputStream = DHFile.getInputStream(DHFile.createFileHandler(this.f6753a));
                    try {
                        int iAvailable = inputStream.available();
                        int i = this.f6754b;
                        if (i > 0) {
                            if (i >= iAvailable) {
                                i = iAvailable - 1;
                            }
                            int i2 = this.f6755c;
                            int i3 = (i - i2) + 1;
                            byte[] bArr = new byte[i3];
                            inputStream.skip(i2);
                            inputStream.read(bArr, 0, i3);
                            strEncodeToString = Base64.encodeToString(bArr, 2);
                            byteArrayOutputStream = null;
                        } else {
                            byteArrayOutputStream = new ByteArrayOutputStream();
                            while (true) {
                                try {
                                    byte[] bArr2 = new byte[DHFile.BUF_SIZE];
                                    int i4 = inputStream.read(bArr2);
                                    if (i4 == -1) {
                                        break;
                                    }
                                    byteArrayOutputStream.write(bArr2, 0, i4);
                                } catch (Exception e) {
                                    e = e;
                                    ByteArrayOutputStream byteArrayOutputStream4 = byteArrayOutputStream;
                                    str = str2;
                                    byteArrayOutputStream3 = byteArrayOutputStream4;
                                    e.printStackTrace();
                                    if (inputStream != null) {
                                    }
                                    if (byteArrayOutputStream3 != null) {
                                    }
                                    return str;
                                } catch (Throwable th) {
                                    th = th;
                                    byteArrayOutputStream2 = byteArrayOutputStream;
                                    if (inputStream != null) {
                                        try {
                                            inputStream.close();
                                        } catch (IOException e2) {
                                            e2.printStackTrace();
                                            throw th;
                                        }
                                    }
                                    if (byteArrayOutputStream2 != null) {
                                        byteArrayOutputStream2.close();
                                    }
                                    throw th;
                                }
                            }
                            strEncodeToString = Base64.encodeToString(byteArrayOutputStream.toByteArray(), 2);
                        }
                        str2 = StringUtil.format("data:%s;base64,%s", mimeType, strEncodeToString);
                        String jSONableString = JSONUtil.toJSONableString(str2);
                        try {
                            inputStream.close();
                            if (byteArrayOutputStream == null) {
                                return jSONableString;
                            }
                            byteArrayOutputStream.close();
                            return jSONableString;
                        } catch (IOException e3) {
                            e3.printStackTrace();
                            return jSONableString;
                        }
                    } catch (Exception e4) {
                        e = e4;
                        str = null;
                        e.printStackTrace();
                        if (inputStream != null) {
                            try {
                                inputStream.close();
                            } catch (IOException e5) {
                                e5.printStackTrace();
                                return str;
                            }
                        }
                        if (byteArrayOutputStream3 != null) {
                            byteArrayOutputStream3.close();
                        }
                        return str;
                    }
                } catch (Throwable th2) {
                    th = th2;
                }
            } catch (Exception e6) {
                e = e6;
                inputStream = null;
            } catch (Throwable th3) {
                th = th3;
                inputStream = null;
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.js.file.FileFeatureImpl$c */
    class C2548c extends CustomTarget<File> {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String f6759a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ IWebview f6760b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f6761c;

        C2548c(String str, IWebview iWebview, String str2) {
            this.f6759a = str;
            this.f6760b = iWebview;
            this.f6761c = str2;
        }

        @Override // com.bumptech.glide.request.target.Target
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onResourceReady(File file, Transition<? super File> transition) {
            if (PdrUtil.isEmpty(this.f6759a)) {
                FileFeatureImpl.this.m7141a(file.getAbsolutePath(), this.f6760b, this.f6761c);
            } else if (DHFile.copyFile(file.getPath(), this.f6759a) != 1) {
                Deprecated_JSUtil.execCallback(this.f6760b, this.f6761c, DOMException.toJSON(13, "Failed to load resource"), JSUtil.ERROR, true, false);
            } else {
                FileFeatureImpl.this.m7141a(this.f6759a, this.f6760b, this.f6761c);
            }
        }

        @Override // com.bumptech.glide.request.target.Target
        public void onLoadCleared(Drawable drawable) {
        }

        @Override // com.bumptech.glide.request.target.CustomTarget, com.bumptech.glide.request.target.Target
        public void onLoadFailed(Drawable drawable) {
            Deprecated_JSUtil.execCallback(this.f6760b, this.f6761c, DOMException.toJSON(13, "Failed to load resource"), JSUtil.ERROR, true, false);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.js.file.FileFeatureImpl$d */
    class RunnableC2549d implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ File f6763a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f6764b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ IWebview f6765c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ String f6766d;

        RunnableC2549d(File file, String str, IWebview iWebview, String str2) {
            this.f6763a = file;
            this.f6764b = str;
            this.f6765c = iWebview;
            this.f6766d = str2;
        }

        @Override // java.lang.Runnable
        public void run() throws Throwable {
            String strMd5 = Md5Utils.md5(this.f6763a, this.f6764b);
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put(AbsoluteConst.JSON_KEY_SIZE, this.f6763a.length());
                if (strMd5 != null) {
                    jSONObject.put(Constants.CodeCache.BANNER_DIGEST, strMd5.toUpperCase(Locale.US));
                }
            } catch (JSONException unused) {
            }
            Deprecated_JSUtil.execCallback(this.f6765c, this.f6766d, jSONObject.toString(), JSUtil.f5263OK, true, false);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.js.file.FileFeatureImpl$e */
    class C2550e implements ISysEventListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ int f6768a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ IApp f6769b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ IWebview f6770c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ String f6771d;

        C2550e(int i, IApp iApp, IWebview iWebview, String str) {
            this.f6768a = i;
            this.f6769b = iApp;
            this.f6770c = iWebview;
            this.f6771d = str;
        }

        @Override // io.dcloud.common.DHInterface.ISysEventListener
        public boolean onExecute(ISysEventListener.SysEventType sysEventType, Object obj) {
            Object[] objArr = (Object[]) obj;
            int iIntValue = ((Integer) objArr[0]).intValue();
            Intent intent = (Intent) objArr[2];
            ISysEventListener.SysEventType sysEventType2 = ISysEventListener.SysEventType.onActivityResult;
            if (sysEventType == sysEventType2 && iIntValue == this.f6768a) {
                this.f6769b.unregisterSysEventListener(this, sysEventType2);
                if (intent == null || (intent.getData() == null && intent.getClipData() == null)) {
                    Deprecated_JSUtil.execCallback(this.f6770c, this.f6771d, StringUtil.format(DOMException.JSON_ERROR_INFO, -2, DOMException.MSG_USER_CANCEL), JSUtil.ERROR, true, false);
                } else {
                    JSONArray jSONArray = new JSONArray();
                    ClipData clipData = intent.getClipData();
                    if (clipData != null) {
                        int itemCount = clipData.getItemCount();
                        for (int i = 0; i < itemCount; i++) {
                            jSONArray.put(FileUtil.getPathFromUri(this.f6769b.getActivity(), clipData.getItemAt(i).getUri()));
                        }
                    } else {
                        Uri data = intent.getData();
                        String pathFromUri = FileUtil.getPathFromUri(this.f6769b.getActivity(), data);
                        if (PdrUtil.isEmpty(pathFromUri)) {
                            pathFromUri = data.toString();
                        }
                        jSONArray.put(pathFromUri);
                    }
                    JSONObject jSONObject = new JSONObject();
                    try {
                        jSONObject.put("files", jSONArray);
                    } catch (JSONException e) {
                        e.printStackTrace();
                    }
                    Deprecated_JSUtil.execCallback(this.f6770c, this.f6771d, jSONObject.toString(), JSUtil.f5263OK, true, false);
                }
            }
            return false;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.js.file.FileFeatureImpl$f */
    class C2551f implements AsyncTaskHandler.IAsyncTaskListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String[] f6773a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ IWebview f6774b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f6775c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ int f6776d;

        /* JADX INFO: renamed from: e */
        final /* synthetic */ String f6777e;

        C2551f(String[] strArr, IWebview iWebview, String str, int i, String str2) {
            this.f6773a = strArr;
            this.f6774b = iWebview;
            this.f6775c = str;
            this.f6776d = i;
            this.f6777e = str2;
        }

        @Override // io.dcloud.common.adapter.util.AsyncTaskHandler.IAsyncTaskListener
        public void onCancel() {
        }

        @Override // io.dcloud.common.adapter.util.AsyncTaskHandler.IAsyncTaskListener
        public void onExecuteBegin() {
        }

        @Override // io.dcloud.common.adapter.util.AsyncTaskHandler.IAsyncTaskListener
        public void onExecuteEnd(Object obj) {
        }

        @Override // io.dcloud.common.adapter.util.AsyncTaskHandler.IAsyncTaskListener
        public Object onExecuting() {
            byte[] bArrDecode2bytes = io.dcloud.common.util.Base64.decode2bytes(this.f6773a[1]);
            if (bArrDecode2bytes == null) {
                Deprecated_JSUtil.execCallback(this.f6774b, this.f6775c, StringUtil.format(DOMException.JSON_ERROR_INFO, 16, this.f6774b.getContext().getString(C1853R.string.dcloud_io_write_non_base64)).toString(), JSUtil.ERROR, true, false);
                return null;
            }
            DHFile.writeFile(bArrDecode2bytes, this.f6776d, this.f6777e);
            JSUtil.execCallback(this.f6774b, this.f6775c, bArrDecode2bytes.length, JSUtil.f5263OK, false);
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.js.file.FileFeatureImpl$g */
    class C2552g implements AsyncTaskHandler.IAsyncTaskListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String f6779a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ int f6780b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ int f6781c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ IWebview f6782d;

        /* JADX INFO: renamed from: e */
        final /* synthetic */ String f6783e;

        C2552g(String str, int i, int i2, IWebview iWebview, String str2) {
            this.f6779a = str;
            this.f6780b = i;
            this.f6781c = i2;
            this.f6782d = iWebview;
            this.f6783e = str2;
        }

        @Override // io.dcloud.common.adapter.util.AsyncTaskHandler.IAsyncTaskListener
        public void onCancel() {
        }

        @Override // io.dcloud.common.adapter.util.AsyncTaskHandler.IAsyncTaskListener
        public void onExecuteBegin() {
        }

        @Override // io.dcloud.common.adapter.util.AsyncTaskHandler.IAsyncTaskListener
        public void onExecuteEnd(Object obj) {
            if (obj != null) {
                Deprecated_JSUtil.execCallback(this.f6782d, this.f6783e, String.valueOf(obj), JSUtil.f5263OK, true, false);
            } else {
                FileFeatureImpl.this.m7137a(10, this.f6782d, this.f6783e);
            }
        }

        /* JADX WARN: Removed duplicated region for block: B:43:0x0099 A[Catch: IOException -> 0x0095, TRY_LEAVE, TryCatch #4 {IOException -> 0x0095, blocks: (B:39:0x0091, B:43:0x0099), top: B:65:0x0091 }] */
        /* JADX WARN: Removed duplicated region for block: B:55:0x00ae A[Catch: IOException -> 0x00aa, TRY_LEAVE, TryCatch #1 {IOException -> 0x00aa, blocks: (B:51:0x00a6, B:55:0x00ae), top: B:63:0x00a6 }] */
        /* JADX WARN: Removed duplicated region for block: B:63:0x00a6 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Removed duplicated region for block: B:65:0x0091 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        @Override // io.dcloud.common.adapter.util.AsyncTaskHandler.IAsyncTaskListener
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public Object onExecuting() throws Throwable {
            ByteArrayOutputStream byteArrayOutputStream;
            InputStream inputStream;
            Exception e;
            String strEncodeToString;
            InputStream inputStream2 = null;
            jSONableString = null;
            jSONableString = null;
            String jSONableString = null;
            try {
                inputStream = DHFile.getInputStream(DHFile.createFileHandler(this.f6779a));
                try {
                    int iAvailable = inputStream.available();
                    int i = this.f6780b;
                    if (i > 0) {
                        if (i >= iAvailable) {
                            i = iAvailable - 1;
                        }
                        int i2 = this.f6781c;
                        int i3 = (i - i2) + 1;
                        byte[] bArr = new byte[i3];
                        inputStream.skip(i2);
                        inputStream.read(bArr, 0, i3);
                        strEncodeToString = Base64.encodeToString(bArr, 2);
                        byteArrayOutputStream = null;
                    } else {
                        byteArrayOutputStream = new ByteArrayOutputStream();
                        while (true) {
                            try {
                                byte[] bArr2 = new byte[DHFile.BUF_SIZE];
                                int i4 = inputStream.read(bArr2);
                                if (i4 == -1) {
                                    break;
                                }
                                byteArrayOutputStream.write(bArr2, 0, i4);
                            } catch (Exception e2) {
                                e = e2;
                                try {
                                    Deprecated_JSUtil.execCallback(this.f6782d, this.f6783e, StringUtil.format(DOMException.JSON_ERROR_INFO, 13, e.getMessage()), JSUtil.ERROR, true, false);
                                    if (inputStream != null) {
                                        try {
                                            inputStream.close();
                                        } catch (IOException e3) {
                                            e3.printStackTrace();
                                        }
                                    }
                                    if (byteArrayOutputStream != null) {
                                        byteArrayOutputStream.close();
                                    }
                                } catch (Throwable th) {
                                    th = th;
                                    inputStream2 = inputStream;
                                    inputStream = inputStream2;
                                    if (inputStream != null) {
                                        try {
                                            inputStream.close();
                                        } catch (IOException e4) {
                                            e4.printStackTrace();
                                            throw th;
                                        }
                                    }
                                    if (byteArrayOutputStream != null) {
                                        byteArrayOutputStream.close();
                                    }
                                    throw th;
                                }
                            } catch (Throwable th2) {
                                th = th2;
                                if (inputStream != null) {
                                }
                                if (byteArrayOutputStream != null) {
                                }
                                throw th;
                            }
                        }
                        strEncodeToString = Base64.encodeToString(byteArrayOutputStream.toByteArray(), 2);
                    }
                    jSONableString = JSONUtil.toJSONableString(strEncodeToString);
                    try {
                        inputStream.close();
                        if (byteArrayOutputStream != null) {
                            byteArrayOutputStream.close();
                        }
                    } catch (IOException e5) {
                        e5.printStackTrace();
                    }
                } catch (Exception e6) {
                    e = e6;
                    e = e;
                    byteArrayOutputStream = null;
                    Deprecated_JSUtil.execCallback(this.f6782d, this.f6783e, StringUtil.format(DOMException.JSON_ERROR_INFO, 13, e.getMessage()), JSUtil.ERROR, true, false);
                    if (inputStream != null) {
                    }
                    if (byteArrayOutputStream != null) {
                    }
                    return jSONableString;
                } catch (Throwable th3) {
                    th = th3;
                    byteArrayOutputStream = null;
                    inputStream2 = inputStream;
                    inputStream = inputStream2;
                    if (inputStream != null) {
                    }
                    if (byteArrayOutputStream != null) {
                    }
                    throw th;
                }
            } catch (Exception e7) {
                e = e7;
                inputStream = null;
            } catch (Throwable th4) {
                th = th4;
                byteArrayOutputStream = null;
                inputStream = inputStream2;
                if (inputStream != null) {
                }
                if (byteArrayOutputStream != null) {
                }
                throw th;
            }
            return jSONableString;
        }
    }

    /* JADX INFO: renamed from: b */
    private void m7145b(IWebview iWebview, String[] strArr, String str) {
        try {
            String str2 = strArr[0];
            if (!FileUtil.checkPathAccord(iWebview.getContext(), str2)) {
                m7137a(15, iWebview, str);
                return;
            }
            boolean zCheckPrivateDir = iWebview.obtainApp().checkPrivateDir(str2);
            int iIntValue = Integer.valueOf(strArr[2]).intValue();
            if (strArr[1] != null && !zCheckPrivateDir) {
                AsyncTaskHandler.executeThreadTask(new C2551f(strArr, iWebview, str, iIntValue, str2));
                return;
            }
            m7137a(4, iWebview, str);
        } catch (Exception unused) {
            m7137a(10, iWebview, str);
        }
    }

    /* JADX INFO: renamed from: c */
    private String m7146c(String str) {
        if (str.startsWith(f6741a)) {
            return AbsoluteConst.MINI_SERVER_APP_WWW + str.substring(f6741a.length(), str.length());
        }
        if (str.startsWith(f6743c)) {
            return AbsoluteConst.MINI_SERVER_APP_DOC + str.substring(f6743c.length(), str.length());
        }
        if (str.startsWith(f6744d)) {
            return "_documents/" + str.substring(f6744d.length(), str.length());
        }
        if (!str.startsWith(f6745e)) {
            return null;
        }
        return "_downloads/" + str.substring(f6745e.length(), str.length());
    }

    /* JADX INFO: renamed from: d */
    private String m7147d(String str) {
        boolean z;
        String strM7144b = m7144b(str);
        if (PdrUtil.isEmpty(strM7144b)) {
            strM7144b = String.valueOf(-1);
            z = true;
        } else {
            z = false;
        }
        return z ? str.startsWith(f6741a) ? String.valueOf(1) : str.startsWith(f6743c) ? String.valueOf(2) : str.startsWith(f6744d) ? String.valueOf(3) : str.startsWith(f6745e) ? String.valueOf(4) : strM7144b : strM7144b;
    }

    /* JADX INFO: renamed from: e */
    private boolean m7148e(String str) {
        return str.endsWith(BaseInfo.REL_PRIVATE_WWW_DIR) || str.endsWith(BaseInfo.REL_PUBLIC_DOCUMENTS_DIR) || str.endsWith(BaseInfo.REL_PUBLIC_DOWNLOADS_DIR) || str.endsWith(BaseInfo.REL_PRIVATE_DOC_DIR) || str.endsWith(AbsoluteConst.MINI_SERVER_APP_WWW) || str.endsWith("_documents/") || str.endsWith("_downloads/") || str.endsWith(AbsoluteConst.MINI_SERVER_APP_DOC);
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void dispose(String str) {
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:581:0x0c17, code lost:
    
        if (io.dcloud.common.adapter.p028io.DHFile.copyAssetsFile(r3, r1) != false) goto L582;
     */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Removed duplicated region for block: B:119:0x01fc  */
    /* JADX WARN: Removed duplicated region for block: B:120:0x0201  */
    /* JADX WARN: Removed duplicated region for block: B:140:0x025c  */
    /* JADX WARN: Removed duplicated region for block: B:141:0x0264  */
    /* JADX WARN: Removed duplicated region for block: B:207:0x03a5  */
    /* JADX WARN: Removed duplicated region for block: B:208:0x03ad  */
    /* JADX WARN: Removed duplicated region for block: B:239:0x0436 A[Catch: JSONException -> 0x046a, TryCatch #15 {JSONException -> 0x046a, blocks: (B:210:0x03b5, B:213:0x03bd, B:215:0x03c5, B:217:0x03cb, B:221:0x03d6, B:223:0x03e3, B:225:0x03ec, B:226:0x040a, B:240:0x0463, B:239:0x0436, B:237:0x0431, B:229:0x0417, B:231:0x0421, B:232:0x0424), top: B:611:0x03b5, inners: #0 }] */
    /* JADX WARN: Removed duplicated region for block: B:240:0x0463 A[Catch: JSONException -> 0x046a, TRY_LEAVE, TryCatch #15 {JSONException -> 0x046a, blocks: (B:210:0x03b5, B:213:0x03bd, B:215:0x03c5, B:217:0x03cb, B:221:0x03d6, B:223:0x03e3, B:225:0x03ec, B:226:0x040a, B:240:0x0463, B:239:0x0436, B:237:0x0431, B:229:0x0417, B:231:0x0421, B:232:0x0424), top: B:611:0x03b5, inners: #0 }] */
    /* JADX WARN: Removed duplicated region for block: B:393:0x07da  */
    /* JADX WARN: Removed duplicated region for block: B:394:0x07e2  */
    /* JADX WARN: Removed duplicated region for block: B:4:0x005d  */
    /* JADX WARN: Removed duplicated region for block: B:523:0x0b1d  */
    @Override // io.dcloud.common.DHInterface.IFeature
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public String execute(IWebview iWebview, String str, String[] strArr) throws Throwable {
        byte b;
        String strOptString;
        JSONObject jSONObjectM7150a;
        String str2;
        String str3;
        JSONObject jSONObjectM7152a;
        boolean z;
        String name;
        String strOptString2;
        JSONObject jSONObjectM7155a;
        boolean z2;
        String str4;
        FileInputStream fileInputStream;
        FileOutputStream fileOutputStream;
        String str5;
        JSONArray jSONArrayM7157b;
        boolean z3;
        boolean zOptBoolean;
        String strOptString3 = Md5Utils.ALGORITHM;
        String str6 = strArr[0];
        IApp iAppObtainApp = iWebview.obtainFrameView().obtainApp();
        AppRuntime.checkPrivacyComplianceAndPrompt(iWebview.getContext(), "Io-" + str);
        boolean zIsOnAppRunningMode = iAppObtainApp.isOnAppRunningMode();
        f6741a = iAppObtainApp.getPathByType((byte) 0);
        f6742b = iAppObtainApp.getPathByType((byte) -1);
        f6743c = iAppObtainApp.getPathByType((byte) 1);
        f6744d = iAppObtainApp.getPathByType((byte) 2);
        f6745e = iAppObtainApp.getPathByType((byte) 3);
        str.hashCode();
        str.hashCode();
        switch (str.hashCode()) {
            case -1354714928:
                b = !str.equals("copyTo") ? (byte) -1 : (byte) 0;
                break;
            case -1224446278:
                if (str.equals("requestFileSystem")) {
                    b = 1;
                    break;
                }
                break;
            case -1068263892:
                if (str.equals("moveTo")) {
                    b = 2;
                    break;
                }
                break;
            case -1017341515:
                if (str.equals("readAsText")) {
                    b = 3;
                    break;
                }
                break;
            case -972189769:
                if (str.equals("getDirectory")) {
                    b = 4;
                    break;
                }
                break;
            case -941263860:
                if (str.equals("convertLocalFileSystemURL")) {
                    b = 5;
                    break;
                }
                break;
            case -934610812:
                if (str.equals(AbsoluteConst.XML_REMOVE)) {
                    b = 6;
                    break;
                }
                break;
            case -888091149:
                if (str.equals("getImageInfo")) {
                    b = 7;
                    break;
                }
                break;
            case -91542719:
                if (str.equals("getFileMetadata")) {
                    b = 8;
                    break;
                }
                break;
            case -75538958:
                if (str.equals("getFile")) {
                    b = 9;
                    break;
                }
                break;
            case 113399775:
                if (str.equals("write")) {
                    b = 10;
                    break;
                }
                break;
            case 178260718:
                if (str.equals("getAudioInfo")) {
                    b = 11;
                    break;
                }
                break;
            case 324074165:
                if (str.equals("convertAbsoluteFileSystem")) {
                    b = 12;
                    break;
                }
                break;
            case 529285085:
                if (str.equals("readAsDataURL")) {
                    b = 13;
                    break;
                }
                break;
            case 676070354:
                if (str.equals("writeAsBinary")) {
                    b = 14;
                    break;
                }
                break;
            case 700591008:
                if (str.equals("getParent")) {
                    b = 15;
                    break;
                }
                break;
            case 1068167127:
                if (str.equals("readAsBase64")) {
                    b = 16;
                    break;
                }
                break;
            case 1323018515:
                if (str.equals("getVideoInfo")) {
                    b = 17;
                    break;
                }
                break;
            case 1342041536:
                if (str.equals("getFileInfo")) {
                    b = 18;
                    break;
                }
                break;
            case 1352737307:
                if (str.equals("removeRecursively")) {
                    b = 19;
                    break;
                }
                break;
            case 1572117509:
                if (str.equals("resolveLocalFileSystemURL")) {
                    b = 20;
                    break;
                }
                break;
            case 1627895973:
                if (str.equals("getMetadata")) {
                    b = 21;
                    break;
                }
                break;
            case 1852984678:
                if (str.equals("truncate")) {
                    b = 22;
                    break;
                }
                break;
            case 1963978266:
                if (str.equals("readEntries")) {
                    b = 23;
                    break;
                }
                break;
            case 2023226419:
                if (str.equals("chooseFile")) {
                    b = 24;
                    break;
                }
                break;
        }
        strOptString = "";
        FileOutputStream fileOutputStream2 = null;
        switch (b) {
            case 0:
                String[] strArrM7143a = m7143a(iWebview, strArr, str6);
                if (strArrM7143a != null) {
                    String string = strArrM7143a[1];
                    if (string != null) {
                        StringBuilder sb = new StringBuilder();
                        sb.append(strArrM7143a[1]);
                        String str7 = strArrM7143a[1];
                        String str8 = File.separator;
                        sb.append(str7.endsWith(str8) ? "" : str8);
                        string = sb.toString();
                    }
                    String str9 = string + strArrM7143a[2];
                    String str10 = strArrM7143a[0];
                    if (!FileUtil.checkPathAccord(iWebview.getContext(), str9, str10) && !FileUtil.isFilePathForPublic(iWebview.getContext(), str10)) {
                        m7137a(15, iWebview, str6);
                    } else if (!iAppObtainApp.checkPrivateDir(str9)) {
                        try {
                            if (!DHFile.isExist(str9)) {
                                if (DHFile.isExist(str10)) {
                                    if (DHFile.copyFile(str10, str9) == 1) {
                                        JSUtil.execCallback(iWebview, str6, C2553a.m7153a(strArrM7143a[2], str9, iAppObtainApp.convert2RelPath(str9), new File(str9).isDirectory()), JSUtil.f5263OK, false);
                                    }
                                }
                            }
                        } catch (IOException e) {
                            e.printStackTrace();
                        }
                        m7137a(10, iWebview, str6);
                    } else {
                        m7137a(10, iWebview, str6);
                    }
                    break;
                }
                return null;
            case 1:
                try {
                    String[] strArrM7143a2 = m7143a(iWebview, strArr, str6);
                    if (strArrM7143a2 != null) {
                        int i = Integer.parseInt(strArrM7143a2[0]);
                        if (i == 1) {
                            jSONObjectM7150a = C2553a.m7150a("PRIVATE_WWW", 1, BaseInfo.REAL_PRIVATE_WWW_DIR, f6741a, BaseInfo.REL_PRIVATE_WWW_DIR);
                        } else if (i == 2) {
                            jSONObjectM7150a = C2553a.m7150a("PRIVATE_DOCUMENTS", 2, BaseInfo.REAL_PRIVATE_DOC_DIR, f6743c, BaseInfo.REL_PRIVATE_DOC_DIR);
                        } else if (i == 3) {
                            jSONObjectM7150a = C2553a.m7150a("PUBLIC_DOCUMENTS", 3, BaseInfo.REAL_PUBLIC_DOCUMENTS_DIR, f6744d, BaseInfo.REL_PUBLIC_DOCUMENTS_DIR);
                        } else if (i != 4) {
                            String str11 = DeviceInfo.sDeviceRootDir;
                            jSONObjectM7150a = C2553a.m7150a("PUBLIC_DEVICE_ROOT", 5, str11, str11, str11);
                        } else {
                            jSONObjectM7150a = C2553a.m7150a("PUBLIC_DOWNLOADS", 4, BaseInfo.REAL_PUBLIC_DOWNLOADS_DIR, f6745e, BaseInfo.REL_PUBLIC_DOWNLOADS_DIR);
                        }
                        JSUtil.execCallback(iWebview, str6, jSONObjectM7150a, JSUtil.f5263OK, false);
                        break;
                    }
                } catch (Exception e2) {
                    e2.printStackTrace();
                    m7137a(10, iWebview, str6);
                }
                return null;
            case 2:
                String[] strArrM7143a3 = m7143a(iWebview, strArr, str6);
                if (strArrM7143a3 != null) {
                    String strConvert2AbsFullPath = iAppObtainApp.convert2AbsFullPath(iWebview.obtainFullUrl(), strArrM7143a3[1] + strArrM7143a3[2]);
                    if (iAppObtainApp.checkPrivateDir(strArrM7143a3[0]) || iAppObtainApp.checkPrivateDir(strConvert2AbsFullPath)) {
                        m7137a(10, iWebview, str6);
                    } else {
                        String strConvert2AbsFullPath2 = iAppObtainApp.convert2AbsFullPath(iWebview.obtainFullUrl(), strArrM7143a3[0]);
                        if (FileUtil.checkPathAccord(iWebview.getContext(), strConvert2AbsFullPath, strConvert2AbsFullPath2)) {
                            File file = new File(strConvert2AbsFullPath2);
                            boolean zIsDirectory = file.isDirectory();
                            File file2 = new File(strConvert2AbsFullPath);
                            if (!file2.exists()) {
                                File parentFile = file2.getParentFile();
                                if (!parentFile.exists()) {
                                    parentFile.mkdirs();
                                }
                                if (file.renameTo(file2)) {
                                    JSUtil.execCallback(iWebview, str6, C2553a.m7153a(strArrM7143a3[2], strConvert2AbsFullPath, iAppObtainApp.convert2RelPath(strConvert2AbsFullPath), zIsDirectory), JSUtil.f5263OK, false);
                                } else {
                                    m7137a(10, iWebview, str6);
                                }
                            }
                        } else {
                            m7137a(15, iWebview, str6);
                        }
                    }
                }
                return null;
            case 3:
                String[] strArrM7143a4 = m7143a(iWebview, strArr, str6);
                if (strArrM7143a4 != null) {
                    String str12 = strArrM7143a4[0];
                    if (FileUtil.checkPathAccord(iWebview.getContext(), str12)) {
                        boolean zCheckPrivateDir = iAppObtainApp.checkPrivateDir(str12);
                        String str13 = strArrM7143a4[1];
                        int i2 = PdrUtil.parseInt(strArrM7143a4[2], 0);
                        int i3 = PdrUtil.parseInt(strArrM7143a4[3], -1);
                        if (zCheckPrivateDir && zIsOnAppRunningMode) {
                            m7137a(10, iWebview, str6);
                        } else {
                            AsyncTaskHandler.executeThreadTask(new C2546a(str12, i3, i2, str13, iWebview, str6));
                        }
                    } else {
                        m7137a(15, iWebview, str6);
                    }
                }
                return null;
            case 4:
                String[] strArrM7143a5 = m7143a(iWebview, strArr, str6);
                if (strArrM7143a5 != null) {
                    String str14 = strArrM7143a5[0];
                    if (str14 != null && !str14.endsWith("/")) {
                        strArrM7143a5[0] = strArrM7143a5[0] + "/";
                    }
                    String strConvert2AbsFullPath3 = iAppObtainApp.convert2AbsFullPath(strArrM7143a5[0], strArrM7143a5[1]);
                    if (!FileUtil.checkPathAccord(iWebview.getContext(), strConvert2AbsFullPath3)) {
                        m7137a(15, iWebview, str6);
                    } else {
                        if (strArrM7143a5[0] != null && (str2 = strArrM7143a5[1]) != null && str2.indexOf("../") != -1 && m7148e(strArrM7143a5[0])) {
                            m7137a(4, iWebview, str6);
                            return null;
                        }
                        if (!strConvert2AbsFullPath3.endsWith("/")) {
                            strConvert2AbsFullPath3 = strConvert2AbsFullPath3 + "/";
                        }
                        File file3 = new File(strConvert2AbsFullPath3);
                        try {
                            JSONObject jSONObject = new JSONObject(strArrM7143a5[2]);
                            boolean zOptBoolean2 = jSONObject.optBoolean("create");
                            boolean zOptBoolean3 = jSONObject.optBoolean("exclusive");
                            if (!file3.exists()) {
                                if (!zOptBoolean2) {
                                    m7137a(14, iWebview, str6);
                                    return null;
                                }
                                byte bCreateNewFile = DHFile.createNewFile(strConvert2AbsFullPath3);
                                if (bCreateNewFile == -1 || (bCreateNewFile == -2 && zOptBoolean3)) {
                                    throw new RuntimeException();
                                }
                            } else if (zOptBoolean3 && zOptBoolean3) {
                                m7137a(12, iWebview, str6);
                            }
                            JSUtil.execCallback(iWebview, str6, C2553a.m7153a(strArrM7143a5[1], strConvert2AbsFullPath3, iAppObtainApp.convert2RelPath(strConvert2AbsFullPath3), true), JSUtil.f5263OK, false);
                        } catch (Exception unused) {
                            Logger.m5243d("Not Found " + strConvert2AbsFullPath3);
                            m7137a(10, iWebview, str6);
                        }
                    }
                }
                return null;
            case 5:
                return Deprecated_JSUtil.wrapJsVar(iAppObtainApp.convert2AbsFullPath(iWebview.obtainFullUrl(), strArr[0]), true);
            case 6:
                String[] strArrM7143a6 = m7143a(iWebview, strArr, str6);
                if (strArrM7143a6 != null) {
                    String str15 = strArrM7143a6[0];
                    if (!FileUtil.checkPathAccord(iWebview.getContext(), str15)) {
                        m7137a(15, iWebview, str6);
                    } else {
                        if (iAppObtainApp.checkPrivateDir(str15)) {
                            m7137a(4, iWebview, str6);
                            return null;
                        }
                        if (new File(str15).delete()) {
                            JSUtil.execCallback(iWebview, str6, "", JSUtil.f5263OK, false);
                        } else {
                            m7137a(10, iWebview, str6);
                        }
                    }
                }
                return null;
            case 7:
                String str16 = strArr[0];
                String str17 = strArr[1];
                if (!PdrUtil.isEmpty(str17)) {
                    if (PdrUtil.isNetPath(str17)) {
                        try {
                            if (strArr.length <= 2 || PdrUtil.isEmpty(strArr[2])) {
                                str3 = null;
                            } else {
                                String str18 = strArr[2];
                                if (!str18.endsWith("/")) {
                                    str18 = str18 + "/";
                                }
                                String downloadFilename = PdrUtil.getDownloadFilename(str17, "image/*", str17);
                                if (TextUtils.isEmpty(downloadFilename)) {
                                    downloadFilename = System.currentTimeMillis() + "_" + Math.abs(str17.hashCode());
                                }
                                str3 = iWebview.obtainApp().convert2AbsFullPath(iWebview.obtainFullUrl(), str18) + downloadFilename;
                            }
                            Glide.with(iWebview.getContext()).asFile().load(str17).into(new C2548c(str3, iWebview, str16));
                        } catch (Exception unused2) {
                            Deprecated_JSUtil.execCallback(iWebview, str16, DOMException.toJSON(13, "Failed to load resource"), JSUtil.ERROR, true, false);
                        }
                        break;
                    } else {
                        String strConvert2AbsFullPath4 = iAppObtainApp.convert2AbsFullPath(iWebview.obtainFullUrl(), str17);
                        if (FileUtil.checkPathAccord(iWebview.getContext(), strConvert2AbsFullPath4) || FileUtil.isFilePathForPublic(iWebview.getContext(), strConvert2AbsFullPath4)) {
                            if (strConvert2AbsFullPath4.startsWith("apps/")) {
                                strConvert2AbsFullPath4 = "/" + strConvert2AbsFullPath4;
                            }
                            if (strConvert2AbsFullPath4.startsWith("/android_asset/")) {
                                strConvert2AbsFullPath4 = strConvert2AbsFullPath4.replace("/android_asset", "");
                            } else if (strConvert2AbsFullPath4.startsWith("android_asset/")) {
                                strConvert2AbsFullPath4 = strConvert2AbsFullPath4.replace("android_asset", "");
                            }
                            String strCheckPrivateDirAndCopy2Temp = iAppObtainApp.checkPrivateDirAndCopy2Temp(strConvert2AbsFullPath4);
                            if (new File(strCheckPrivateDirAndCopy2Temp).exists()) {
                                m7141a(strCheckPrivateDirAndCopy2Temp, iWebview, str16);
                            } else {
                                m7137a(14, iWebview, str6);
                            }
                        } else {
                            m7137a(15, iWebview, str6);
                        }
                    }
                }
                return null;
            case 8:
                String[] strArrM7143a7 = m7143a(iWebview, strArr, str6);
                if (strArrM7143a7 != null) {
                    String str19 = strArrM7143a7[0];
                    if (!FileUtil.checkPathAccord(iWebview.getContext(), str19) && !FileUtil.isFilePathForPublic(iWebview.getContext(), str19)) {
                        m7137a(15, iWebview, str6);
                    } else if (iAppObtainApp.checkPrivateDir(str19) && zIsOnAppRunningMode) {
                        jSONObjectM7152a = null;
                        z = false;
                        if (z) {
                        }
                    } else {
                        try {
                            jSONObjectM7152a = C2553a.m7152a(str19, m7147d(str19));
                            z = true;
                        } catch (Exception e3) {
                            e3.printStackTrace();
                            jSONObjectM7152a = null;
                            z = false;
                        }
                        if (z) {
                            m7137a(10, iWebview, str6);
                        } else {
                            JSUtil.execCallback(iWebview, str6, jSONObjectM7152a, JSUtil.f5263OK, false);
                        }
                    }
                }
                return null;
            case 9:
                String[] strArrM7143a8 = m7143a(iWebview, strArr, str6);
                if (strArrM7143a8 != null) {
                    String strConvert2AbsFullPath5 = iAppObtainApp.convert2AbsFullPath(strArrM7143a8[0], strArrM7143a8[1]);
                    if (FileUtil.checkPathAccord(iWebview.getContext(), strConvert2AbsFullPath5)) {
                        File file4 = new File(strConvert2AbsFullPath5);
                        try {
                            JSONObject jSONObject2 = new JSONObject(strArrM7143a8[2]);
                            String str20 = strArrM7143a8[1];
                            boolean zOptBoolean4 = jSONObject2.optBoolean("create");
                            boolean zOptBoolean5 = jSONObject2.optBoolean("exclusive");
                            if (file4.exists()) {
                                if (zOptBoolean4 && zOptBoolean5) {
                                    m7137a(12, iWebview, str6);
                                    return null;
                                }
                                name = file4.getName();
                            } else {
                                if (!zOptBoolean4) {
                                    m7137a(14, iWebview, str6);
                                    return null;
                                }
                                byte bCreateNewFile2 = DHFile.createNewFile(file4);
                                name = file4.getName();
                                if (bCreateNewFile2 == -1 || (bCreateNewFile2 == -2 && zOptBoolean5)) {
                                    throw new RuntimeException();
                                }
                            }
                            JSUtil.execCallback(iWebview, str6, C2553a.m7153a(name, strConvert2AbsFullPath5, iAppObtainApp.convert2RelPath(strConvert2AbsFullPath5), false), JSUtil.f5263OK, false);
                        } catch (Exception unused3) {
                            m7137a(10, iWebview, str6);
                        }
                    } else {
                        m7137a(15, iWebview, str6);
                    }
                }
                return null;
            case 10:
                try {
                    String[] strArrM7143a9 = m7143a(iWebview, strArr, str6);
                    if (strArrM7143a9 != null) {
                        String str21 = strArrM7143a9[0];
                        if (FileUtil.checkPathAccord(iWebview.getContext(), str21)) {
                            boolean zCheckPrivateDir2 = iAppObtainApp.checkPrivateDir(str21);
                            int iIntValue = Integer.valueOf(strArrM7143a9[2]).intValue();
                            String str22 = strArrM7143a9[1];
                            if (str22 != null && !zCheckPrivateDir2) {
                                DHFile.writeFile(str22.getBytes(), iIntValue, str21);
                                JSUtil.execCallback(iWebview, str6, r0.length, JSUtil.f5263OK, false);
                            }
                            m7137a(4, iWebview, str6);
                            return null;
                        }
                        m7137a(15, iWebview, str6);
                    }
                } catch (Exception unused4) {
                    m7137a(10, iWebview, str6);
                }
                return null;
            case 11:
            case 17:
                String str23 = strArr[0];
                try {
                    strOptString = new JSONObject(strArr[1]).optString("filePath");
                    break;
                } catch (JSONException unused5) {
                }
                m7142a(strOptString, str23, iWebview, str);
                return null;
            case 12:
                return Deprecated_JSUtil.wrapJsVar(iAppObtainApp.convert2RelPath(strArr[0]), true);
            case 13:
                String[] strArrM7143a10 = m7143a(iWebview, strArr, str6);
                if (strArrM7143a10 != null) {
                    String str24 = strArrM7143a10[0];
                    if (FileUtil.checkPathAccord(iWebview.getContext(), str24)) {
                        boolean zCheckPrivateDir3 = iAppObtainApp.checkPrivateDir(str24);
                        int i4 = PdrUtil.parseInt(strArrM7143a10[1], 0);
                        int i5 = PdrUtil.parseInt(strArrM7143a10[2], -1);
                        if (zCheckPrivateDir3 && zIsOnAppRunningMode) {
                            m7137a(10, iWebview, str6);
                        } else {
                            AsyncTaskHandler.executeThreadTask(new C2547b(str24, i5, i4, iWebview, str6));
                        }
                    } else {
                        m7137a(15, iWebview, str6);
                    }
                }
                return null;
            case 14:
                String[] strArrM7143a11 = m7143a(iWebview, strArr, str6);
                if (strArrM7143a11 != null) {
                    m7145b(iWebview, strArrM7143a11, str6);
                }
                return null;
            case 15:
                String[] strArrM7143a12 = m7143a(iWebview, strArr, str6);
                if (strArrM7143a12 != null) {
                    String str25 = strArrM7143a12[0];
                    if (FileUtil.checkPathAccord(iWebview.getContext(), str25) || FileUtil.isFilePathForPublic(iWebview.getContext(), str25)) {
                        if (str25 != null && m7148e(str25)) {
                            m7137a(4, iWebview, str6);
                            return null;
                        }
                        File file5 = new File(str25);
                        if (file5.exists()) {
                            String parent = file5.getParent();
                            JSUtil.execCallback(iWebview, str6, C2553a.m7153a(file5.getParentFile().getName(), parent, iAppObtainApp.convert2RelPath(parent), true), JSUtil.f5263OK, false);
                        } else {
                            m7137a(10, iWebview, str6);
                        }
                    } else {
                        m7137a(15, iWebview, str6);
                    }
                }
                return null;
            case 16:
                String[] strArrM7143a13 = m7143a(iWebview, strArr, str6);
                if (strArrM7143a13 != null) {
                    m7138a(iWebview, iAppObtainApp, strArrM7143a13, str6);
                }
                return null;
            case 18:
                String str26 = strArr[0];
                try {
                    JSONObject jSONObject3 = new JSONObject(strArr[1]);
                    strOptString2 = jSONObject3.optString("filePath");
                    try {
                        strOptString3 = jSONObject3.optString("digestAlgorithm", Md5Utils.ALGORITHM);
                        break;
                    } catch (JSONException unused6) {
                    }
                } catch (JSONException unused7) {
                    strOptString2 = "";
                }
                String str27 = strOptString3;
                if (!PdrUtil.isEmpty(strOptString2) && !PdrUtil.isNetPath(strOptString2)) {
                    String strConvert2AbsFullPath6 = iWebview.obtainApp().convert2AbsFullPath(iWebview.obtainFullUrl(), strOptString2);
                    if (FileUtil.checkPathAccord(iWebview.getContext(), strOptString2) || FileUtil.isFilePathForPublic(iWebview.getContext(), strOptString2)) {
                        if (strConvert2AbsFullPath6.startsWith("apps/")) {
                            strConvert2AbsFullPath6 = "/" + strConvert2AbsFullPath6;
                        }
                        if (strConvert2AbsFullPath6.startsWith("/android_asset/")) {
                            strConvert2AbsFullPath6 = strConvert2AbsFullPath6.replace("/android_asset", "");
                        } else if (strConvert2AbsFullPath6.startsWith("android_asset/")) {
                            strConvert2AbsFullPath6 = strConvert2AbsFullPath6.replace("android_asset", "");
                        }
                        File file6 = new File(iAppObtainApp.checkPrivateDirAndCopy2Temp(strConvert2AbsFullPath6));
                        if (file6.exists()) {
                            ThreadPool.self().addThreadTask(new RunnableC2549d(file6, str27, iWebview, str26));
                        } else {
                            Deprecated_JSUtil.execCallback(iWebview, str26, StringUtil.format(DOMException.JSON_ERROR_INFO, -4, DOMException.MSG_FILE_NOT_EXIST), JSUtil.ERROR, true, false);
                        }
                    } else {
                        m7137a(15, iWebview, str6);
                    }
                }
                return null;
            case 19:
                String[] strArrM7143a14 = m7143a(iWebview, strArr, str6);
                if (strArrM7143a14 == null || JSUtil.checkOperateDirErrorAndCallback(iWebview, str6, strArrM7143a14[0])) {
                    return null;
                }
                String str28 = strArrM7143a14[0];
                if (FileUtil.checkPathAccord(iWebview.getContext(), str28)) {
                    File file7 = new File(str28);
                    if (file7.isDirectory()) {
                        try {
                            String strValueOf = String.valueOf(System.currentTimeMillis());
                            DHFile.rename(file7.getAbsolutePath() + "/", strValueOf);
                            file7 = new File(file7.getParent() + "/" + strValueOf);
                        } catch (IOException e4) {
                            e4.printStackTrace();
                        }
                    }
                    if (DHFile.delete(file7)) {
                        JSUtil.execCallback(iWebview, str6, "", JSUtil.f5263OK, false);
                    } else {
                        m7137a(10, iWebview, str6);
                    }
                } else {
                    m7137a(15, iWebview, str6);
                }
                return null;
            case 20:
                try {
                    String[] strArrM7143a15 = m7143a(iWebview, strArr, str6);
                    if (strArrM7143a15 != null) {
                        boolean zM7148e = m7148e(strArrM7143a15[0]);
                        boolean z4 = zM7148e && iAppObtainApp.isOnAppRunningMode() && iAppObtainApp.checkPrivateDir(strArrM7143a15[0]);
                        String strConvert2AbsFullPath7 = iAppObtainApp.convert2AbsFullPath(iWebview.obtainFullUrl(), strArrM7143a15[0]);
                        if (z4) {
                            JSONObject jSONObjectM7136a = m7136a(strConvert2AbsFullPath7);
                            JSUtil.execCallback(iWebview, str6, C2553a.m7154a(BaseInfo.REL_PRIVATE_WWW_DIR, strConvert2AbsFullPath7, true, BaseInfo.REL_PRIVATE_WWW_DIR, jSONObjectM7136a.optString("fsName"), jSONObjectM7136a.optInt("type"), jSONObjectM7136a.optJSONObject("fsRoot")), JSUtil.f5263OK, false);
                        } else {
                            File file8 = new File(strConvert2AbsFullPath7);
                            boolean zExists = file8.exists();
                            if (!zExists && zM7148e) {
                                try {
                                    File parentFile2 = file8.getParentFile();
                                    if (!parentFile2.exists()) {
                                        parentFile2.mkdirs();
                                    }
                                    if (1 == DHFile.createNewFile(DHFile.createFileHandler(strConvert2AbsFullPath7))) {
                                    }
                                } catch (Exception e5) {
                                    e5.printStackTrace();
                                    if (zExists) {
                                    }
                                    return null;
                                }
                            } else if (zExists) {
                                m7137a(14, iWebview, str6);
                            } else {
                                JSONObject jSONObjectM7136a2 = m7136a(strConvert2AbsFullPath7);
                                JSUtil.execCallback(iWebview, str6, C2553a.m7154a(file8.getName(), strConvert2AbsFullPath7, file8.isDirectory(), strArrM7143a15[0], jSONObjectM7136a2.optString("fsName"), jSONObjectM7136a2.optInt("type"), jSONObjectM7136a2.optJSONObject("fsRoot")), JSUtil.f5263OK, false);
                            }
                        }
                    }
                } catch (JSONException unused8) {
                    m7137a(10, iWebview, str6);
                }
                return null;
            case 21:
                String[] strArrM7143a16 = m7143a(iWebview, strArr, str6);
                if (strArrM7143a16 != null) {
                    String str29 = strArrM7143a16[0];
                    if (!FileUtil.checkPathAccord(iWebview.getContext(), str29) && !FileUtil.isFilePathForPublic(iWebview.getContext(), str29)) {
                        m7137a(15, iWebview, str6);
                    } else if (iAppObtainApp.checkPrivateDir(str29) && zIsOnAppRunningMode) {
                        jSONObjectM7155a = null;
                        z2 = false;
                        if (z2) {
                        }
                    } else {
                        try {
                            jSONObjectM7155a = C2553a.m7155a(str29, (strArrM7143a16.length == 2 && (str4 = strArrM7143a16[1]) != null && str4.equalsIgnoreCase(AbsoluteConst.TRUE)) ? Boolean.parseBoolean(strArrM7143a16[1]) : false);
                            z2 = true;
                        } catch (Exception e6) {
                            e6.printStackTrace();
                            jSONObjectM7155a = null;
                            z2 = false;
                        }
                        if (z2) {
                            m7137a(10, iWebview, str6);
                        } else {
                            JSUtil.execCallback(iWebview, str6, jSONObjectM7155a, JSUtil.f5263OK, false);
                        }
                    }
                }
                return null;
            case 22:
                String[] strArrM7143a17 = m7143a(iWebview, strArr, str6);
                if (strArrM7143a17 != null) {
                    try {
                        str5 = strArrM7143a17[0];
                    } catch (Exception e7) {
                        e = e7;
                        fileOutputStream = null;
                        fileInputStream = null;
                    } catch (Throwable th) {
                        th = th;
                        fileInputStream = null;
                    }
                    if (FileUtil.checkPathAccord(iWebview.getContext(), str5)) {
                        File file9 = new File(str5);
                        fileInputStream = new FileInputStream(file9);
                        try {
                            File file10 = new File(file9.getParent() + "/" + (System.currentTimeMillis() + file9.getName()));
                            fileOutputStream = new FileOutputStream(file10);
                            try {
                                try {
                                    int i6 = Integer.parseInt(strArrM7143a17[1]);
                                    int i7 = Integer.parseInt(strArrM7143a17[2]);
                                    byte[] bArr = new byte[Math.min(i7 + i6, 10240)];
                                    int i8 = i7;
                                    int i9 = 0;
                                    while (true) {
                                        int i10 = fileInputStream.read(bArr);
                                        if (i10 != -1) {
                                            int iMin = Math.min(i6 - i9, i10 - i8);
                                            if (iMin > 0) {
                                                fileOutputStream.write(bArr, i8, iMin);
                                                i9 += iMin;
                                            }
                                            if (i9 < i6) {
                                                i8 = i8 > 0 ? i8 - i10 : 0;
                                            }
                                        }
                                    }
                                    file9.delete();
                                    file10.renameTo(file9);
                                    Deprecated_JSUtil.execCallback(iWebview, str6, strArrM7143a17[1], JSUtil.f5263OK, true, false);
                                } catch (Exception e8) {
                                    e = e8;
                                    e.printStackTrace();
                                    m7137a(10, iWebview, str6);
                                }
                            } catch (Throwable th2) {
                                th = th2;
                                fileOutputStream2 = fileOutputStream;
                                IOUtil.close(fileInputStream);
                                IOUtil.close(fileOutputStream2);
                                throw th;
                            }
                        } catch (Exception e9) {
                            e = e9;
                            fileOutputStream = null;
                        } catch (Throwable th3) {
                            th = th3;
                            IOUtil.close(fileInputStream);
                            IOUtil.close(fileOutputStream2);
                            throw th;
                        }
                        IOUtil.close(fileInputStream);
                        IOUtil.close(fileOutputStream);
                    } else {
                        m7137a(15, iWebview, str6);
                        IOUtil.close((InputStream) null);
                        IOUtil.close((OutputStream) null);
                    }
                    break;
                }
                return null;
            case 23:
                String[] strArrM7143a18 = m7143a(iWebview, strArr, str6);
                if (strArrM7143a18 != null) {
                    String str30 = strArrM7143a18[0];
                    if (!FileUtil.checkPathAccord(iWebview.getContext(), str30) && FileUtil.getPathForPublicType(str30) == null) {
                        m7137a(15, iWebview, str6);
                    } else if (iAppObtainApp.checkPrivateDir(str30) && zIsOnAppRunningMode) {
                        jSONArrayM7157b = null;
                        z3 = false;
                        if (z3) {
                        }
                    } else {
                        try {
                            jSONArrayM7157b = C2553a.m7157b(str30, iAppObtainApp.convert2RelPath(str30));
                            z3 = true;
                        } catch (Exception e10) {
                            e10.printStackTrace();
                            jSONArrayM7157b = null;
                            z3 = false;
                        }
                        if (z3) {
                            m7137a(10, iWebview, str6);
                        } else {
                            JSUtil.execCallback(iWebview, str6, jSONArrayM7157b, JSUtil.f5263OK, false);
                        }
                    }
                }
                return null;
            case 24:
                String str31 = strArr[0];
                if (strArr.length > 1 && PdrUtil.isEmpty(strArr[1])) {
                    try {
                        zOptBoolean = new JSONObject(strArr[1]).optBoolean("multiple", false);
                    } catch (Exception e11) {
                        e11.printStackTrace();
                        zOptBoolean = false;
                    }
                    int requestCode = PermissionUtil.getRequestCode();
                    iAppObtainApp.registerSysEventListener(new C2550e(requestCode, iAppObtainApp, iWebview, str31), ISysEventListener.SysEventType.onActivityResult);
                    Intent intent = new Intent("android.intent.action.GET_CONTENT");
                    if (zOptBoolean) {
                    }
                    intent.setType("*/*");
                    intent.addCategory("android.intent.category.OPENABLE");
                    iWebview.getActivity().startActivityForResult(intent, requestCode);
                    break;
                } else {
                    zOptBoolean = false;
                    int requestCode2 = PermissionUtil.getRequestCode();
                    iAppObtainApp.registerSysEventListener(new C2550e(requestCode2, iAppObtainApp, iWebview, str31), ISysEventListener.SysEventType.onActivityResult);
                    Intent intent2 = new Intent("android.intent.action.GET_CONTENT");
                    if (zOptBoolean) {
                        intent2.putExtra("android.intent.extra.ALLOW_MULTIPLE", false);
                    } else {
                        intent2.putExtra("android.intent.extra.ALLOW_MULTIPLE", true);
                    }
                    intent2.setType("*/*");
                    intent2.addCategory("android.intent.category.OPENABLE");
                    iWebview.getActivity().startActivityForResult(intent2, requestCode2);
                }
                return null;
            default:
                return null;
        }
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void init(AbsMgr absMgr, String str) {
    }

    /* JADX INFO: renamed from: a */
    private void m7138a(IWebview iWebview, IApp iApp, String[] strArr, String str) {
        String str2 = strArr[0];
        if (!FileUtil.checkPathAccord(iWebview.getContext(), str2)) {
            m7137a(15, iWebview, str);
            return;
        }
        boolean zCheckPrivateDir = iApp.checkPrivateDir(str2);
        int i = PdrUtil.parseInt(strArr[1], 0);
        int i2 = PdrUtil.parseInt(strArr[2], -1);
        if (zCheckPrivateDir && iApp.isOnAppRunningMode()) {
            m7137a(10, iWebview, str);
        } else {
            AsyncTaskHandler.executeThreadTask(new C2552g(str2, i2, i, iWebview, str));
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:100:0x022a  */
    /* JADX WARN: Removed duplicated region for block: B:85:0x01f4  */
    /* JADX WARN: Removed duplicated region for block: B:87:0x01f7  */
    /* JADX WARN: Removed duplicated region for block: B:94:0x0206  */
    /* JADX WARN: Removed duplicated region for block: B:97:0x0219 A[Catch: Exception -> 0x025e, TryCatch #1 {Exception -> 0x025e, blocks: (B:25:0x00b3, B:27:0x00c2, B:31:0x00d7, B:33:0x0100, B:36:0x0108, B:42:0x0119, B:50:0x014a, B:53:0x0164, B:55:0x0173, B:59:0x0189, B:61:0x0190, B:56:0x0177, B:58:0x0181, B:69:0x01c7, B:95:0x0208, B:97:0x0219, B:98:0x021e, B:76:0x01da, B:79:0x01e2, B:82:0x01ec, B:104:0x024e, B:28:0x00c6, B:30:0x00d0), top: B:122:0x00b3 }] */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void m7142a(String str, String str2, IWebview iWebview, String str3) {
        byte b;
        String strExtractMetadata;
        String strExtractMetadata2;
        if (PdrUtil.isEmpty(str) || PdrUtil.isNetPath(str)) {
            return;
        }
        String strConvert2AbsFullPath = iWebview.obtainApp().convert2AbsFullPath(iWebview.obtainFullUrl(), str);
        if (strConvert2AbsFullPath.startsWith("apps/")) {
            strConvert2AbsFullPath = "/" + strConvert2AbsFullPath;
        }
        if (strConvert2AbsFullPath.startsWith("/android_asset/")) {
            strConvert2AbsFullPath = strConvert2AbsFullPath.replace("/android_asset", "");
        } else if (strConvert2AbsFullPath.startsWith("android_asset/")) {
            strConvert2AbsFullPath = strConvert2AbsFullPath.replace("android_asset", "");
        }
        String strCheckPrivateDirAndCopy2Temp = iWebview.obtainApp().checkPrivateDirAndCopy2Temp(strConvert2AbsFullPath);
        if (!FileUtil.checkPathAccord(iWebview.getContext(), strCheckPrivateDirAndCopy2Temp) && !FileUtil.isFilePathForPublic(iWebview.getContext(), strCheckPrivateDirAndCopy2Temp)) {
            m7137a(15, iWebview, str2);
            return;
        }
        if (!new File(strCheckPrivateDirAndCopy2Temp).exists()) {
            Deprecated_JSUtil.execCallback(iWebview, str2, StringUtil.format(DOMException.JSON_ERROR_INFO, -4, DOMException.MSG_FILE_NOT_EXIST), JSUtil.ERROR, true, false);
            return;
        }
        try {
            MediaMetadataRetriever mediaMetadataRetriever = new MediaMetadataRetriever();
            if (FileUtil.checkPrivatePath(iWebview.getContext(), strCheckPrivateDirAndCopy2Temp)) {
                mediaMetadataRetriever.setDataSource(strCheckPrivateDirAndCopy2Temp);
            } else {
                Uri videoFileUri = FileUtil.getVideoFileUri(iWebview.getContext(), strCheckPrivateDirAndCopy2Temp);
                if (videoFileUri != null) {
                    mediaMetadataRetriever.setDataSource(iWebview.getContext(), videoFileUri);
                }
            }
            String strExtractMetadata3 = mediaMetadataRetriever.extractMetadata(9);
            String strExtractMetadata4 = mediaMetadataRetriever.extractMetadata(18);
            String strExtractMetadata5 = mediaMetadataRetriever.extractMetadata(19);
            String strExtractMetadata6 = mediaMetadataRetriever.extractMetadata(24);
            JSONObject jSONObject = new JSONObject();
            if (str3.equals("getVideoInfo")) {
                if ("90".equals(strExtractMetadata6) || "270".equals(strExtractMetadata6)) {
                    strExtractMetadata5 = strExtractMetadata4;
                    strExtractMetadata4 = strExtractMetadata5;
                }
                if (strExtractMetadata4 != null && strExtractMetadata5 != null) {
                    jSONObject.put("resolution", strExtractMetadata4 + "*" + strExtractMetadata5);
                }
                if (strExtractMetadata4 != null) {
                    try {
                        jSONObject.put("width", Float.parseFloat(strExtractMetadata4));
                    } catch (Exception unused) {
                    }
                }
                if (strExtractMetadata5 != null) {
                    jSONObject.put("height", Float.parseFloat(strExtractMetadata5));
                }
                jSONObject.put(AbsoluteConst.JSON_KEY_SIZE, new File(strCheckPrivateDirAndCopy2Temp).length());
                if (TextUtils.isEmpty(mediaMetadataRetriever.extractMetadata(32))) {
                    MediaExtractor mediaExtractor = new MediaExtractor();
                    if (FileUtil.checkPrivatePath(iWebview.getContext(), strCheckPrivateDirAndCopy2Temp)) {
                        mediaExtractor.setDataSource(strCheckPrivateDirAndCopy2Temp);
                    } else {
                        Uri videoFileUri2 = FileUtil.getVideoFileUri(iWebview.getContext(), strCheckPrivateDirAndCopy2Temp);
                        if (videoFileUri2 != null) {
                            mediaExtractor.setDataSource(iWebview.getContext(), videoFileUri2, (Map<String, String>) null);
                        }
                    }
                    int trackCount = mediaExtractor.getTrackCount();
                    for (int i = 0; i < trackCount; i++) {
                        MediaFormat trackFormat = mediaExtractor.getTrackFormat(i);
                        try {
                            String string = trackFormat.getString("mime");
                            if (!TextUtils.isEmpty(string) && string.startsWith("video/")) {
                                jSONObject.put("fps", trackFormat.getInteger("frame-rate"));
                            }
                        } catch (Exception unused2) {
                        }
                    }
                } else {
                    try {
                        jSONObject.put("fps", Math.ceil((Float.parseFloat(r5) / Float.parseFloat(strExtractMetadata3)) * 1000.0f));
                    } catch (Exception unused3) {
                    }
                }
                int iHashCode = strExtractMetadata6.hashCode();
                if (iHashCode == 1815) {
                    if (strExtractMetadata6.equals("90")) {
                        b = 0;
                    }
                    jSONObject.put("orientation", b != 0 ? b != 1 ? b != 2 ? "up" : "down" : "left" : "right");
                    strExtractMetadata = mediaMetadataRetriever.extractMetadata(12);
                    if (!TextUtils.isEmpty(strExtractMetadata)) {
                    }
                    strExtractMetadata2 = mediaMetadataRetriever.extractMetadata(20);
                    if (!TextUtils.isEmpty(strExtractMetadata2)) {
                    }
                } else if (iHashCode != 48873) {
                    b = (iHashCode == 49803 && strExtractMetadata6.equals("270")) ? (byte) 1 : (byte) -1;
                    jSONObject.put("orientation", b != 0 ? b != 1 ? b != 2 ? "up" : "down" : "left" : "right");
                    strExtractMetadata = mediaMetadataRetriever.extractMetadata(12);
                    if (!TextUtils.isEmpty(strExtractMetadata)) {
                        jSONObject.put("type", strExtractMetadata);
                    }
                    strExtractMetadata2 = mediaMetadataRetriever.extractMetadata(20);
                    if (!TextUtils.isEmpty(strExtractMetadata2)) {
                        try {
                            jSONObject.put("bitrate", Integer.valueOf(Integer.parseInt(strExtractMetadata2) / 1000));
                        } catch (Exception unused4) {
                        }
                    }
                } else {
                    if (strExtractMetadata6.equals("180")) {
                        b = 2;
                    }
                    jSONObject.put("orientation", b != 0 ? b != 1 ? b != 2 ? "up" : "down" : "left" : "right");
                    strExtractMetadata = mediaMetadataRetriever.extractMetadata(12);
                    if (!TextUtils.isEmpty(strExtractMetadata)) {
                    }
                    strExtractMetadata2 = mediaMetadataRetriever.extractMetadata(20);
                    if (!TextUtils.isEmpty(strExtractMetadata2)) {
                    }
                }
            }
            try {
                jSONObject.put("duration", BigDecimal.valueOf(Float.parseFloat(strExtractMetadata3) / 1000.0f).setScale(2, 4));
            } catch (Exception unused5) {
            }
            Deprecated_JSUtil.execCallback(iWebview, str2, jSONObject.toString(), JSUtil.f5263OK, true, false);
        } catch (Exception e) {
            JSONObject jSONObject2 = new JSONObject();
            try {
                jSONObject2.put("code", 13);
                jSONObject2.put("message", e.getMessage());
            } catch (JSONException unused6) {
            }
            Deprecated_JSUtil.execCallback(iWebview, str2, jSONObject2.toString(), JSUtil.ERROR, true, false);
        }
    }

    /* JADX INFO: renamed from: b */
    public static String m7144b(String str) {
        String fileExtensionFromUrl = MimeTypeMap.getFileExtensionFromUrl(str);
        if (fileExtensionFromUrl != null) {
            return MimeTypeMap.getSingleton().getMimeTypeFromExtension(fileExtensionFromUrl);
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    private JSONObject m7136a(String str) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        if (str.startsWith(f6741a)) {
            jSONObject.put("type", 1);
            jSONObject.put("fsName", "PRIVATE_WWW");
            jSONObject.put("fsRoot", C2553a.m7153a("PRIVATE_WWW", f6741a, m7146c(str), true));
        } else if (str.startsWith(f6743c)) {
            jSONObject.put("type", 2);
            jSONObject.put("fsName", "PRIVATE_DOCUMENTS");
            jSONObject.put("fsRoot", C2553a.m7153a("PRIVATE_DOCUMENTS", f6743c, m7146c(str), true));
        } else if (str.startsWith(f6744d)) {
            jSONObject.put("type", 3);
            jSONObject.put("fsName", "PUBLIC_DOCUMENTS");
            jSONObject.put("fsRoot", C2553a.m7153a("PUBLIC_DOCUMENTS", f6744d, m7146c(str), true));
        } else if (str.startsWith(f6745e)) {
            jSONObject.put("type", 4);
            jSONObject.put("fsName", "PUBLIC_DOWNLOADS");
            jSONObject.put("fsRoot", C2553a.m7153a("PUBLIC_DOWNLOADS", f6745e, m7146c(str), true));
        } else if (str.startsWith(f6742b)) {
            jSONObject.put("type", 1);
            jSONObject.put("fsName", "PRIVATE_WWW");
            jSONObject.put("fsRoot", C2553a.m7153a("PRIVATE_WWW", f6742b, m7146c(str), true));
        } else if (PdrUtil.isDeviceRootDir(str)) {
            jSONObject.put("type", 5);
            jSONObject.put("fsName", "PUBLIC_DEVICE_ROOT");
            jSONObject.put("fsRoot", C2553a.m7153a("PUBLIC_DEVICE_ROOT", DeviceInfo.sDeviceRootDir, m7146c(str), true));
        }
        return jSONObject;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m7137a(int i, IWebview iWebview, String str) {
        Deprecated_JSUtil.execCallback(iWebview, str, m7135a(iWebview.getContext(), i), JSUtil.ERROR, true, false);
    }

    /* JADX INFO: renamed from: a */
    private String m7135a(Context context, int i) {
        switch (i) {
            case 1:
                return StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(i), context.getString(C1853R.string.dcloud_io_file_not_found));
            case 2:
                return StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(i), context.getString(C1853R.string.dcloud_io_without_authorization));
            case 3:
                return StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(i), context.getString(C1853R.string.dcloud_common_cancel));
            case 4:
                return StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(i), context.getString(C1853R.string.dcloud_io_file_not_read));
            case 5:
                return StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(i), context.getString(C1853R.string.dcloud_io_coding_error));
            case 6:
                return StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(i), context.getString(C1853R.string.dcloud_io_no_modification_allowed));
            case 7:
                return StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(i), context.getString(C1853R.string.dcloud_io_invalid_state));
            case 8:
                return StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(i), context.getString(C1853R.string.dcloud_io_grammar_mistakes));
            case 9:
                return StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(i), context.getString(C1853R.string.dcloud_io_invalid_modification));
            case 10:
                return StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(i), context.getString(C1853R.string.dcloud_io_perform_error));
            case 11:
                return StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(i), context.getString(C1853R.string.dcloud_io_type_mismatch));
            case 12:
                return StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(i), context.getString(C1853R.string.dcloud_io_path_exists));
            case 13:
            default:
                return StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(i), context.getString(C1853R.string.dcloud_io_unknown_error));
            case 14:
                return StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(i), context.getString(C1853R.string.dcloud_io_path_not_exist));
            case 15:
                return StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(i), DOMException.MSG_PATH_NOT_PRIVATE_ERROR);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:50:0x00d3  */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void m7141a(String str, IWebview iWebview, String str2) {
        String attribute;
        JSONObject jSONObject;
        try {
            BitmapFactory.Options options = new BitmapFactory.Options();
            options.inJustDecodeBounds = true;
            String str3 = null;
            if (!FileUtil.checkPrivatePath(iWebview.getContext(), str) && Build.VERSION.SDK_INT >= 24) {
                InputStream fileInputStream = FileUtil.getFileInputStream(iWebview.getContext(), str);
                if (fileInputStream != null) {
                    BitmapFactory.decodeStream(fileInputStream, null, options);
                    attribute = new ExifInterface(fileInputStream).getAttribute("Orientation");
                    fileInputStream.close();
                } else {
                    attribute = null;
                }
            } else {
                attribute = new ExifInterface(str).getAttribute("Orientation");
                BitmapFactory.decodeFile(str, options);
            }
            int i = options.outWidth;
            int i2 = options.outHeight;
            String lowerCase = options.outMimeType;
            if (!PdrUtil.isEmpty(lowerCase) && lowerCase.contains("/")) {
                String[] strArrSplit = lowerCase.split("/");
                lowerCase = strArrSplit[strArrSplit.length - 1];
            }
            if (!TextUtils.isEmpty(attribute)) {
                switch (attribute) {
                    case "2":
                        str3 = "up-mirrored";
                        break;
                    case "3":
                        str3 = "down";
                        break;
                    case "4":
                        str3 = "down-mirrored";
                        break;
                    case "5":
                        str3 = "left-mirrored";
                        break;
                    case "6":
                        str3 = "right";
                        break;
                    case "7":
                        str3 = "right-mirrored";
                        break;
                    case "8":
                        str3 = "left";
                        break;
                    case "0":
                    case "1":
                    default:
                        str3 = "up";
                        break;
                }
            }
            jSONObject = new JSONObject();
            jSONObject.put("path", DeviceInfo.FILE_PROTOCOL + str);
            jSONObject.put("width", i);
            jSONObject.put("height", i2);
            jSONObject.put("orientation", str3);
            if (!PdrUtil.isEmpty(lowerCase)) {
                lowerCase = lowerCase.toLowerCase(Locale.ENGLISH);
            }
            jSONObject.put("type", lowerCase);
        } catch (IOException e) {
            e = e;
        } catch (JSONException e2) {
            e = e2;
        }
        try {
            JSUtil.execCallback(iWebview, str2, jSONObject, JSUtil.f5263OK, false);
        } catch (IOException e3) {
            e = e3;
            Deprecated_JSUtil.execCallback(iWebview, str2, StringUtil.format(DOMException.JSON_ERROR_INFO, 13, e.getMessage()), JSUtil.ERROR, true, false);
        } catch (JSONException e4) {
            e = e4;
            Deprecated_JSUtil.execCallback(iWebview, str2, StringUtil.format(DOMException.JSON_ERROR_INFO, 13, e.getMessage()), JSUtil.ERROR, true, false);
        }
    }

    /* JADX INFO: renamed from: a */
    private String[] m7143a(IWebview iWebview, String[] strArr, String str) {
        if (strArr.length > 1 && !PdrUtil.isEmpty(strArr[1])) {
            try {
                return JSUtil.jsonArrayToStringArr(new JSONArray(strArr[1]));
            } catch (JSONException e) {
                e.printStackTrace();
                m7137a(8, iWebview, str);
            }
        }
        return null;
    }
}
