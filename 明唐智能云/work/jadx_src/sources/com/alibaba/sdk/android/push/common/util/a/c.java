package com.alibaba.sdk.android.push.common.util.a;

import android.content.Context;
import android.os.AsyncTask;
import android.util.Log;
import com.alibaba.sdk.android.ams.common.logger.AmsLogger;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public abstract class c extends AsyncTask<Map<String, String>, Void, b> {
    static AmsLogger a = AmsLogger.getLogger("MPS:SendRequestTask");
    private Context c;
    private String d;
    public String b = "POST";
    private int e = 0;

    public c(Context context, String str) {
        this.c = context;
        this.d = str;
    }

    private void a(String str, Map<String, String> map) {
        try {
            a.d("request url :" + str);
            for (Map.Entry<String, String> entry : map.entrySet()) {
                a.d("key: " + entry.getKey() + " value: " + entry.getValue());
            }
        } catch (Throwable unused) {
        }
    }

    public int a() {
        return this.e;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public b doInBackground(Map<String, String>... mapArr) {
        b bVar;
        Map<String, String> map = mapArr[0];
        if (map.containsKey(d.u)) {
            this.e = Integer.parseInt(map.get(d.u));
            bVar = new b(Integer.parseInt(map.get(d.u)));
        } else {
            bVar = new b();
        }
        try {
            String strA = a(this.c, this.d, map);
            bVar.b = 200;
            bVar.a = strA;
        } catch (a e) {
            bVar.c = e.a();
            bVar.b = -1;
            bVar.a = e.getMessage();
        }
        return bVar;
    }

    public String a(Context context, String str, Map<String, String> map) {
        int i;
        HttpURLConnection httpURLConnection = null;
        try {
            try {
                Map<String, String> mapA = a(context, map);
                a(str, mapA);
                HttpURLConnection httpURLConnectionA = com.alibaba.sdk.android.ams.common.util.a.a(str, mapA, this.b);
                if (httpURLConnectionA == null) {
                    a.e("failed to access VIP service.");
                    throw new a(com.alibaba.sdk.android.push.common.a.d.p.copy().msg("创建请求连接失败").build());
                }
                if (httpURLConnectionA.getResponseCode() != 200) {
                    throw new a(com.alibaba.sdk.android.push.common.a.d.p.copy().msg("请求失败：" + httpURLConnectionA.getResponseCode()).build());
                }
                InputStream inputStream = httpURLConnectionA.getInputStream();
                byte[] bArr = new byte[1024];
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(1024);
                while (!Thread.interrupted() && (i = inputStream.read(bArr)) != -1) {
                    byteArrayOutputStream.write(bArr, 0, i);
                }
                String str2 = new String(byteArrayOutputStream.toByteArray(), "utf-8");
                if (httpURLConnectionA != null) {
                    httpURLConnectionA.disconnect();
                }
                return str2;
            } catch (Throwable th) {
                if (0 != 0) {
                    httpURLConnection.disconnect();
                }
                throw th;
            }
        } catch (a e) {
            throw e;
        } catch (Throwable th2) {
            a.e("VIP API failed! error: ", th2);
            throw new a(com.alibaba.sdk.android.push.common.a.d.p.copy().msg(th2.getMessage()).detail(Log.getStackTraceString(th2)).build());
        }
    }

    protected abstract Map<String, String> a(Context context, Map<String, String> map);

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public void onPostExecute(b bVar) {
        a.i("HTTP Return code: " + bVar.b);
    }
}
