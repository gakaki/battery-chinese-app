package com.xiaomi.push.service;

import android.content.Context;
import com.xiaomi.mipush.sdk.ErrorCode;
import com.xiaomi.push.gh;
import com.xiaomi.push.service.XMPushService;
import com.xiaomi.push.service.XMPushService.b;
import com.xiaomi.push.service.bg;
import java.util.Collection;

/* JADX INFO: loaded from: classes2.dex */
public class w extends XMPushService.j {
    private XMPushService a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private String f1469a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private byte[] f1470a;
    private String b;
    private String c;

    public w(XMPushService xMPushService, String str, String str2, String str3, byte[] bArr) {
        super(9);
        this.a = xMPushService;
        this.f1469a = str;
        this.f1470a = bArr;
        this.b = str2;
        this.c = str3;
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public String mo806a() {
        return "register app";
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public void mo527a() {
        bg.b next;
        t tVarM887a = u.m887a((Context) this.a);
        if (tVarM887a == null) {
            try {
                tVarM887a = u.a(this.a, this.f1469a, this.b, this.c);
            } catch (Exception e) {
                com.xiaomi.channel.commonutils.logger.b.d("fail to register push account. " + e);
            }
        }
        if (tVarM887a == null) {
            com.xiaomi.channel.commonutils.logger.b.d("no account for registration.");
            x.a(this.a, ErrorCode.ERROR_AUTHERICATION_ERROR, "no account.");
            return;
        }
        com.xiaomi.channel.commonutils.logger.b.m235a("do registration now.");
        Collection<bg.b> collectionM844a = bg.a().m844a("5");
        if (collectionM844a.isEmpty()) {
            next = tVarM887a.a(this.a);
            ah.a(this.a, next);
            bg.a().a(next);
        } else {
            next = collectionM844a.iterator().next();
        }
        if (!this.a.m804c()) {
            x.a(this.f1469a, this.f1470a);
            this.a.a(true);
            return;
        }
        try {
            if (next.f1392a == bg.c.binded) {
                ah.a(this.a, this.f1469a, this.f1470a);
            } else if (next.f1392a == bg.c.unbind) {
                x.a(this.f1469a, this.f1470a);
                XMPushService xMPushService = this.a;
                XMPushService xMPushService2 = this.a;
                xMPushService2.getClass();
                xMPushService.a(xMPushService2.new b(next));
            }
        } catch (gh e2) {
            com.xiaomi.channel.commonutils.logger.b.d("meet error, disconnect connection. " + e2);
            this.a.a(10, e2);
        }
    }
}
