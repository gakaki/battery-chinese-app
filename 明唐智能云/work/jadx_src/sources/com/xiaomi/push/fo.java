package com.xiaomi.push;

import android.os.Build;
import com.xiaomi.push.dx;
import java.io.BufferedOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.nio.ByteBuffer;
import java.util.Locale;
import java.util.TimeZone;
import java.util.zip.Adler32;

/* JADX INFO: loaded from: classes2.dex */
public class fo {
    private int a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private fs f844a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private OutputStream f845a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private byte[] f848a;
    private int b;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    ByteBuffer f846a = ByteBuffer.allocate(2048);

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private ByteBuffer f849b = ByteBuffer.allocate(4);

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Adler32 f847a = new Adler32();

    fo(OutputStream outputStream, fs fsVar) {
        this.f845a = new BufferedOutputStream(outputStream);
        this.f844a = fsVar;
        TimeZone timeZone = TimeZone.getDefault();
        this.a = timeZone.getRawOffset() / 3600000;
        this.b = timeZone.useDaylightTime() ? 1 : 0;
    }

    public int a(fl flVar) {
        int iC = flVar.c();
        if (iC > 32768) {
            com.xiaomi.channel.commonutils.logger.b.m235a("Blob size=" + iC + " should be less than 32768 Drop blob chid=" + flVar.a() + " id=" + flVar.e());
            return 0;
        }
        this.f846a.clear();
        int i = iC + 8 + 4;
        if (i > this.f846a.capacity() || this.f846a.capacity() > 4096) {
            this.f846a = ByteBuffer.allocate(i);
        }
        this.f846a.putShort((short) -15618);
        this.f846a.putShort((short) 5);
        this.f846a.putInt(iC);
        int iPosition = this.f846a.position();
        this.f846a = flVar.mo538a(this.f846a);
        if (!"CONN".equals(flVar.m537a())) {
            if (this.f848a == null) {
                this.f848a = this.f844a.m552a();
            }
            com.xiaomi.push.service.bp.a(this.f848a, this.f846a.array(), true, iPosition, iC);
        }
        this.f847a.reset();
        this.f847a.update(this.f846a.array(), 0, this.f846a.position());
        this.f849b.putInt(0, (int) this.f847a.getValue());
        this.f845a.write(this.f846a.array(), 0, this.f846a.position());
        this.f845a.write(this.f849b.array(), 0, 4);
        this.f845a.flush();
        int iPosition2 = this.f846a.position() + 4;
        com.xiaomi.channel.commonutils.logger.b.c("[Slim] Wrote {cmd=" + flVar.m537a() + ";chid=" + flVar.a() + ";len=" + iPosition2 + "}");
        return iPosition2;
    }

    public void a() {
        dx.e eVar = new dx.e();
        eVar.a(106);
        eVar.a(Build.MODEL);
        eVar.b(v.m895a());
        eVar.c(com.xiaomi.push.service.bv.m855a());
        eVar.b(48);
        eVar.d(this.f844a.b());
        eVar.e(this.f844a.mo570a());
        eVar.f(Locale.getDefault().toString());
        eVar.c(Build.VERSION.SDK_INT);
        byte[] bArrMo567a = this.f844a.mo570a().mo567a();
        if (bArrMo567a != null) {
            eVar.a(dx.b.a(bArrMo567a));
        }
        fl flVar = new fl();
        flVar.a(0);
        flVar.a("CONN", (String) null);
        flVar.a(0L, "xiaomi.com", null);
        flVar.a(eVar.a(), (String) null);
        a(flVar);
        com.xiaomi.channel.commonutils.logger.b.m235a("[slim] open conn: andver=" + Build.VERSION.SDK_INT + " sdk=48 tz=" + this.a + ":" + this.b + " Model=" + Build.MODEL + " os=" + Build.VERSION.INCREMENTAL);
    }

    public void b() throws IOException {
        fl flVar = new fl();
        flVar.a("CLOSE", (String) null);
        a(flVar);
        this.f845a.close();
    }
}
