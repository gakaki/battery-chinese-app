package io.dcloud.feature.weex.adapter;

import android.os.Build;
import android.text.TextUtils;
import android.util.Base64;
import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import com.taobao.weex.appfram.websocket.IWebSocketAdapter;
import com.taobao.weex.appfram.websocket.WebSocketCloseCodes;
import io.dcloud.common.adapter.util.DCloudTrustManager;
import io.dcloud.common.util.ThrottleUtil;
import java.io.EOFException;
import java.security.KeyManagementException;
import java.security.NoSuchAlgorithmException;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import javax.net.ssl.SSLSocketFactory;
import p025dc.squareup.okhttp3.ConnectionPool;
import p025dc.squareup.okhttp3.ConnectionSpec;
import p025dc.squareup.okhttp3.Headers;
import p025dc.squareup.okhttp3.OkHttpClient;
import p025dc.squareup.okhttp3.Request;
import p025dc.squareup.okhttp3.Response;
import p025dc.squareup.okhttp3.WebSocket;
import p025dc.squareup.okhttp3.WebSocketListener;
import p025dc.squareup.okio.ByteString;

/* JADX INFO: loaded from: classes2.dex */
public class DefaultWebSocketAdapter implements IWebSocketAdapter {
    private static ConnectionPool mConnectPool;
    private IWebSocketAdapter.EventListener eventListener;
    private ThrottleUtil throttleUtil = null;

    /* JADX INFO: renamed from: ws */
    private WebSocket f6250ws;

    private void reportError(String str) {
        IWebSocketAdapter.EventListener eventListener = this.eventListener;
        if (eventListener != null) {
            eventListener.onError(str);
        }
    }

    @Override // com.taobao.weex.appfram.websocket.IWebSocketAdapter
    public void close(int i, String str) {
        WebSocket webSocket = this.f6250ws;
        if (webSocket != null) {
            try {
                webSocket.close(i, str);
            } catch (Exception e) {
                e.printStackTrace();
                reportError(e.getMessage());
            }
        }
    }

    @Override // com.taobao.weex.appfram.websocket.IWebSocketAdapter
    public void connect(String str, String str2, IWebSocketAdapter.EventListener eventListener) {
        SSLSocketFactory sSLSocketFactory;
        this.eventListener = eventListener;
        OkHttpClient.Builder builder = new OkHttpClient.Builder();
        try {
            if (Build.VERSION.SDK_INT < 21) {
                sSLSocketFactory = DCloudTrustManager.getSSLSocketFactory("TLSv1.2");
                if (sSLSocketFactory != null) {
                    builder.connectionSpecs(Arrays.asList(ConnectionSpec.MODERN_TLS, ConnectionSpec.COMPATIBLE_TLS, ConnectionSpec.CLEARTEXT));
                }
            } else {
                sSLSocketFactory = DCloudTrustManager.getSSLSocketFactory();
            }
            if (sSLSocketFactory != null) {
                builder.sslSocketFactory(sSLSocketFactory);
            }
        } catch (KeyManagementException e) {
            e.printStackTrace();
        } catch (NoSuchAlgorithmException e2) {
            e2.printStackTrace();
        }
        TimeUnit timeUnit = TimeUnit.HOURS;
        builder.readTimeout(24L, timeUnit);
        builder.writeTimeout(24L, timeUnit);
        builder.hostnameVerifier(DCloudTrustManager.getHostnameVerifier(false));
        Request.Builder builder2 = new Request.Builder();
        if (!TextUtils.isEmpty(str2)) {
            builder2.addHeader(IWebSocketAdapter.HEADER_SEC_WEBSOCKET_PROTOCOL, str2);
        }
        builder2.addHeader("Origin", "http://localhost");
        builder2.url(str);
        builder.build().newWebSocket(builder2.build(), new WebSocketListener() { // from class: io.dcloud.feature.weex.adapter.DefaultWebSocketAdapter.1
            @Override // p025dc.squareup.okhttp3.WebSocketListener
            public void onClosed(WebSocket webSocket, final int i, final String str3) {
                super.onClosed(webSocket, i, str3);
                if (DefaultWebSocketAdapter.this.throttleUtil == null) {
                    DefaultWebSocketAdapter.this.throttleUtil = new ThrottleUtil();
                }
                DefaultWebSocketAdapter.this.throttleUtil.throttlePost(new Runnable() { // from class: io.dcloud.feature.weex.adapter.DefaultWebSocketAdapter.1.2
                    @Override // java.lang.Runnable
                    public void run() {
                        DefaultWebSocketAdapter.this.eventListener.onClose(i, str3, true);
                    }
                }, 10L);
            }

            @Override // p025dc.squareup.okhttp3.WebSocketListener
            public void onClosing(WebSocket webSocket, final int i, final String str3) {
                super.onClosing(webSocket, i, str3);
                if (DefaultWebSocketAdapter.this.throttleUtil == null) {
                    DefaultWebSocketAdapter.this.throttleUtil = new ThrottleUtil();
                }
                DefaultWebSocketAdapter.this.throttleUtil.throttlePost(new Runnable() { // from class: io.dcloud.feature.weex.adapter.DefaultWebSocketAdapter.1.1
                    @Override // java.lang.Runnable
                    public void run() {
                        DefaultWebSocketAdapter.this.eventListener.onClose(i, str3, true);
                    }
                }, 10L);
            }

            @Override // p025dc.squareup.okhttp3.WebSocketListener
            public void onFailure(WebSocket webSocket, Throwable th, Response response) {
                super.onFailure(webSocket, th, response);
                if (!(th instanceof EOFException)) {
                    DefaultWebSocketAdapter.this.eventListener.onError(th.getMessage());
                    return;
                }
                IWebSocketAdapter.EventListener eventListener2 = DefaultWebSocketAdapter.this.eventListener;
                WebSocketCloseCodes webSocketCloseCodes = WebSocketCloseCodes.CLOSE_NORMAL;
                eventListener2.onClose(webSocketCloseCodes.getCode(), webSocketCloseCodes.name(), true);
            }

            @Override // p025dc.squareup.okhttp3.WebSocketListener
            public void onMessage(WebSocket webSocket, ByteString byteString) {
                super.onMessage(webSocket, byteString);
                String strEncodeToString = Base64.encodeToString(byteString.toByteArray(), 2);
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("@type", (Object) "binary");
                jSONObject.put("base64", (Object) strEncodeToString);
                DefaultWebSocketAdapter.this.eventListener.onMessage(jSONObject.toJSONString());
            }

            @Override // p025dc.squareup.okhttp3.WebSocketListener
            public void onMessage(WebSocket webSocket, String str3) {
                super.onMessage(webSocket, str3);
                DefaultWebSocketAdapter.this.eventListener.onMessage(str3);
            }

            @Override // p025dc.squareup.okhttp3.WebSocketListener
            public void onOpen(WebSocket webSocket, Response response) {
                super.onOpen(webSocket, response);
                DefaultWebSocketAdapter.this.f6250ws = webSocket;
                DefaultWebSocketAdapter.this.eventListener.onOpen();
                Headers headers = response.headers();
                HashMap map = new HashMap();
                for (String str3 : headers.names()) {
                    map.put(str3, headers.values(str3).toString());
                }
            }
        });
    }

