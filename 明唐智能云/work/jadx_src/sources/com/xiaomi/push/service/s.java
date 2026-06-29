package com.xiaomi.push.service;

import android.text.TextUtils;
import com.xiaomi.push.Cif;
import com.xiaomi.push.hj;
import com.xiaomi.push.hn;
import com.xiaomi.push.hw;
import com.xiaomi.push.ii;
import com.xiaomi.push.it;
import com.xiaomi.push.service.XMPushService;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
class s extends XMPushService.j {
    final /* synthetic */ r a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ String f1463a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ List f1464a;
    final /* synthetic */ String b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    s(r rVar, int i, String str, List list, String str2) {
        super(i);
        this.a = rVar;
        this.f1463a = str;
        this.f1464a = list;
        this.b = str2;
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public String mo806a() {
        return "Send tiny data.";
    }

    @Override // com.xiaomi.push.service.XMPushService.j
    /* JADX INFO: renamed from: a */
    public void mo527a() {
        String strA = this.a.a(this.f1463a);
        ArrayList<ii> arrayListA = bz.a((List<hn>) this.f1464a, this.f1463a, strA, 32768);
        if (arrayListA == null) {
            com.xiaomi.channel.commonutils.logger.b.d("TinyData LongConnUploader.upload Get a null XmPushActionNotification list when TinyDataHelper.pack() in XMPushService.");
            return;
        }
        for (ii iiVar : arrayListA) {
            iiVar.a("uploadWay", "longXMPushService");
            Cif cifA = ah.a(this.f1463a, strA, iiVar, hj.Notification);
            if (!TextUtils.isEmpty(this.b) && !TextUtils.equals(this.f1463a, this.b)) {
                if (cifA.m671a() == null) {
                    hw hwVar = new hw();
                    hwVar.a("-1");
                    cifA.a(hwVar);
                }
                cifA.m671a().b("ext_traffic_source_pkg", this.b);
            }
            this.a.a.a(this.f1463a, it.a(cifA), true);
        }
    }
}
