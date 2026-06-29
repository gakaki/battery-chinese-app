package io.dcloud.feature.weex.adapter;

import android.net.Uri;
import android.util.Base64;
import com.alibaba.fastjson.JSONArray;
import com.facebook.imagepipeline.producers.HttpUrlConnectionNetworkFetcher;
import com.taobao.weex.WXSDKInstance;
import com.taobao.weex.WXSDKManager;
import com.taobao.weex.adapter.IWXHttpAdapter;
import com.taobao.weex.common.WXRequest;
import com.taobao.weex.common.WXResponse;
import com.taobao.weex.http.CertDTO;
import com.taobao.weex.http.WXStreamModule;
import io.dcloud.common.adapter.util.DCOKDns;
import io.dcloud.common.adapter.util.DCloudTrustManager;
import io.dcloud.common.util.net.NetWork;
import io.dcloud.feature.weex.config.AndroidTlsConfig;
import io.dcloud.feature.weex.config.UserCustomTrustManager;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.security.KeyManagementException;
import java.security.NoSuchAlgorithmException;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.SSLSocketFactory;
import org.apache.http.conn.ssl.X509HostnameVerifier;
import p025dc.squareup.okhttp3.ConnectionPool;
import p025dc.squareup.okhttp3.MediaType;
import p025dc.squareup.okhttp3.OkHttpClient;
import p025dc.squareup.okhttp3.Protocol;
import p025dc.squareup.okhttp3.Request;
import p025dc.squareup.okhttp3.RequestBody;
import p025dc.squareup.okhttp3.Response;
import p025dc.squareup.okhttp3.internal.tls.OkHostnameVerifier;

/* JADX INFO: loaded from: classes2.dex */
public class DCWXHttpAdapter implements IWXHttpAdapter {
    private static ConnectionPool mConnectPool;
    private static SSLSocketFactory sslSocketFactory;
    private ExecutorService mExecutorService;