    @Override // com.taobao.weex.appfram.websocket.IWebSocketAdapter
    public void connect(String str, String str2, String str3, IWebSocketAdapter.EventListener eventListener) {
        Map map;
        SSLSocketFactory sSLSocketFactory;
        this.eventListener = eventListener;
        OkHttpClient.Builder builder = new OkHttpClient.Builder();
        boolean z = false;
        try {
            if (Build.VERSION.SDK_INT < 21) {
                sSLSocketFactory = DCloudTrustManager.getSSLSocketFactory("TLSv1.2");
                if (sSLSocketFactory != null) {
                    builder.connectionSpecs(Arrays.asList(ConnectionSpec.MODERN_TLS, ConnectionSpec.COMPATIBLE_TLS, ConnectionSpec.CLEARTEXT));
                }
            } else {
                sSLSocketFactory = DCloudTrustManager.getSSLSocketFactory();
            }
            if (sSLSocketFactory != null) {
                builder.sslSocketFactory(sSLSocketFactory);
            }
        } catch (KeyManagementException e) {
            e.printStackTrace();
        } catch (NoSuchAlgorithmException e2) {
            e2.printStackTrace();
        }
        TimeUnit timeUnit = TimeUnit.HOURS;
        builder.readTimeout(24L, timeUnit);
        builder.writeTimeout(24L, timeUnit);
        if (mConnectPool == null) {
            mConnectPool = new ConnectionPool();
        }
        builder.connectionPool(mConnectPool);
        builder.hostnameVerifier(DCloudTrustManager.getHostnameVerifier(false));
        Request.Builder builder2 = new Request.Builder();
        if (!TextUtils.isEmpty(str2)) {
            builder2.addHeader(IWebSocketAdapter.HEADER_SEC_WEBSOCKET_PROTOCOL, str2);
        }
        try {
        } catch (Exception e3) {
            e3.printStackTrace();
        }
        if (!TextUtils.isEmpty(str3) && (map = (Map) JSON.parse(str3)) != null) {
            for (Map.Entry entry : map.entrySet()) {
                String str4 = (String) entry.getKey();
                String str5 = (String) entry.getValue();
                if ("Origin".equals(str4)) {
                    z = true;
                }
                if (!TextUtils.isEmpty(str4)) {
                    builder2.addHeader(str4, str5);
                }
            }
            if (!z) {
            }
            builder2.url(str);
            builder.build().newWebSocket(builder2.build(), new WebSocketListener() { // from class: io.dcloud.feature.weex.adapter.DefaultWebSocketAdapter.2
                @Override // p025dc.squareup.okhttp3.WebSocketListener
                public void onClosed(WebSocket webSocket, final int i, final String str6) {
                    super.onClosed(webSocket, i, str6);
                    if (DefaultWebSocketAdapter.this.throttleUtil == null) {
                        DefaultWebSocketAdapter.this.throttleUtil = new ThrottleUtil();
                    }
                    DefaultWebSocketAdapter.this.throttleUtil.throttlePost(new Runnable() { // from class: io.dcloud.feature.weex.adapter.DefaultWebSocketAdapter.2.2
                        @Override // java.lang.Runnable
                        public void run() {
                            DefaultWebSocketAdapter.this.eventListener.onClose(i, str6, true);
                        }
                    }, 10L);
                }

                @Override // p025dc.squareup.okhttp3.WebSocketListener
                public void onClosing(WebSocket webSocket, final int i, final String str6) {
                    super.onClosing(webSocket, i, str6);
                    if (DefaultWebSocketAdapter.this.throttleUtil == null) {
                        DefaultWebSocketAdapter.this.throttleUtil = new ThrottleUtil();
                    }
                    DefaultWebSocketAdapter.this.throttleUtil.throttlePost(new Runnable() { // from class: io.dcloud.feature.weex.adapter.DefaultWebSocketAdapter.2.1
                        @Override // java.lang.Runnable
                        public void run() {
                            DefaultWebSocketAdapter.this.eventListener.onClose(i, str6, true);
                        }
                    }, 10L);
                }

                @Override // p025dc.squareup.okhttp3.WebSocketListener
                public void onFailure(WebSocket webSocket, Throwable th, Response response) {
                    super.onFailure(webSocket, th, response);
                    if (!(th instanceof EOFException)) {
                        DefaultWebSocketAdapter.this.eventListener.onError(th.getMessage());
                        return;
                    }
                    IWebSocketAdapter.EventListener eventListener2 = DefaultWebSocketAdapter.this.eventListener;
                    WebSocketCloseCodes webSocketCloseCodes = WebSocketCloseCodes.CLOSE_NORMAL;
                    eventListener2.onClose(webSocketCloseCodes.getCode(), webSocketCloseCodes.name(), true);
                }

                @Override // p025dc.squareup.okhttp3.WebSocketListener
                public void onMessage(WebSocket webSocket, ByteString byteString) {
                    super.onMessage(webSocket, byteString);
                    String strEncodeToString = Base64.encodeToString(byteString.toByteArray(), 2);
                    JSONObject jSONObject = new JSONObject();
                    jSONObject.put("@type", (Object) "binary");
                    jSONObject.put("base64", (Object) strEncodeToString);
                    DefaultWebSocketAdapter.this.eventListener.onMessage(jSONObject.toJSONString());
                }

                @Override // p025dc.squareup.okhttp3.WebSocketListener
                public void onMessage(WebSocket webSocket, String str6) {
                    super.onMessage(webSocket, str6);
                    DefaultWebSocketAdapter.this.eventListener.onMessage(str6);
                }

                @Override // p025dc.squareup.okhttp3.WebSocketListener
                public void onOpen(WebSocket webSocket, Response response) {
                    super.onOpen(webSocket, response);
                    DefaultWebSocketAdapter.this.f6250ws = webSocket;
                    DefaultWebSocketAdapter.this.eventListener.onOpen();
                    Headers headers = response.headers();
                    HashMap map2 = new HashMap();
                    for (String str6 : headers.names()) {
                        map2.put(str6, headers.values(str6).toString());
                    }
                }
            });
        }
        builder2.addHeader("Origin", "http://localhost");
        builder2.url(str);
        builder.build().newWebSocket(builder2.build(), new WebSocketListener() { // from class: io.dcloud.feature.weex.adapter.DefaultWebSocketAdapter.2
            @Override // p025dc.squareup.okhttp3.WebSocketListener
            public void onClosed(WebSocket webSocket, final int i, final String str6) {
                super.onClosed(webSocket, i, str6);
                if (DefaultWebSocketAdapter.this.throttleUtil == null) {
                    DefaultWebSocketAdapter.this.throttleUtil = new ThrottleUtil();
                }
                DefaultWebSocketAdapter.this.throttleUtil.throttlePost(new Runnable() { // from class: io.dcloud.feature.weex.adapter.DefaultWebSocketAdapter.2.2
                    @Override // java.lang.Runnable
                    public void run() {
                        DefaultWebSocketAdapter.this.eventListener.onClose(i, str6, true);
                    }
                }, 10L);
            }

            @Override // p025dc.squareup.okhttp3.WebSocketListener
            public void onClosing(WebSocket webSocket, final int i, final String str6) {
                super.onClosing(webSocket, i, str6);
                if (DefaultWebSocketAdapter.this.throttleUtil == null) {
                    DefaultWebSocketAdapter.this.throttleUtil = new ThrottleUtil();
                }
                DefaultWebSocketAdapter.this.throttleUtil.throttlePost(new Runnable() { // from class: io.dcloud.feature.weex.adapter.DefaultWebSocketAdapter.2.1
                    @Override // java.lang.Runnable
                    public void run() {
                        DefaultWebSocketAdapter.this.eventListener.onClose(i, str6, true);
                    }
                }, 10L);
            }

            @Override // p025dc.squareup.okhttp3.WebSocketListener
            public void onFailure(WebSocket webSocket, Throwable th, Response response) {
                super.onFailure(webSocket, th, response);
                if (!(th instanceof EOFException)) {
                    DefaultWebSocketAdapter.this.eventListener.onError(th.getMessage());
                    return;
                }
                IWebSocketAdapter.EventListener eventListener2 = DefaultWebSocketAdapter.this.eventListener;
                WebSocketCloseCodes webSocketCloseCodes = WebSocketCloseCodes.CLOSE_NORMAL;
                eventListener2.onClose(webSocketCloseCodes.getCode(), webSocketCloseCodes.name(), true);
            }

            @Override // p025dc.squareup.okhttp3.WebSocketListener
            public void onMessage(WebSocket webSocket, ByteString byteString) {
                super.onMessage(webSocket, byteString);
                String strEncodeToString = Base64.encodeToString(byteString.toByteArray(), 2);
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("@type", (Object) "binary");
                jSONObject.put("base64", (Object) strEncodeToString);
                DefaultWebSocketAdapter.this.eventListener.onMessage(jSONObject.toJSONString());
            }

            @Override // p025dc.squareup.okhttp3.WebSocketListener
            public void onMessage(WebSocket webSocket, String str6) {
                super.onMessage(webSocket, str6);
                DefaultWebSocketAdapter.this.eventListener.onMessage(str6);
            }

            @Override // p025dc.squareup.okhttp3.WebSocketListener
            public void onOpen(WebSocket webSocket, Response response) {
                super.onOpen(webSocket, response);
                DefaultWebSocketAdapter.this.f6250ws = webSocket;
                DefaultWebSocketAdapter.this.eventListener.onOpen();
                Headers headers = response.headers();
                HashMap map2 = new HashMap();
                for (String str6 : headers.names()) {
                    map2.put(str6, headers.values(str6).toString());
                }
            }
        });
    }

