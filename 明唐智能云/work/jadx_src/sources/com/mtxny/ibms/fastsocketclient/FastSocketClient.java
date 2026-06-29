package com.mtxny.ibms.fastsocketclient;

import android.os.SystemClock;
import com.heytap.mcssdk.constant.a;
import com.mtxny.ibms.jt808.coding.SocketConfig;
import java.io.DataInputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.net.ConnectException;
import java.net.InetSocketAddress;
import java.net.NoRouteToHostException;
import java.net.Socket;
import java.net.SocketException;
import java.net.SocketTimeoutException;
import java.util.Arrays;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes2.dex */
public class FastSocketClient {
    private static final String TAG = "SocketClient";
    private static FastSocketClient socketClient;
    private DataInputStream dis;
    private OnSocketClientCallBackList onSocketClientCallBackList;
    private OutputStream out;
    private Socket socket;
    private ExecutorService cachedThreadPool = Executors.newCachedThreadPool();
    private boolean neverReconnect = false;

    public static synchronized FastSocketClient getInstance() {
        if (socketClient == null) {
            synchronized (FastSocketClient.class) {
                if (socketClient == null) {
                    socketClient = new FastSocketClient();
                }
            }
        }
        return socketClient;
    }

    public void connect() {
        if (this.socket == null) {
            this.socket = new Socket();
        }
        this.cachedThreadPool.execute(new Runnable() { // from class: com.mtxny.ibms.fastsocketclient.FastSocketClient.1
            @Override // java.lang.Runnable
            public void run() {
                try {
                    FastSocketClient.this.socket.connect(new InetSocketAddress(SocketConfig.IP, Integer.valueOf(SocketConfig.PORT).intValue()), 5000);
                    if (FastSocketClient.this.socket.isConnected()) {
                        FastSocketClient.this.out = FastSocketClient.this.socket.getOutputStream();
                        FastSocketClient.this.dis = new DataInputStream(FastSocketClient.this.socket.getInputStream());
                        if (FastSocketClient.this.onSocketClientCallBackList != null) {
                            FastSocketClient.this.onSocketClientCallBackList.onSocketConnectionSuccess(SocketConfig.IP + ":" + SocketConfig.PORT);
                        }
                        FastSocketClient.this.neverReconnect = false;
                    }
                } catch (IOException e) {
                    e.printStackTrace();
                    if (FastSocketClient.this.onSocketClientCallBackList != null) {
                        FastSocketClient.this.onSocketClientCallBackList.onSocketConnectionFailed(null, e);
                    }
                    if (e instanceof SocketTimeoutException) {
                        SystemClock.sleep(a.r);
                        FastSocketClient.this.connect();
                    } else if (!(e instanceof NoRouteToHostException) && !(e instanceof ConnectException)) {
                        boolean z = e instanceof SocketException;
                    }
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
                while (true) {
                    try {
                        byte[] bArr = new byte[5120];
                        byte[] bArrCopyOfRange = Arrays.copyOfRange(bArr, 0, FastSocketClient.this.dis.read(bArr));
                        if (FastSocketClient.this.onSocketClientCallBackList != null) {
                            FastSocketClient.this.onSocketClientCallBackList.onSocketReadResponse(bArrCopyOfRange);
                        }
                    } catch (Exception e3) {
                        e3.fillInStackTrace();
                    }
                }
            }
        });
    }

    public synchronized void send(final byte[] bArr) {
        if (!isConnected()) {
            if (this.onSocketClientCallBackList != null) {
                this.onSocketClientCallBackList.onSocketDisconnection("未连接", null);
            }
        } else {
            this.cachedThreadPool.execute(new Runnable() { // from class: com.mtxny.ibms.fastsocketclient.FastSocketClient.2
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        if (FastSocketClient.this.out != null) {
                            FastSocketClient.this.out.write(bArr);
                            FastSocketClient.this.out.flush();
                            if (FastSocketClient.this.onSocketClientCallBackList != null) {
                                FastSocketClient.this.onSocketClientCallBackList.onSocketWriteResponse(bArr);
                            }
                        }
                    } catch (Exception e) {
                        if (!FastSocketClient.this.neverReconnect) {
                            FastSocketClient.this.connect();
                        }
                        if (FastSocketClient.this.onSocketClientCallBackList != null) {
                            FastSocketClient.this.onSocketClientCallBackList.onSocketDisconnection("", e);
                        }
                        e.printStackTrace();
                    }
                }
            });
        }
    }

    public void close() {
        if (this.socket != null) {
            this.cachedThreadPool.execute(new Runnable() { // from class: com.mtxny.ibms.fastsocketclient.FastSocketClient.3
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        FastSocketClient.this.socket.close();
                        FastSocketClient.this.dis.close();
                        FastSocketClient.this.out.close();
                        if (FastSocketClient.this.onSocketClientCallBackList != null) {
                            FastSocketClient.this.onSocketClientCallBackList.onSocketDisconnection("主动断开连接", null);
                        }
                        FastSocketClient.this.neverReconnect = true;
                        FastSocketClient.this.socket = null;
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
            });
        }
    }

    public boolean isConnected() {
        Socket socket = this.socket;
        if (socket == null) {
            return false;
        }
        return socket.isConnected();
    }

    public void setOnSocketClientCallBackList(OnSocketClientCallBackList onSocketClientCallBackList) {
        this.onSocketClientCallBackList = onSocketClientCallBackList;
    }
}
