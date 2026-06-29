package com.xiaomi.push;

import android.content.Context;
import android.text.TextUtils;
import com.xiaomi.push.dx;
import java.io.BufferedInputStream;
import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.util.zip.Adler32;

/* JADX INFO: loaded from: classes2.dex */
class fn {
    private Context a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private fs f838a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private InputStream f839a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private volatile boolean f842a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private byte[] f843a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private ByteBuffer f840a = ByteBuffer.allocate(2048);
    private ByteBuffer b = ByteBuffer.allocate(4);

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Adler32 f841a = new Adler32();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private fq f837a = new fq();

    fn(InputStream inputStream, fs fsVar, Context context) {
        this.f839a = new BufferedInputStream(inputStream);
        this.f838a = fsVar;
        this.a = context;
    }

    /* JADX WARN: Removed duplicated region for block: B:19:0x00be  */
    /* JADX WARN: Removed duplicated region for block: B:24:0x00cf  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private java.nio.ByteBuffer a() throws java.io.IOException {
        /*
            Method dump skipped, instruction units count: 266
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xiaomi.push.fn.a():java.nio.ByteBuffer");
    }

    private void a(ByteBuffer byteBuffer, int i) throws IOException {
        int iPosition = byteBuffer.position();
        do {
            int i2 = this.f839a.read(byteBuffer.array(), iPosition, i);
            if (i2 == -1) {
                throw new EOFException();
            }
            i -= i2;
            iPosition += i2;
        } while (i > 0);
        byteBuffer.position(iPosition);
    }

    private void c() throws IOException {
        String string;
        StringBuilder sb;
        boolean z = false;
        this.f842a = false;
        fl flVarM545a = m545a();
        if ("CONN".equals(flVarM545a.m537a())) {
            dx.f fVarA = dx.f.a(flVarM545a.m541a());
            if (fVarA.m476a()) {
                this.f838a.a(fVarA.m475a());
                z = true;
            }
            if (fVarA.c()) {
                dx.b bVarM474a = fVarA.m474a();
                fl flVar = new fl();
                flVar.a("SYNC", "CONF");
                flVar.a(bVarM474a.a(), (String) null);
                this.f838a.a(flVar);
            }
            com.xiaomi.channel.commonutils.logger.b.m235a("[Slim] CONN: host = " + fVarA.m477b());
        }
        if (!z) {
            com.xiaomi.channel.commonutils.logger.b.m235a("[Slim] Invalid CONN");
            throw new IOException("Invalid Connection");
        }
        this.f843a = this.f838a.m552a();
        while (!this.f842a) {
            fl flVarM545a2 = m545a();
            this.f838a.c();
            short sM539a = flVarM545a2.m539a();
            if (sM539a != 1) {
                if (sM539a != 2) {
                    if (sM539a != 3) {
                        string = "[Slim] unknow blob type " + ((int) flVarM545a2.m539a());
                    } else {
                        try {
                            this.f838a.b(this.f837a.a(flVarM545a2.m541a(), this.f838a));
                        } catch (Exception e) {
                            e = e;
                            sb = new StringBuilder();
                            sb.append("[Slim] Parse packet from Blob chid=");
                            sb.append(flVarM545a2.a());
                            sb.append("; Id=");
                            sb.append(flVarM545a2.e());
                            sb.append(" failure:");
                            sb.append(e.getMessage());
                            string = sb.toString();
                            com.xiaomi.channel.commonutils.logger.b.m235a(string);
                        }
                    }
                } else if ("SECMSG".equals(flVarM545a2.m537a()) && ((flVarM545a2.a() == 2 || flVarM545a2.a() == 3) && TextUtils.isEmpty(flVarM545a2.m543b()))) {
                    try {
                        this.f838a.b(this.f837a.a(flVarM545a2.m542a(com.xiaomi.push.service.bg.a().a(Integer.valueOf(flVarM545a2.a()).toString(), flVarM545a2.g()).h), this.f838a));
                    } catch (Exception e2) {
                        e = e2;
                        sb = new StringBuilder();
                        sb.append("[Slim] Parse packet from Blob chid=");
                        sb.append(flVarM545a2.a());
                        sb.append("; Id=");
                        sb.append(flVarM545a2.e());
                        sb.append(" failure:");
                        sb.append(e.getMessage());
                        string = sb.toString();
                        com.xiaomi.channel.commonutils.logger.b.m235a(string);
                    }
                } else if (flVarM545a2.a() == 10) {
                    flVarM545a2.b(10);
                    flVarM545a2.f833a.f1362a = w.a(this.a);
                    flVarM545a2.f833a.f1364b = bj.e(this.a);
                    flVarM545a2.f833a.f1361a = System.currentTimeMillis();
                    com.xiaomi.channel.commonutils.logger.b.c("rcv blob from chid 10");
                }
                com.xiaomi.channel.commonutils.logger.b.m235a(string);
            }
            this.f838a.a(flVarM545a2);
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    fl m545a() throws IOException {
        int iPosition;
        ByteBuffer byteBufferA;
        try {
            byteBufferA = a();
            iPosition = byteBufferA.position();
        } catch (IOException e) {
            e = e;
            iPosition = 0;
        }
        try {
            byteBufferA.flip();
            byteBufferA.position(8);
            fl frVar = iPosition == 8 ? new fr() : fl.a(byteBufferA.slice());
            com.xiaomi.channel.commonutils.logger.b.c("[Slim] Read {cmd=" + frVar.m537a() + ";chid=" + frVar.a() + ";len=" + iPosition + "}");
            return frVar;
        } catch (IOException e2) {
            e = e2;
            if (iPosition == 0) {
                iPosition = this.f840a.position();
            }
            StringBuilder sb = new StringBuilder();
            sb.append("[Slim] read Blob [");
            byte[] bArrArray = this.f840a.array();
            if (iPosition > 128) {
                iPosition = 128;
            }
            sb.append(ai.a(bArrArray, 0, iPosition));
            sb.append("] Err:");
            sb.append(e.getMessage());
            com.xiaomi.channel.commonutils.logger.b.m235a(sb.toString());
            throw e;
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    void m546a() throws IOException {
        try {
            c();
        } catch (IOException e) {
            if (!this.f842a) {
                throw e;
            }
        }
    }

    void b() {
        this.f842a = true;
    }
}
