package com.amap.api.col.p1093sl;

import android.content.Context;
import android.net.SSLSessionCache;
import android.os.Build;
import com.amap.api.col.p1093sl.C0717ii;
import java.io.IOException;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.net.InetAddress;
import java.net.Socket;
import java.net.UnknownHostException;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLSessionContext;
import javax.net.ssl.SSLSocket;
import javax.net.ssl.SSLSocketFactory;

/* JADX INFO: renamed from: com.amap.api.col.3sl.la */
/* JADX INFO: compiled from: MySSLSocketFactory.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0790la extends SSLSocketFactory {

    /* JADX INFO: renamed from: a */
    private SSLSocketFactory f2147a;

    /* JADX INFO: renamed from: b */
    private Context f2148b;

    /* JADX INFO: renamed from: c */
    private SSLContext f2149c;

    public C0790la(Context context, SSLContext sSLContext) {
        if (context != null) {
            try {
                this.f2148b = context.getApplicationContext();
            } catch (Throwable th) {
                try {
                    C0759jx.m2895c(th, "myssl", "<init>");
                    try {
                        if (this.f2149c == null) {
                            this.f2149c = SSLContext.getDefault();
                        }
                    } catch (Throwable th2) {
                        C0759jx.m2895c(th2, "myssl", "<init2>");
                    }
                    try {
                        if (this.f2147a == null) {
                            this.f2147a = (SSLSocketFactory) SSLSocketFactory.getDefault();
                            return;
                        }
                        return;
                    } catch (Throwable th3) {
                        C0759jx.m2895c(th3, "myssl", "<init3>");
                        return;
                    }
                } catch (Throwable th4) {
                    try {
                        if (this.f2149c == null) {
                            this.f2149c = SSLContext.getDefault();
                        }
                    } catch (Throwable th5) {
                        C0759jx.m2895c(th5, "myssl", "<init2>");
                    }
                    try {
                        if (this.f2147a == null) {
                            this.f2147a = (SSLSocketFactory) SSLSocketFactory.getDefault();
                            throw th4;
                        }
                        throw th4;
                    } catch (Throwable th6) {
                        C0759jx.m2895c(th6, "myssl", "<init3>");
                        throw th4;
                    }
                }
            }
        }
        this.f2149c = sSLContext;
        if (sSLContext != null) {
            this.f2147a = sSLContext.getSocketFactory();
        }
        try {
            if (this.f2149c == null) {
                this.f2149c = SSLContext.getDefault();
            }
        } catch (Throwable th7) {
            C0759jx.m2895c(th7, "myssl", "<init2>");
        }
        try {
            if (this.f2147a == null) {
                this.f2147a = (SSLSocketFactory) SSLSocketFactory.getDefault();
            }
        } catch (Throwable th8) {
            C0759jx.m2895c(th8, "myssl", "<init3>");
        }
    }

    @Override // javax.net.ssl.SSLSocketFactory
    public final String[] getDefaultCipherSuites() {
        try {
            SSLSocketFactory sSLSocketFactory = this.f2147a;
            if (sSLSocketFactory != null) {
                return sSLSocketFactory.getDefaultCipherSuites();
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "myssl", "gdcs");
        }
        return new String[0];
    }

    @Override // javax.net.ssl.SSLSocketFactory
    public final String[] getSupportedCipherSuites() {
        try {
            SSLSocketFactory sSLSocketFactory = this.f2147a;
            if (sSLSocketFactory != null) {
                return sSLSocketFactory.getSupportedCipherSuites();
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "myssl", "gscs");
        }
        return new String[0];
    }

    @Override // javax.net.SocketFactory
    public final Socket createSocket() throws IOException {
        boolean z;
        IOException iOException;
        try {
            SSLSocketFactory sSLSocketFactory = this.f2147a;
            if (sSLSocketFactory == null) {
                return null;
            }
            Socket socketM3158a = m3158a(sSLSocketFactory.createSocket());
            m3160b(socketM3158a);
            return socketM3158a;
        } finally {
            if (!z) {
            }
        }
    }

    @Override // javax.net.ssl.SSLSocketFactory
    public final Socket createSocket(Socket socket, String str, int i, boolean z) throws IOException {
        boolean z2;
        IOException iOException;
        try {
            SSLSocketFactory sSLSocketFactory = this.f2147a;
            if (sSLSocketFactory == null) {
                return null;
            }
            Socket socketM3158a = m3158a(sSLSocketFactory.createSocket(socket, str, i, z));
            m3160b(socketM3158a);
            return socketM3158a;
        } finally {
            if (!z2) {
            }
        }
    }

    @Override // javax.net.SocketFactory
    public final Socket createSocket(String str, int i) throws IOException {
        try {
            SSLSocketFactory sSLSocketFactory = this.f2147a;
            if (sSLSocketFactory == null) {
                return null;
            }
            Socket socketM3158a = m3158a(sSLSocketFactory.createSocket(str, i));
            m3160b(socketM3158a);
            return socketM3158a;
        } catch (Throwable th) {
            C0759jx.m2895c(th, "myssl", "cs3");
            if (th instanceof UnknownHostException) {
                throw th;
            }
            if (th instanceof IOException) {
                throw th;
            }
            return null;
        }
    }

    @Override // javax.net.SocketFactory
    public final Socket createSocket(String str, int i, InetAddress inetAddress, int i2) throws IOException {
        try {
            SSLSocketFactory sSLSocketFactory = this.f2147a;
            if (sSLSocketFactory == null) {
                return null;
            }
            Socket socketM3158a = m3158a(sSLSocketFactory.createSocket(str, i, inetAddress, i2));
            m3160b(socketM3158a);
            return socketM3158a;
        } catch (Throwable th) {
            C0759jx.m2895c(th, "myssl", "cs4");
            if (th instanceof UnknownHostException) {
                throw th;
            }
            if (th instanceof IOException) {
                throw th;
            }
            return null;
        }
    }

    @Override // javax.net.SocketFactory
    public final Socket createSocket(InetAddress inetAddress, int i) throws IOException {
        boolean z;
        IOException iOException;
        try {
            SSLSocketFactory sSLSocketFactory = this.f2147a;
            if (sSLSocketFactory == null) {
                return null;
            }
            Socket socketM3158a = m3158a(sSLSocketFactory.createSocket(inetAddress, i));
            m3160b(socketM3158a);
            return socketM3158a;
        } finally {
            if (!z) {
            }
        }
    }

    @Override // javax.net.SocketFactory
    public final Socket createSocket(InetAddress inetAddress, int i, InetAddress inetAddress2, int i2) throws IOException {
        boolean z;
        IOException iOException;
        try {
            SSLSocketFactory sSLSocketFactory = this.f2147a;
            if (sSLSocketFactory == null) {
                return null;
            }
            Socket socketM3158a = m3158a(sSLSocketFactory.createSocket(inetAddress, i, inetAddress2, i2));
            m3160b(socketM3158a);
            return socketM3158a;
        } finally {
            if (!z) {
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private static Socket m3158a(Socket socket) {
        try {
            if (Build.VERSION.SDK_INT >= 21 && C0717ii.f.f1531b && (socket instanceof SSLSocket)) {
                ((SSLSocket) socket).setEnabledProtocols(new String[]{"TLSv1.2"});
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "myssl", "stlv2");
        }
        return socket;
    }

    /* JADX INFO: renamed from: b */
    private static void m3160b(Socket socket) {
        int i;
        if (C0717ii.f.f1532c && C0717ii.f.f1534e && (socket instanceof SSLSocket)) {
            if (C0717ii.f.f1535f > C0717ii.f.f1533d) {
                i = C0717ii.f.f1533d;
            } else {
                i = C0717ii.f.f1535f;
            }
            if (i <= 17 || Build.VERSION.SDK_INT <= i) {
                try {
                    socket.getClass().getMethod(C0729iu.m2670c("Cc2V0VXNlU2Vzc2lvblRpY2tldHM"), Boolean.TYPE).invoke(socket, Boolean.TRUE);
                } catch (Throwable th) {
                    C0759jx.m2895c(th, "myssl", "sust");
                }
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m3161a() {
        if (!C0717ii.f.f1532c || this.f2148b == null || this.f2149c == null) {
            return;
        }
        int i = C0717ii.f.f1533d;
        if (i <= 17 || Build.VERSION.SDK_INT <= i) {
            SSLSessionCache sSLSessionCache = new SSLSessionCache(this.f2148b);
            if (Build.VERSION.SDK_INT <= 20 || Build.VERSION.SDK_INT >= 28) {
                m3159a(sSLSessionCache);
                return;
            }
            try {
                sSLSessionCache.getClass().getMethod(C0729iu.m2670c("MaW5zdGFsbA"), SSLSessionCache.class, SSLContext.class).invoke(sSLSessionCache, sSLSessionCache, this.f2149c);
            } catch (Throwable th) {
                C0759jx.m2895c(th, "myssl", "isc1");
                m3159a(sSLSessionCache);
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private void m3159a(SSLSessionCache sSLSessionCache) {
        SSLContext sSLContext = this.f2149c;
        if (sSLContext == null) {
            return;
        }
        try {
            SSLSessionContext clientSessionContext = sSLContext.getClientSessionContext();
            Field declaredField = sSLSessionCache.getClass().getDeclaredField(C0729iu.m2670c("UbVNlc3Npb25DYWNoZQ"));
            declaredField.setAccessible(true);
            Object obj = declaredField.get(sSLSessionCache);
            Method[] methods = clientSessionContext.getClass().getMethods();
            String strM2670c = C0729iu.m2670c("Yc2V0UGVyc2lzdGVudENhY2hl");
            for (Method method : methods) {
                if (method.getName().equals(strM2670c)) {
                    method.invoke(clientSessionContext, obj);
                    return;
                }
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "myssl", "isc2");
        }
    }
}
