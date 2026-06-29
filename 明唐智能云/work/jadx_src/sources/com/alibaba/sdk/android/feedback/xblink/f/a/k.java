package com.alibaba.sdk.android.feedback.xblink.f.a;

import android.media.MediaPlayer;
import android.text.TextUtils;
import com.alibaba.sdk.android.feedback.util.UTWrapper;
import com.alibaba.sdk.android.feedback.xblink.webview.XBHybridWebView;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class k extends com.alibaba.sdk.android.feedback.xblink.f.a {
    private com.alibaba.sdk.android.feedback.xblink.f.b d;
    private com.alibaba.sdk.android.feedback.util.a e;
    private MediaPlayer.OnCompletionListener f = new o(this);

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v0, types: [boolean] */
    /* JADX WARN: Type inference failed for: r1v1 */
    /* JADX WARN: Type inference failed for: r1v10 */
    /* JADX WARN: Type inference failed for: r1v11, types: [java.io.FileOutputStream] */
    /* JADX WARN: Type inference failed for: r1v12 */
    /* JADX WARN: Type inference failed for: r1v13 */
    /* JADX WARN: Type inference failed for: r1v14 */
    /* JADX WARN: Type inference failed for: r1v2, types: [java.io.FileOutputStream] */
    /* JADX WARN: Type inference failed for: r1v3 */
    /* JADX WARN: Type inference failed for: r1v4 */
    /* JADX WARN: Type inference failed for: r1v5 */
    /* JADX WARN: Type inference failed for: r1v6 */
    /* JADX WARN: Type inference failed for: r1v7, types: [java.io.FileOutputStream] */
    /* JADX WARN: Type inference failed for: r1v8, types: [java.io.FileOutputStream] */
    /* JADX WARN: Type inference failed for: r1v9 */
    public void a(String str, String str2, byte[] bArr) throws Throwable {
        IOException e;
        FileNotFoundException e2;
        File file = new File(str);
        ?? Exists = file.exists();
        if (Exists == 0) {
            file.mkdirs();
        }
        File file2 = new File(str, str2);
        if (file2.exists() && !file2.delete()) {
            com.alibaba.sdk.android.feedback.xblink.i.g.b("WXMediaPlayer", "delete file fail");
        }
        try {
        } catch (Throwable th) {
            th = th;
        }
        try {
            try {
                Exists = new FileOutputStream(file2);
            } catch (IOException e3) {
                com.alibaba.sdk.android.feedback.xblink.i.g.a("WXMediaPlayer", e3);
            }
            try {
                Exists.write(bArr);
                Exists.flush();
                Exists.close();
                Exists = Exists;
            } catch (FileNotFoundException e4) {
                e2 = e4;
                com.alibaba.sdk.android.feedback.xblink.i.g.a("WXMediaPlayer", e2);
                if (Exists != 0) {
                    Exists.close();
                    Exists = Exists;
                }
            } catch (IOException e5) {
                e = e5;
                com.alibaba.sdk.android.feedback.xblink.i.g.a("WXMediaPlayer", e);
                if (Exists != 0) {
                    Exists.close();
                    Exists = Exists;
                }
            }
        } catch (FileNotFoundException e6) {
            Exists = 0;
            e2 = e6;
        } catch (IOException e7) {
            Exists = 0;
            e = e7;
        } catch (Throwable th2) {
            Exists = 0;
            th = th2;
            if (Exists != 0) {
                try {
                    Exists.close();
                } catch (IOException e8) {
                    com.alibaba.sdk.android.feedback.xblink.i.g.a("WXMediaPlayer", e8);
                }
            }
            throw th;
        }
    }

    public synchronized void a(com.alibaba.sdk.android.feedback.xblink.f.b bVar, String str) {
        File file;
        UTWrapper.commitEvent(UTWrapper.FB_AUDIO_PLAY);
        this.d = bVar;
        try {
            JSONObject jSONObject = new JSONObject(str);
            String strOptString = jSONObject.optString("url");
            String strOptString2 = jSONObject.optString("audioFile");
            com.alibaba.sdk.android.feedback.xblink.i.g.a("WXMediaPlayer", "params=" + str);
            com.alibaba.sdk.android.feedback.xblink.i.g.a("WXMediaPlayer", "url=" + strOptString);
            com.alibaba.sdk.android.feedback.xblink.i.g.a("WXMediaPlayer", "filePath=" + strOptString2);
            if (TextUtils.isEmpty(strOptString2)) {
                file = new File(com.alibaba.sdk.android.feedback.util.j.b + File.separator + com.alibaba.sdk.android.feedback.xblink.i.b.a(strOptString));
            } else {
                file = new File(strOptString2);
            }
            if (file.exists()) {
                if (this.e == null) {
                    this.e = new com.alibaba.sdk.android.feedback.util.a();
                }
                if (this.e.b()) {
                    this.e.a();
                }
                this.e.a(file.getAbsolutePath(), this.f);
                com.alibaba.sdk.android.feedback.xblink.f.m mVar = new com.alibaba.sdk.android.feedback.xblink.f.m();
                if (this.d != null) {
                    this.d.a(mVar);
                }
            } else {
                new Thread(new l(this, strOptString, com.alibaba.sdk.android.feedback.xblink.i.b.a(strOptString))).start();
            }
        } catch (JSONException unused) {
            com.alibaba.sdk.android.feedback.xblink.i.g.b("WXMediaPlayer", "startPlay fail, params: " + str);
            com.alibaba.sdk.android.feedback.xblink.f.m mVar2 = new com.alibaba.sdk.android.feedback.xblink.f.m();
            mVar2.a("HY_PARAM_ERR");
            bVar.b(mVar2);
        }
    }

    public void a(XBHybridWebView xBHybridWebView, String str) {
        String str2 = String.format("javascript:window.WindVane.fireEvent('%s', '%s');", "WXCommunication.onBroadcast", str);
        if (xBHybridWebView != null) {
            try {
                xBHybridWebView.loadUrl(str2);
            } catch (Exception unused) {
            }
        }
    }

    @Override // com.alibaba.sdk.android.feedback.xblink.f.a
    public boolean a(String str, String str2, com.alibaba.sdk.android.feedback.xblink.f.b bVar) {
        if ("start".equals(str)) {
            a(bVar, str2);
            return true;
        }
        if (!"stop".equals(str)) {
            return false;
        }
        b(bVar, str2);
        return true;
    }

    public synchronized void b(com.alibaba.sdk.android.feedback.xblink.f.b bVar, String str) {
        this.d = bVar;
        if (this.e != null) {
            this.e.a();
            com.alibaba.sdk.android.feedback.xblink.f.m mVar = new com.alibaba.sdk.android.feedback.xblink.f.m();
            if (this.d != null) {
                this.d.a(mVar);
            }
        } else {
            com.alibaba.sdk.android.feedback.xblink.f.m mVar2 = new com.alibaba.sdk.android.feedback.xblink.f.m();
            if (this.d != null) {
                this.d.b(mVar2);
            }
        }
    }
}
