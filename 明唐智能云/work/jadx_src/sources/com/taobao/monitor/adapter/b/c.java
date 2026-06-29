package com.taobao.monitor.adapter.b;

import com.alibaba.motu.tbrest.SendService;
import com.taobao.monitor.impl.logger.Logger;
import java.util.List;

/* JADX INFO: compiled from: TBRestSender.java */
/* JADX INFO: loaded from: classes2.dex */
public class c implements com.taobao.monitor.d.a {

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final Integer f345a = 61004;
    private final String g = "AliHAMonitor";
    private final String host = null;
    private boolean e = true;
    private a a = new b();

    @Override // com.taobao.monitor.d.a
    public void b(final String str, final String str2) {
        if (com.taobao.monitor.adapter.a.a.d) {
            com.taobao.monitor.a.a.start(new Runnable() { // from class: com.taobao.monitor.adapter.b.c.1
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        Logger.i("TBRestSender", str2);
                        int i = 0;
                        boolean zA = false;
                        while (true) {
                            int i2 = i + 1;
                            if (i >= 2) {
                                break;
                            }
                            zA = c.this.a(str, str2);
                            if (zA) {
                                Logger.i("TBRestSender", "send success" + i2);
                                break;
                            }
                            i = i2;
                        }
                        if (!zA) {
                            c.this.c(str, str2);
                            c.this.e = true;
                        }
                        if (zA && c.this.e) {
                            c.this.c();
                            c.this.e = false;
                        }
                    } catch (Throwable th) {
                        Logger.throwException(th);
                    }
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean a(String str, String str2) {
        return SendService.getInstance().sendRequest(this.host, System.currentTimeMillis(), null, this.f345a.intValue(), "AliHAMonitor", str2, str, null).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c() {
        List<String> listA = this.a.a();
        if (listA != null) {
            for (String str : listA) {
                if (str != null) {
                    String[] strArrSplit = str.split("HA_APM_______HA_APM");
                    if (strArrSplit.length >= 2) {
                        a(strArrSplit[0], strArrSplit[1]);
                    }
                }
            }
        }
        this.a.delete();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c(String str, String str2) {
        this.a.a(str + "HA_APM_______HA_APM" + str2);
    }
}
