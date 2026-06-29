package com.xiaomi.push;

import android.text.TextUtils;
import com.mtxny.ibms.constant.URLConstant;
import com.xiaomi.mipush.sdk.Constants;
import com.xiaomi.push.dx;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes2.dex */
public class fl {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    int f831a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private dx.a f832a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    public com.xiaomi.push.service.ao f833a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    String f834a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private short f835a;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private byte[] f836b;
    private static String b = gy.a(5) + Constants.ACCEPT_TIME_SEPARATOR_SERVER;
    private static long a = 0;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static final byte[] f830a = new byte[0];

    public fl() {
        this.f835a = (short) 2;
        this.f836b = f830a;
        this.f834a = null;
        this.f833a = null;
        this.f832a = new dx.a();
        this.f831a = 1;
    }

    fl(dx.a aVar, short s, byte[] bArr) {
        this.f835a = (short) 2;
        this.f836b = f830a;
        this.f834a = null;
        this.f833a = null;
        this.f832a = aVar;
        this.f835a = s;
        this.f836b = bArr;
        this.f831a = 2;
    }

    @Deprecated
    public static fl a(gn gnVar, String str) {
        int i;
        fl flVar = new fl();
        try {
            i = Integer.parseInt(gnVar.k());
        } catch (Exception e) {
            com.xiaomi.channel.commonutils.logger.b.m235a("Blob parse chid err " + e.getMessage());
            i = 1;
        }
        flVar.a(i);
        flVar.a(gnVar.j());
        flVar.c(gnVar.m());
        flVar.b(gnVar.n());
        flVar.a("XMLMSG", (String) null);
        try {
            flVar.a(gnVar.mo575a().getBytes("utf8"), str);
            if (TextUtils.isEmpty(str)) {
                flVar.a((short) 3);
            } else {
                flVar.a((short) 2);
                flVar.a("SECMSG", (String) null);
            }
        } catch (UnsupportedEncodingException e2) {
            com.xiaomi.channel.commonutils.logger.b.m235a("Blob setPayload err： " + e2.getMessage());
        }
        return flVar;
    }

    static fl a(ByteBuffer byteBuffer) throws IOException {
        try {
            ByteBuffer byteBufferSlice = byteBuffer.slice();
            short s = byteBufferSlice.getShort(0);
            short s2 = byteBufferSlice.getShort(2);
            int i = byteBufferSlice.getInt(4);
            dx.a aVar = new dx.a();
            aVar.a(byteBufferSlice.array(), byteBufferSlice.arrayOffset() + 8, (int) s2);
            byte[] bArr = new byte[i];
            byteBufferSlice.position(s2 + 8);
            byteBufferSlice.get(bArr, 0, i);
            return new fl(aVar, s, bArr);
        } catch (Exception e) {
            com.xiaomi.channel.commonutils.logger.b.m235a("read Blob err :" + e.getMessage());
            throw new IOException("Malformed Input");
        }
    }

    public static synchronized String d() {
        StringBuilder sb;
        sb = new StringBuilder();
        sb.append(b);
        long j = a;
        a = 1 + j;
        sb.append(Long.toString(j));
        return sb.toString();
    }

    public int a() {
        return this.f832a.c();
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public String m537a() {
        return this.f832a.m436c();
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    ByteBuffer mo538a(ByteBuffer byteBuffer) {
        if (byteBuffer == null) {
            byteBuffer = ByteBuffer.allocate(c());
        }
        byteBuffer.putShort(this.f835a);
        byteBuffer.putShort((short) this.f832a.a());
        byteBuffer.putInt(this.f836b.length);
        int iPosition = byteBuffer.position();
        this.f832a.a(byteBuffer.array(), byteBuffer.arrayOffset() + iPosition, this.f832a.a());
        byteBuffer.position(iPosition + this.f832a.a());
        byteBuffer.put(this.f836b);
        return byteBuffer;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public short m539a() {
        return this.f835a;
    }

    public void a(int i) {
        this.f832a.a(i);
    }

    public void a(long j, String str, String str2) {
        if (j != 0) {
            this.f832a.a(j);
        }
        if (!TextUtils.isEmpty(str)) {
            this.f832a.a(str);
        }
        if (TextUtils.isEmpty(str2)) {
            return;
        }
        this.f832a.b(str2);
    }

    public void a(String str) {
        this.f832a.e(str);
    }

    public void a(String str, String str2) {
        if (TextUtils.isEmpty(str)) {
            throw new IllegalArgumentException("command should not be empty");
        }
        this.f832a.c(str);
        this.f832a.m431a();
        if (TextUtils.isEmpty(str2)) {
            return;
        }
        this.f832a.d(str2);
    }

    public void a(short s) {
        this.f835a = s;
    }

    public void a(byte[] bArr, String str) {
        if (TextUtils.isEmpty(str)) {
            this.f832a.c(0);
            this.f836b = bArr;
        } else {
            this.f832a.c(1);
            this.f836b = com.xiaomi.push.service.bp.a(com.xiaomi.push.service.bp.a(str, e()), bArr);
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m540a() {
        return this.f832a.j();
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public byte[] m541a() {
        return fm.a(this, this.f836b);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public byte[] m542a(String str) {
        if (this.f832a.e() == 1) {
            return fm.a(this, com.xiaomi.push.service.bp.a(com.xiaomi.push.service.bp.a(str, e()), this.f836b));
        }
        if (this.f832a.e() == 0) {
            return fm.a(this, this.f836b);
        }
        com.xiaomi.channel.commonutils.logger.b.m235a("unknow cipher = " + this.f832a.e());
        return fm.a(this, this.f836b);
    }

    public int b() {
        return this.f832a.f();
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public String m543b() {
        return this.f832a.m438d();
    }

    public void b(int i) {
        com.xiaomi.push.service.ao aoVar = new com.xiaomi.push.service.ao();
        this.f833a = aoVar;
        aoVar.a = i;
    }

    public void b(String str) {
        this.f834a = str;
    }

    public int c() {
        return this.f832a.b() + 8 + this.f836b.length;
    }

    /* JADX INFO: renamed from: c, reason: collision with other method in class */
    public String m544c() {
        return this.f832a.m442f();
    }

    public void c(String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        int iIndexOf = str.indexOf("@");
        try {
            long j = Long.parseLong(str.substring(0, iIndexOf));
            int iIndexOf2 = str.indexOf(URLConstant.sp, iIndexOf);
            String strSubstring = str.substring(iIndexOf + 1, iIndexOf2);
            String strSubstring2 = str.substring(iIndexOf2 + 1);
            this.f832a.a(j);
            this.f832a.a(strSubstring);
            this.f832a.b(strSubstring2);
        } catch (Exception e) {
            com.xiaomi.channel.commonutils.logger.b.m235a("Blob parse user err " + e.getMessage());
        }
    }

    public String e() {
        String strM440e = this.f832a.m440e();
        if ("ID_NOT_AVAILABLE".equals(strM440e)) {
            return null;
        }
        if (this.f832a.g()) {
            return strM440e;
        }
        String strD = d();
        this.f832a.e(strD);
        return strD;
    }

    public String f() {
        return this.f834a;
    }

    public String g() {
        if (!this.f832a.m435b()) {
            return null;
        }
        return Long.toString(this.f832a.m430a()) + "@" + this.f832a.m432a() + URLConstant.sp + this.f832a.m434b();
    }

    public String toString() {
        return "Blob [chid=" + a() + "; Id=" + com.xiaomi.push.service.bd.a(e()) + "; cmd=" + m537a() + "; type=" + ((int) m539a()) + "; from=" + g() + " ]";
    }
}