    private void execute(Runnable runnable) {
        if (this.mExecutorService == null) {
            this.mExecutorService = Executors.newFixedThreadPool(10);
        }
        this.mExecutorService.execute(runnable);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String readInputStream(InputStream inputStream, IWXHttpAdapter.OnHttpListener onHttpListener) throws IOException {
        if (inputStream == null) {
            return null;
        }
        StringBuilder sb = new StringBuilder();
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(inputStream));
        char[] cArr = new char[2048];
        while (true) {
            int i = bufferedReader.read(cArr);
            if (i == -1) {
                bufferedReader.close();
                return sb.toString();
            }
            sb.append(cArr, 0, i);
            if (onHttpListener != null) {
                onHttpListener.onHttpResponseProgress(sb.length());
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public byte[] readInputStreamAsBytes(InputStream inputStream, IWXHttpAdapter.OnHttpListener onHttpListener) throws IOException {
        if (inputStream == null) {
            return null;
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[2048];
        int i = 0;
        while (true) {
            int i2 = inputStream.read(bArr, 0, 2048);
            if (i2 == -1) {
                byteArrayOutputStream.flush();
                return byteArrayOutputStream.toByteArray();
            }
            byteArrayOutputStream.write(bArr, 0, i2);
            i += i2;
            if (onHttpListener != null) {
                onHttpListener.onHttpResponseProgress(i);
            }
        }
    }

    public X509HostnameVerifier getHostnameVerifier(boolean z) {
        return !z ? org.apache.http.conn.ssl.SSLSocketFactory.BROWSER_COMPATIBLE_HOSTNAME_VERIFIER : org.apache.http.conn.ssl.SSLSocketFactory.ALLOW_ALL_HOSTNAME_VERIFIER;
    }

    public OkHttpClient getImageOkHttpClient() {
        OkHttpClient.Builder builder = new OkHttpClient.Builder();
        long j = HttpUrlConnectionNetworkFetcher.HTTP_DEFAULT_TIMEOUT;
        TimeUnit timeUnit = TimeUnit.MILLISECONDS;
        builder.connectTimeout(j, timeUnit).readTimeout(j, timeUnit).writeTimeout(j, timeUnit).callTimeout(j, timeUnit).protocols(Collections.singletonList(Protocol.HTTP_1_1));
        return builder.build();
    }

    /* JADX WARN: Removed duplicated region for block: B:35:0x00e2  */
    /* JADX WARN: Removed duplicated region for block: B:38:0x00fe  */
    /* JADX WARN: Removed duplicated region for block: B:57:0x0165  */
    /* JADX WARN: Removed duplicated region for block: B:63:0x0178  */
    /* JADX WARN: Removed duplicated region for block: B:66:0x018f  */
    /* JADX WARN: Removed duplicated region for block: B:68:0x01a0  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public Request getOKRequest(OkHttpClient.Builder builder, WXRequest wXRequest, IWXHttpAdapter.OnHttpListener onHttpListener) {
        HostnameVerifier hostnameVerifier;
        SSLSocketFactory sSLSocketFactory;
        Map<String, String> map;
        long j = wXRequest.timeoutMs;
        TimeUnit timeUnit = TimeUnit.MILLISECONDS;
        builder.connectTimeout(j, timeUnit).readTimeout(wXRequest.timeoutMs, timeUnit).writeTimeout(wXRequest.timeoutMs, timeUnit).callTimeout(wXRequest.timeoutMs, timeUnit).protocols(Collections.singletonList(Protocol.HTTP_1_1));
        if (wXRequest.isFirstIpv4) {
            builder.dns(new DCOKDns());
        }
        String host = Uri.parse(wXRequest.url).getHost();
        if (wXRequest.tls != null) {
            AndroidTlsConfig androidTlsConfig = new AndroidTlsConfig();
            androidTlsConfig.setKeystore(wXRequest.tls.getString("keystore"));
            androidTlsConfig.setStorePass(wXRequest.tls.getString("storePass"));
            JSONArray jSONArray = wXRequest.tls.getJSONArray("ca");
            androidTlsConfig.setCa(jSONArray != null ? (String[]) jSONArray.toArray(new String[0]) : null);
            sSLSocketFactory = UserCustomTrustManager.getSSLSocketFactory(androidTlsConfig, WXSDKManager.getInstance().getAllInstanceMap().get(wXRequest.instanceId));
        } else {
            HashMap<String, CertDTO> map2 = WXStreamModule.certMap;
            if (map2 == null || !map2.containsKey(host)) {
                if (wXRequest.sslVerify) {
                    try {
                        if (sslSocketFactory == null) {
                            sslSocketFactory = DCloudTrustManager.getSSLSocketFactory();
                        }
                        SSLSocketFactory sSLSocketFactory2 = sslSocketFactory;
                        if (sSLSocketFactory2 != null) {
                            builder.sslSocketFactory(sSLSocketFactory2);
                        }
                    } catch (KeyManagementException e) {
                        e.printStackTrace();
                    } catch (NoSuchAlgorithmException e2) {
                        e2.printStackTrace();
                    }
                    hostnameVerifier = getHostnameVerifier(wXRequest.sslVerify);
                    builder.hostnameVerifier(hostnameVerifier);
                }
                if (mConnectPool == null) {
                    mConnectPool = new ConnectionPool();
                }
                builder.connectionPool(mConnectPool);
                Request.Builder builder2 = new Request.Builder();
                builder2.url(wXRequest.url);
                map = wXRequest.paramMap;
                String str = "application/x-www-form-urlencoded";
                if (map != null) {
                    for (String str2 : map.keySet()) {
                        if (str2.equalsIgnoreCase(NetWork.CONTENT_TYPE)) {
                            str = wXRequest.paramMap.get(str2);
                        }
                        builder2.addHeader(str2, wXRequest.paramMap.get(str2));
                    }
                }
                if (!"POST".equals(wXRequest.method) || "PUT".equals(wXRequest.method) || "PATCH".equals(wXRequest.method) || "DELETE".equals(wXRequest.method)) {
                    if (wXRequest.body != null && onHttpListener != null) {
                        onHttpListener.onHttpUploadProgress(0);
                    }
                    if ("BASE64".equalsIgnoreCase(wXRequest.inputType)) {
                        builder2.method(wXRequest.method, RequestBody.create(MediaType.parse(str), wXRequest.body));
                        if (onHttpListener != null) {
                        }
                    } else {
                        builder2.method(wXRequest.method, RequestBody.createWithBytes(MediaType.parse(str), Base64.decode(wXRequest.body, 2)));
                        if (onHttpListener != null) {
                            onHttpListener.onHttpUploadProgress(100);
                        }
                    }
                } else if ("HEAD".equals(wXRequest.method)) {
                    builder2.head();
                }
                return builder2.build();
            }
            sSLSocketFactory = UserCustomTrustManager.getSSLSocketFactory(WXStreamModule.certMap.get(host), WXSDKManager.getInstance().getAllInstanceMap().get(wXRequest.instanceId));
        }
        builder.sslSocketFactory(sSLSocketFactory);
        hostnameVerifier = OkHostnameVerifier.INSTANCE;
        builder.hostnameVerifier(hostnameVerifier);
        if (mConnectPool == null) {
        }
        builder.connectionPool(mConnectPool);
        Request.Builder builder22 = new Request.Builder();
        builder22.url(wXRequest.url);
        map = wXRequest.paramMap;
        String str3 = "application/x-www-form-urlencoded";
        if (map != null) {
        }
        if ("POST".equals(wXRequest.method)) {
            if (wXRequest.body != null) {
                onHttpListener.onHttpUploadProgress(0);
            }
            if ("BASE64".equalsIgnoreCase(wXRequest.inputType)) {
            }
        }
        return builder22.build();
    }

    @Override // com.taobao.weex.adapter.IWXHttpAdapter
    public void sendRequest(final WXRequest wXRequest, final IWXHttpAdapter.OnHttpListener onHttpListener) {
        if (onHttpListener != null) {
            onHttpListener.onHttpStart();
        }
        execute(new Runnable() { // from class: io.dcloud.feature.weex.adapter.DCWXHttpAdapter.1
            @Override // java.lang.Runnable
            public void run() {
                boolean z;
                WXSDKInstance wXSDKInstance = WXSDKManager.getInstance().getAllInstanceMap().get(wXRequest.instanceId);
                if (wXSDKInstance != null && !wXSDKInstance.isDestroy()) {
                    wXSDKInstance.getApmForInstance().actionNetRequest();
                }
                WXResponse wXResponse = new WXResponse();
                boolean z2 = false;
                try {
                    OkHttpClient.Builder builder = new OkHttpClient.Builder();
                    Response responseExecute = builder.build().newCall(DCWXHttpAdapter.this.getOKRequest(builder, wXRequest, onHttpListener)).execute();
                    Map<String, List<String>> multimap = responseExecute.headers().toMultimap();
                    int iCode = responseExecute.code();
                    wXResponse.statusCode = String.valueOf(iCode);
                    IWXHttpAdapter.OnHttpListener onHttpListener2 = onHttpListener;
                    if (onHttpListener2 != null) {
                        onHttpListener2.onHeadersReceived(iCode, multimap);
                    }
                    if (responseExecute.isSuccessful()) {
                        wXResponse.originalData = DCWXHttpAdapter.this.readInputStreamAsBytes(responseExecute.body().byteStream(), onHttpListener);
                        z = true;
                    } else {
                        wXResponse.errorMsg = DCWXHttpAdapter.this.readInputStream(responseExecute.body().byteStream(), onHttpListener);
                        z = false;
                    }
                    IWXHttpAdapter.OnHttpListener onHttpListener3 = onHttpListener;
                    if (onHttpListener3 != null) {
                        onHttpListener3.onHttpFinish(wXResponse);
                    }
                    z2 = z;
                } catch (Exception e) {
                    e.printStackTrace();
                    wXResponse.statusCode = "-1";
                    wXResponse.errorCode = "-1";
                    wXResponse.errorMsg = e.getMessage();
                    IWXHttpAdapter.OnHttpListener onHttpListener4 = onHttpListener;
                    if (onHttpListener4 != null) {
                        onHttpListener4.onHttpFinish(wXResponse);
                    }
                }
                if (wXSDKInstance == null || wXSDKInstance.isDestroy()) {
                    return;
                }
                wXSDKInstance.getApmForInstance().actionNetResult(z2, null);
            }
        });
    }
}
