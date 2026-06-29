package com.xiaomi.push.service;

import android.content.Context;
import android.os.IBinder;
import android.os.Message;
import android.os.Messenger;
import android.os.RemoteException;
import android.text.TextUtils;
import com.mtxny.ibms.constant.URLConstant;
import com.xiaomi.push.service.XMPushService;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.ConcurrentHashMap;
import org.android.agoo.message.MessageService;

/* JADX INFO: loaded from: classes2.dex */
public class bg {
    private static bg a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private ConcurrentHashMap<String, HashMap<String, b>> f1385a = new ConcurrentHashMap<>();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private List<a> f1384a = new ArrayList();

    public interface a {
        void a();
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        public Context f1386a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        Messenger f1388a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private XMPushService f1390a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        public j f1393a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        public String f1394a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        public boolean f1396a;

        /* JADX INFO: renamed from: b, reason: collision with other field name */
        public String f1397b;
        public String c;
        public String d;
        public String e;
        public String f;
        public String g;
        public String h;
        public String i;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        c f1392a = c.unbind;
        private int a = 0;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private List<a> f1395a = new ArrayList();
        c b = null;

        /* JADX INFO: renamed from: b, reason: collision with other field name */
        private boolean f1398b = false;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private XMPushService.c f1389a = new XMPushService.c(this);

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        IBinder.DeathRecipient f1387a = null;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        final C0110b f1391a = new C0110b();

        public interface a {
            void a(c cVar, c cVar2, int i);
        }

        /* JADX INFO: renamed from: com.xiaomi.push.service.bg$b$b, reason: collision with other inner class name */
        class C0110b extends XMPushService.j {

            /* JADX INFO: renamed from: a, reason: collision with other field name */
            String f1399a;
            int b;

            /* JADX INFO: renamed from: b, reason: collision with other field name */
            String f1400b;
            int c;

            public C0110b() {
                super(0);
            }

            public XMPushService.j a(int i, int i2, String str, String str2) {
                this.b = i;
                this.c = i2;
                this.f1400b = str2;
                this.f1399a = str;
                return this;
            }

            @Override // com.xiaomi.push.service.XMPushService.j
            /* JADX INFO: renamed from: a */
            public String mo806a() {
                return "notify job";
            }

            @Override // com.xiaomi.push.service.XMPushService.j
            /* JADX INFO: renamed from: a */
            public void mo527a() {
                if (b.this.a(this.b, this.c, this.f1400b)) {
                    b.this.a(this.b, this.c, this.f1399a, this.f1400b);
                    return;
                }
                com.xiaomi.channel.commonutils.logger.b.b(" ignore notify client :" + b.this.g);
            }
        }

        class c implements IBinder.DeathRecipient {
            final Messenger a;

            /* JADX INFO: renamed from: a, reason: collision with other field name */
            final b f1401a;

            c(b bVar, Messenger messenger) {
                this.f1401a = bVar;
                this.a = messenger;
            }

            @Override // android.os.IBinder.DeathRecipient
            public void binderDied() {
                com.xiaomi.channel.commonutils.logger.b.b("peer died, chid = " + this.f1401a.g);
                b.this.f1390a.a(new bi(this, 0), 0L);
                if (MessageService.MSG_ACCS_NOTIFY_DISMISS.equals(this.f1401a.g) && "com.xiaomi.xmsf".equals(b.this.f1390a.getPackageName())) {
                    b.this.f1390a.a(new bj(this, 0), com.heytap.mcssdk.constant.a.d);
                }
            }
        }

        public b() {
        }

        public b(XMPushService xMPushService) {
            this.f1390a = xMPushService;
            a(new bh(this));
        }

