package com.xiaomi.push;

import android.content.Context;
import android.text.TextUtils;
import com.xiaomi.push.service.XMPushService;
import java.io.File;

/* JADX INFO: loaded from: classes2.dex */
public class hd implements XMPushService.n {
    private static boolean a = false;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private int f923a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Context f924a;
    private boolean b;

    public hd(Context context) {
        this.f924a = context;
    }

    private String a(String str) {
        return "com.xiaomi.xmsf".equals(str) ? "1000271" : this.f924a.getSharedPreferences("pref_registered_pkg_names", 0).getString(str, null);
    }

    private void a(Context context) {
        this.b = com.xiaomi.push.service.ba.a(context).a(ho.TinyDataUploadSwitch.a(), true);
        int iA = com.xiaomi.push.service.ba.a(context).a(ho.TinyDataUploadFrequency.a(), 7200);
        this.f923a = iA;
        this.f923a = Math.max(60, iA);
    }

    public static void a(boolean z) {
        a = z;
    }

    private boolean a() {
        return Math.abs((System.currentTimeMillis() / 1000) - this.f924a.getSharedPreferences("mipush_extra", 4).getLong("last_tiny_data_upload_timestamp", -1L)) > ((long) this.f923a);
    }

    private boolean a(hh hhVar) {
        if (!bj.b(this.f924a) || hhVar == null || TextUtils.isEmpty(a(this.f924a.getPackageName())) || !new File(this.f924a.getFilesDir(), "tiny_data.data").exists() || a) {
            return false;
        }
        return !com.xiaomi.push.service.ba.a(this.f924a).a(ho.ScreenOnOrChargingTinyDataUploadSwitch.a(), false) || j.m742a(this.f924a) || j.m744b(this.f924a);
    }

    @Override // com.xiaomi.push.service.XMPushService.n
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void mo600a() {
        hh hhVarA = hg.a(this.f924a).a();
        if (hi.a(this.f924a) && hhVarA != null) {
            hf.a(this.f924a, hhVarA, com.xiaomi.push.service.ca.f1425a);
            com.xiaomi.push.service.ca.a();
            com.xiaomi.channel.commonutils.logger.b.c("coord data upload");
        }
        a(this.f924a);
        if (this.b && a()) {
            com.xiaomi.channel.commonutils.logger.b.m235a("TinyData TinyDataCacheProcessor.pingFollowUpAction ts:" + System.currentTimeMillis());
            if (a(hhVarA)) {
                a = true;
                he.a(this.f924a, hhVarA);
            } else {
                com.xiaomi.channel.commonutils.logger.b.m235a("TinyData TinyDataCacheProcessor.pingFollowUpAction !canUpload(uploader) ts:" + System.currentTimeMillis());
            }
        }
    }
}
