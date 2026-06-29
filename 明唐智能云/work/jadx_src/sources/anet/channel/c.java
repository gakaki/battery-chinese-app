package anet.channel;

import android.text.TextUtils;
import java.util.Collection;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
class c {
    Map<String, Integer> a = new HashMap();
    Map<String, SessionInfo> b = new ConcurrentHashMap();

    c() {
    }

    void a(SessionInfo sessionInfo) {
        if (sessionInfo == null) {
            throw new NullPointerException("info is null");
        }
        if (TextUtils.isEmpty(sessionInfo.host)) {
            throw new IllegalArgumentException("host cannot be null or empty");
        }
        this.b.put(sessionInfo.host, sessionInfo);
    }

    SessionInfo a(String str) {
        return this.b.remove(str);
    }

    SessionInfo b(String str) {
        return this.b.get(str);
    }

    Collection<SessionInfo> a() {
        return this.b.values();
    }

    void a(String str, int i) {
        if (TextUtils.isEmpty(str)) {
            throw new IllegalArgumentException("host cannot be null or empty");
        }
        synchronized (this.a) {
            this.a.put(str, Integer.valueOf(i));
        }
    }

    public int c(String str) {
        Integer num;
        synchronized (this.a) {
            num = this.a.get(str);
        }
        if (num == null) {
            return -1;
        }
        return num.intValue();
    }
}