        public static String a(String str) {
            int iLastIndexOf;
            return (TextUtils.isEmpty(str) || (iLastIndexOf = str.lastIndexOf(URLConstant.sp)) == -1) ? "" : str.substring(iLastIndexOf + 1);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void a(int i, int i2, String str, String str2) {
            c cVar = this.f1392a;
            this.b = cVar;
            if (i == 2) {
                this.f1393a.a(this.f1386a, this, i2);
                return;
            }
            if (i == 3) {
                this.f1393a.a(this.f1386a, this, str2, str);
                return;
            }
            if (i == 1) {
                boolean z = cVar == c.binded;
                if (!z && "wait".equals(str2)) {
                    this.a++;
                } else if (z) {
                    this.a = 0;
                    if (this.f1388a != null) {
                        try {
                            this.f1388a.send(Message.obtain(null, 16, this.f1390a.f1303a));
                        } catch (RemoteException unused) {
                        }
                    }
                }
                this.f1393a.a(this.f1390a, this, z, i2, str);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public boolean a(int i, int i2, String str) {
            boolean z;
            StringBuilder sb;
            String str2;
            c cVar = this.b;
            if (cVar == null || !(z = this.f1398b)) {
                return true;
            }
            if (cVar == this.f1392a) {
                sb = new StringBuilder();
                str2 = " status recovered, don't notify client:";
            } else {
                if (this.f1388a != null && z) {
                    com.xiaomi.channel.commonutils.logger.b.b("Peer alive notify status to client:" + this.g);
                    return true;
                }
                sb = new StringBuilder();
                str2 = "peer died, ignore notify ";
            }
            sb.append(str2);
            sb.append(this.g);
            com.xiaomi.channel.commonutils.logger.b.b(sb.toString());
            return false;
        }

        private boolean b(int i, int i2, String str) {
            if (i == 1) {
                return (this.f1392a == c.binded || !this.f1390a.m804c() || i2 == 21 || (i2 == 7 && "wait".equals(str))) ? false : true;
            }
            if (i == 2) {
                return this.f1390a.m804c();
            }
            if (i != 3) {
                return false;
            }
            return !"wait".equals(str);
        }

        public long a() {
            return (((long) ((Math.random() * 20.0d) - 10.0d)) + ((long) ((this.a + 1) * 15))) * 1000;
        }

        public String a(int i) {
            return i != 1 ? i != 2 ? i != 3 ? "unknown" : "KICK" : "CLOSE" : "OPEN";
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        void m850a() {
            try {
                Messenger messenger = this.f1388a;
                if (messenger != null && this.f1387a != null) {
                    messenger.getBinder().unlinkToDeath(this.f1387a, 0);
                }
            } catch (Exception unused) {
            }
            this.b = null;
        }

        void a(Messenger messenger) {
            m850a();
            try {
                if (messenger != null) {
                    this.f1388a = messenger;
                    this.f1398b = true;
                    this.f1387a = new c(this, messenger);
                    messenger.getBinder().linkToDeath(this.f1387a, 0);
                } else {
                    com.xiaomi.channel.commonutils.logger.b.b("peer linked with old sdk chid = " + this.g);
                }
            } catch (Exception e) {
                com.xiaomi.channel.commonutils.logger.b.b("peer linkToDeath err: " + e.getMessage());
                this.f1388a = null;
                this.f1398b = false;
            }
        }

        public void a(a aVar) {
            synchronized (this.f1395a) {
                this.f1395a.add(aVar);
            }
        }

        public void a(c cVar, int i, int i2, String str, String str2) {
            boolean z;
            synchronized (this.f1395a) {
                Iterator<a> it = this.f1395a.iterator();
                while (it.hasNext()) {
                    it.next().a(this.f1392a, cVar, i2);
                }
            }
            c cVar2 = this.f1392a;
            int i3 = 0;
            if (cVar2 != cVar) {
                com.xiaomi.channel.commonutils.logger.b.m235a(String.format("update the client %7$s status. %1$s->%2$s %3$s %4$s %5$s %6$s", cVar2, cVar, a(i), bk.a(i2), str, str2, this.g));
                this.f1392a = cVar;
            }
            if (this.f1393a == null) {
                com.xiaomi.channel.commonutils.logger.b.d("status changed while the client dispatcher is missing");
                return;
            }
            if (cVar == c.binding) {
                return;
            }
            if (this.b != null && (z = this.f1398b)) {
                i3 = (this.f1388a == null || !z) ? 10100 : 1000;
            }
            this.f1390a.b(this.f1391a);
            if (b(i, i2, str2)) {
                a(i, i2, str, str2);
            } else {
                this.f1390a.a(this.f1391a.a(i, i2, str, str2), i3);
            }
        }

        public void b(a aVar) {
            synchronized (this.f1395a) {
                this.f1395a.remove(aVar);
            }
        }
    }

    public enum c {
        unbind,
        binding,
        binded
    }

    private bg() {
    }

    public static synchronized bg a() {
        if (a == null) {
            a = new bg();
        }
        return a;
    }

    private String a(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        int iIndexOf = str.indexOf("@");
        return iIndexOf > 0 ? str.substring(0, iIndexOf) : str;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public synchronized int m842a() {
        return this.f1385a.size();
    }

    public synchronized b a(String str, String str2) {
        HashMap<String, b> map = this.f1385a.get(str);
        if (map == null) {
            return null;
        }
        return map.get(a(str2));
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public synchronized ArrayList<b> m843a() {
        ArrayList<b> arrayList;
        arrayList = new ArrayList<>();
        Iterator<HashMap<String, b>> it = this.f1385a.values().iterator();
        while (it.hasNext()) {
            arrayList.addAll(it.next().values());
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public synchronized Collection<b> m844a(String str) {
        if (this.f1385a.containsKey(str)) {
            return ((HashMap) this.f1385a.get(str).clone()).values();
        }
        return new ArrayList();
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public synchronized List<String> m845a(String str) {
        ArrayList arrayList;
        arrayList = new ArrayList();
        Iterator<HashMap<String, b>> it = this.f1385a.values().iterator();
        while (it.hasNext()) {
            for (b bVar : it.next().values()) {
                if (str.equals(bVar.f1394a)) {
                    arrayList.add(bVar.g);
                }
            }
        }
        return arrayList;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public synchronized void m846a() {
        Iterator<b> it = m843a().iterator();
        while (it.hasNext()) {
            it.next().m850a();
        }
        this.f1385a.clear();
    }

    public synchronized void a(Context context) {
        Iterator<HashMap<String, b>> it = this.f1385a.values().iterator();
        while (it.hasNext()) {
            Iterator<b> it2 = it.next().values().iterator();
            while (it2.hasNext()) {
                it2.next().a(c.unbind, 1, 3, (String) null, (String) null);
            }
        }
    }

    public synchronized void a(Context context, int i) {
        Iterator<HashMap<String, b>> it = this.f1385a.values().iterator();
        while (it.hasNext()) {
            Iterator<b> it2 = it.next().values().iterator();
            while (it2.hasNext()) {
                it2.next().a(c.unbind, 2, i, (String) null, (String) null);
            }
        }
    }

    public synchronized void a(a aVar) {
        this.f1384a.add(aVar);
    }

    public synchronized void a(b bVar) {
        HashMap<String, b> map = this.f1385a.get(bVar.g);
        if (map == null) {
            map = new HashMap<>();
            this.f1385a.put(bVar.g, map);
        }
        map.put(a(bVar.f1397b), bVar);
        com.xiaomi.channel.commonutils.logger.b.m235a("add active client. " + bVar.f1394a);
        Iterator<a> it = this.f1384a.iterator();
        while (it.hasNext()) {
            it.next().a();
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public synchronized void m847a(String str) {
        HashMap<String, b> map = this.f1385a.get(str);
        if (map != null) {
            Iterator<b> it = map.values().iterator();
            while (it.hasNext()) {
                it.next().m850a();
            }
            map.clear();
            this.f1385a.remove(str);
        }
        Iterator<a> it2 = this.f1384a.iterator();
        while (it2.hasNext()) {
            it2.next().a();
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public synchronized void m848a(String str, String str2) {
        HashMap<String, b> map = this.f1385a.get(str);
        if (map != null) {
            b bVar = map.get(a(str2));
            if (bVar != null) {
                bVar.m850a();
            }
            map.remove(a(str2));
            if (map.isEmpty()) {
                this.f1385a.remove(str);
            }
        }
        Iterator<a> it = this.f1384a.iterator();
        while (it.hasNext()) {
            it.next().a();
        }
    }

    public synchronized void b() {
        this.f1384a.clear();
    }
}
