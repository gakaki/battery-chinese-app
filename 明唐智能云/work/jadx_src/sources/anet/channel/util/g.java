package anet.channel.util;

import android.util.Base64;
import java.net.InetSocketAddress;
import java.net.Proxy;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
public class g {
    public static g a;
    private final Proxy b;
    private final String c;
    private final String d;

    public static g a() {
        return a;
    }

    public Proxy b() {
        return this.b;
    }

    public g(String str, int i, String str2, String str3) {
        this.b = new Proxy(Proxy.Type.HTTP, new InetSocketAddress(str, i));
        this.c = str2;
        this.d = str3;
    }

    public String c() {
        StringBuilder sb = new StringBuilder(32);
        sb.append(this.c);
        sb.append(":");
        sb.append(this.d);
        String strEncodeToString = Base64.encodeToString(sb.toString().getBytes(), 0);
        StringBuilder sb2 = new StringBuilder(64);
        sb2.append("Basic ");
        sb2.append(strEncodeToString);
        return sb2.toString();
    }
}
