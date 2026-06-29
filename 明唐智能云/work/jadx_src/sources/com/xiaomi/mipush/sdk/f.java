package com.xiaomi.mipush.sdk;

import android.content.Context;
import com.xiaomi.push.ho;
import com.xiaomi.push.service.ba;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class f implements AbstractPushManager {
    private static volatile f a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Context f539a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private PushConfiguration f540a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private boolean f542a = false;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Map<e, AbstractPushManager> f541a = new HashMap();

    private f(Context context) {
        this.f539a = context.getApplicationContext();
    }

    public static f a(Context context) {
        if (a == null) {
            synchronized (f.class) {
                if (a == null) {
                    a = new f(context);
                }
            }
        }
        return a;
    }

    private void a() {
        AbstractPushManager abstractPushManagerA;
        AbstractPushManager abstractPushManagerA2;
        AbstractPushManager abstractPushManagerA3;
        AbstractPushManager abstractPushManagerA4;
        PushConfiguration pushConfiguration = this.f540a;
        if (pushConfiguration != null) {
            if (pushConfiguration.getOpenHmsPush()) {
                StringBuilder sb = new StringBuilder();
                sb.append("ASSEMBLE_PUSH : ");
                sb.append(" HW user switch : " + this.f540a.getOpenHmsPush() + " HW online switch : " + i.m302a(this.f539a, e.ASSEMBLE_PUSH_HUAWEI) + " HW isSupport : " + ag.HUAWEI.equals(n.a(this.f539a)));
                com.xiaomi.channel.commonutils.logger.b.m235a(sb.toString());
            }
            if (this.f540a.getOpenHmsPush() && i.m302a(this.f539a, e.ASSEMBLE_PUSH_HUAWEI) && ag.HUAWEI.equals(n.a(this.f539a))) {
                if (!m296a(e.ASSEMBLE_PUSH_HUAWEI)) {
                    a(e.ASSEMBLE_PUSH_HUAWEI, ak.a(this.f539a, e.ASSEMBLE_PUSH_HUAWEI));
                }
                com.xiaomi.channel.commonutils.logger.b.c("hw manager add to list");
            } else if (m296a(e.ASSEMBLE_PUSH_HUAWEI) && (abstractPushManagerA = a(e.ASSEMBLE_PUSH_HUAWEI)) != null) {
                m295a(e.ASSEMBLE_PUSH_HUAWEI);
                abstractPushManagerA.unregister();
            }
            if (this.f540a.getOpenFCMPush()) {
                StringBuilder sb2 = new StringBuilder();
                sb2.append("ASSEMBLE_PUSH : ");
                sb2.append(" FCM user switch : " + this.f540a.getOpenFCMPush() + " FCM online switch : " + i.m302a(this.f539a, e.ASSEMBLE_PUSH_FCM) + " FCM isSupport : " + n.m306a(this.f539a));
                com.xiaomi.channel.commonutils.logger.b.m235a(sb2.toString());
            }
            if (this.f540a.getOpenFCMPush() && i.m302a(this.f539a, e.ASSEMBLE_PUSH_FCM) && n.m306a(this.f539a)) {
                if (!m296a(e.ASSEMBLE_PUSH_FCM)) {
                    a(e.ASSEMBLE_PUSH_FCM, ak.a(this.f539a, e.ASSEMBLE_PUSH_FCM));
                }
                com.xiaomi.channel.commonutils.logger.b.c("fcm manager add to list");
            } else if (m296a(e.ASSEMBLE_PUSH_FCM) && (abstractPushManagerA2 = a(e.ASSEMBLE_PUSH_FCM)) != null) {
                m295a(e.ASSEMBLE_PUSH_FCM);
                abstractPushManagerA2.unregister();
            }
            if (this.f540a.getOpenCOSPush()) {
                StringBuilder sb3 = new StringBuilder();
                sb3.append("ASSEMBLE_PUSH : ");
                sb3.append(" COS user switch : " + this.f540a.getOpenCOSPush() + " COS online switch : " + i.m302a(this.f539a, e.ASSEMBLE_PUSH_COS) + " COS isSupport : " + n.b(this.f539a));
                com.xiaomi.channel.commonutils.logger.b.m235a(sb3.toString());
            }
            if (this.f540a.getOpenCOSPush() && i.m302a(this.f539a, e.ASSEMBLE_PUSH_COS) && n.b(this.f539a)) {
                a(e.ASSEMBLE_PUSH_COS, ak.a(this.f539a, e.ASSEMBLE_PUSH_COS));
            } else if (m296a(e.ASSEMBLE_PUSH_COS) && (abstractPushManagerA3 = a(e.ASSEMBLE_PUSH_COS)) != null) {
                m295a(e.ASSEMBLE_PUSH_COS);
                abstractPushManagerA3.unregister();
            }
            if (this.f540a.getOpenFTOSPush() && i.m302a(this.f539a, e.ASSEMBLE_PUSH_FTOS) && n.c(this.f539a)) {
                a(e.ASSEMBLE_PUSH_FTOS, ak.a(this.f539a, e.ASSEMBLE_PUSH_FTOS));
            } else {
                if (!m296a(e.ASSEMBLE_PUSH_FTOS) || (abstractPushManagerA4 = a(e.ASSEMBLE_PUSH_FTOS)) == null) {
                    return;
                }
                m295a(e.ASSEMBLE_PUSH_FTOS);
                abstractPushManagerA4.unregister();
            }
        }
    }

    public AbstractPushManager a(e eVar) {
        return this.f541a.get(eVar);
    }

    public void a(PushConfiguration pushConfiguration) {
        this.f540a = pushConfiguration;
        this.f542a = ba.a(this.f539a).a(ho.AggregatePushSwitch.a(), true);
        if (this.f540a.getOpenHmsPush() || this.f540a.getOpenFCMPush() || this.f540a.getOpenCOSPush() || this.f540a.getOpenFTOSPush()) {
            ba.a(this.f539a).a(new g(this, 101, "assemblePush"));
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m295a(e eVar) {
        this.f541a.remove(eVar);
    }

    public void a(e eVar, AbstractPushManager abstractPushManager) {
        if (abstractPushManager != null) {
            if (this.f541a.containsKey(eVar)) {
                this.f541a.remove(eVar);
            }
            this.f541a.put(eVar, abstractPushManager);
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m296a(e eVar) {
        return this.f541a.containsKey(eVar);
    }

    public boolean b(e eVar) {
        int i = h.a[eVar.ordinal()];
        boolean openCOSPush = false;
        if (i == 1) {
            PushConfiguration pushConfiguration = this.f540a;
            if (pushConfiguration != null) {
                return pushConfiguration.getOpenHmsPush();
            }
            return false;
        }
        if (i == 2) {
            PushConfiguration pushConfiguration2 = this.f540a;
            if (pushConfiguration2 != null) {
                return pushConfiguration2.getOpenFCMPush();
            }
            return false;
        }
        if (i == 3) {
            PushConfiguration pushConfiguration3 = this.f540a;
            if (pushConfiguration3 != null) {
                openCOSPush = pushConfiguration3.getOpenCOSPush();
            }
        } else if (i != 4) {
            return false;
        }
        PushConfiguration pushConfiguration4 = this.f540a;
        return pushConfiguration4 != null ? pushConfiguration4.getOpenFTOSPush() : openCOSPush;
    }

    @Override // com.xiaomi.mipush.sdk.AbstractPushManager
    public void register() {
        com.xiaomi.channel.commonutils.logger.b.m235a("ASSEMBLE_PUSH : assemble push register");
        if (this.f541a.size() <= 0) {
            a();
        }
        if (this.f541a.size() > 0) {
            for (AbstractPushManager abstractPushManager : this.f541a.values()) {
                if (abstractPushManager != null) {
                    abstractPushManager.register();
                }
            }
            i.m298a(this.f539a);
        }
    }

    @Override // com.xiaomi.mipush.sdk.AbstractPushManager
    public void unregister() {
        com.xiaomi.channel.commonutils.logger.b.m235a("ASSEMBLE_PUSH : assemble push unregister");
        for (AbstractPushManager abstractPushManager : this.f541a.values()) {
            if (abstractPushManager != null) {
                abstractPushManager.unregister();
            }
        }
        this.f541a.clear();
    }
}