    @Override // com.taobao.weex.appfram.websocket.IWebSocketAdapter
    public void destroy() {
        WebSocket webSocket = this.f6250ws;
        if (webSocket != null) {
            try {
                WebSocketCloseCodes webSocketCloseCodes = WebSocketCloseCodes.CLOSE_GOING_AWAY;
                webSocket.close(webSocketCloseCodes.getCode(), webSocketCloseCodes.name());
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    public void send(JSONObject jSONObject) {
        String message;
        byte[] bArrDecode;
        if (this.f6250ws != null) {
            try {
                String string = jSONObject.getString("@type");
                if (string == null || !string.equals("binary") || !jSONObject.containsKey("base64") || (bArrDecode = Base64.decode(jSONObject.getString("base64"), 0)) == null) {
                    reportError("some error occur");
                } else {
                    this.f6250ws.send(ByteString.m5064of(bArrDecode));
                }
                return;
            } catch (Exception e) {
                message = e.getMessage();
            }
        } else {
            message = "WebSocket is not ready";
        }
        reportError(message);
    }

    @Override // com.taobao.weex.appfram.websocket.IWebSocketAdapter
    public void send(String str) {
        String message;
        try {
            JSONObject object = JSON.parseObject(str);
            String string = object.getString("@type");
            if (string != null && string.equals("binary") && object.containsKey("base64")) {
                send(object);
                return;
            }
        } catch (Exception unused) {
        }
        WebSocket webSocket = this.f6250ws;
        if (webSocket != null) {
            try {
                webSocket.send(str);
                return;
            } catch (Exception e) {
                e.printStackTrace();
                message = e.getMessage();
            }
        } else {
            message = "WebSocket is not ready";
        }
        reportError(message);
    }
}
