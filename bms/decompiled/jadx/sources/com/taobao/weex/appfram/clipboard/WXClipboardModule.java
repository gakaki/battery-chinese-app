package com.taobao.weex.appfram.clipboard;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import com.taobao.weex.annotation.JSMethod;
import com.taobao.weex.bridge.JSCallback;
import com.taobao.weex.common.WXModule;
import com.taobao.weex.utils.WXLogUtils;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public class WXClipboardModule extends WXModule implements IWXClipboard {
    private static final String DATA = "data";
    private static final String RESULT = "result";
    private static final String RESULT_FAILED = "failed";
    private static final String RESULT_OK = "success";
    private final String CLIP_KEY = "WEEX_CLIP_KEY_MAIN";

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:71:0x0087 A[EXC_TOP_SPLITTER, PHI: r7
      0x0087: PHI (r7v10 ??) = (r7v9 ??), (r7v12 ??) binds: [B:37:0x0069, B:54:0x0085] A[DONT_GENERATE, DONT_INLINE], SYNTHETIC] */
    /* JADX WARN: Type inference failed for: r7v0, types: [android.content.Context] */
    /* JADX WARN: Type inference failed for: r7v1 */
    /* JADX WARN: Type inference failed for: r7v10, types: [java.io.FileInputStream] */
    /* JADX WARN: Type inference failed for: r7v12 */
    /* JADX WARN: Type inference failed for: r7v15, types: [java.io.FileInputStream, java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r7v18 */
    /* JADX WARN: Type inference failed for: r7v19 */
    /* JADX WARN: Type inference failed for: r7v2 */
    /* JADX WARN: Type inference failed for: r7v20 */
    /* JADX WARN: Type inference failed for: r7v3, types: [java.io.FileInputStream] */
    /* JADX WARN: Type inference failed for: r7v5 */
    /* JADX WARN: Type inference failed for: r7v7 */
    /* JADX WARN: Type inference failed for: r7v8 */
    /* JADX WARN: Type inference failed for: r7v9 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private CharSequence coerceToText(Context context, ClipData.Item item) throws Throwable {
        Throwable th;
        InputStreamReader inputStreamReader;
        IOException e;
        CharSequence text = item.getText();
        if (text != null) {
            return text;
        }
        Uri uri = item.getUri();
        InputStreamReader inputStreamReader2 = null;
        try {
            if (uri == null) {
                Intent intent = item.getIntent();
                if (intent != null) {
                    return intent.toUri(1);
                }
                return null;
            }
            try {
                context = context.getContentResolver().openTypedAssetFileDescriptor(uri, "text/*", null).createInputStream();
                try {
                    inputStreamReader = new InputStreamReader((InputStream) context, "UTF-8");
                } catch (FileNotFoundException unused) {
                    context = context;
                } catch (IOException e2) {
                    e = e2;
                }
                try {
                    StringBuilder sb = new StringBuilder(128);
                    char[] cArr = new char[8192];
                    while (true) {
                        int i = inputStreamReader.read(cArr);
                        if (i <= 0) {
                            break;
                        }
                        sb.append(cArr, 0, i);
                    }
                    String string = sb.toString();
                    try {
                        inputStreamReader.close();
                    } catch (IOException unused2) {
                    }
                    if (context != 0) {
                        try {
                            context.close();
                        } catch (IOException unused3) {
                        }
                    }
                    return string;
                } catch (FileNotFoundException unused4) {
                    inputStreamReader2 = inputStreamReader;
                    context = context;
                    if (inputStreamReader2 != null) {
                        try {
                            inputStreamReader2.close();
                        } catch (IOException unused5) {
                        }
                    }
                    if (context != 0) {
                        try {
                            context.close();
                        } catch (IOException unused6) {
                        }
                    }
                    return uri.toString();
                } catch (IOException e3) {
                    inputStreamReader2 = inputStreamReader;
                    e = e3;
                    WXLogUtils.m5052w("ClippedData Failure loading text.", e);
                    if (inputStreamReader2 != null) {
                        try {
                            inputStreamReader2.close();
                        } catch (IOException unused7) {
                        }
                    }
                    if (context != 0) {
                    }
                    return uri.toString();
                } catch (Throwable th2) {
                    th = th2;
                }
            } catch (FileNotFoundException unused8) {
                context = 0;
            } catch (IOException e4) {
                e = e4;
                context = 0;
            } catch (Throwable th3) {
                th = th3;
                context = 0;
                inputStreamReader = inputStreamReader2;
            }
        } catch (Throwable th4) {
            th = th4;
            context = context;
        }
        inputStreamReader = inputStreamReader2;
        if (inputStreamReader != null) {
            try {
                inputStreamReader.close();
            } catch (IOException unused9) {
            }
        }
        if (context == 0) {
            throw th;
        }
        try {
            context.close();
            throw th;
        } catch (IOException unused10) {
            throw th;
        }
    }

    @Override // com.taobao.weex.appfram.clipboard.IWXClipboard
    @JSMethod
    public void getString(JSCallback jSCallback) throws Throwable {
        Context context = this.mWXSDKInstance.getContext();
        ClipboardManager clipboardManager = (ClipboardManager) context.getSystemService("clipboard");
        HashMap map = new HashMap(2);
        ClipData primaryClip = clipboardManager.getPrimaryClip();
        CharSequence charSequence = "";
        if (primaryClip == null || primaryClip.getItemCount() <= 0) {
            map.put("result", "failed");
        } else {
            CharSequence charSequenceCoerceToText = coerceToText(context, primaryClip.getItemAt(0));
            map.put("result", charSequenceCoerceToText != null ? "success" : "failed");
            if (charSequenceCoerceToText != null) {
                charSequence = charSequenceCoerceToText;
            }
        }
        map.put("data", charSequence);
        if (jSCallback != null) {
            jSCallback.invoke(map);
        }
    }

    @Override // com.taobao.weex.appfram.clipboard.IWXClipboard
    @JSMethod
    public void setString(String str) {
        if (str == null) {
            return;
        }
        ((ClipboardManager) this.mWXSDKInstance.getContext().getSystemService("clipboard")).setPrimaryClip(ClipData.newPlainText("WEEX_CLIP_KEY_MAIN", str));
    }
}
