package anet.channel.strategy;

import android.text.TextUtils;
import anet.channel.strategy.l;
import anet.channel.strategy.utils.SerialLruCache;
import anet.channel.util.ALog;
import anet.channel.util.HttpConstant;
import java.io.Serializable;
import java.util.Map;
import java.util.TreeMap;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
class StrategyConfig implements Serializable {
    public static final String NO_RESULT = "No_Result";
    private SerialLruCache<String, String> a = null;
    private Map<String, String> b = null;
    private transient StrategyInfoHolder c = null;

    StrategyConfig() {
    }

    StrategyConfig a() {
        StrategyConfig strategyConfig = new StrategyConfig();
        synchronized (this) {
            strategyConfig.a = new SerialLruCache<>(this.a, 256);
            strategyConfig.b = new ConcurrentHashMap(this.b);
            strategyConfig.c = this.c;
        }
        return strategyConfig;
    }

    void a(StrategyInfoHolder strategyInfoHolder) {
        this.c = strategyInfoHolder;
    }

    void b() {
        if (this.a == null) {
            this.a = new SerialLruCache<>(256);
        }
        if (this.b == null) {
            this.b = new ConcurrentHashMap();
        }
    }

    void a(l.d dVar) {
        if (dVar.b == null) {
            return;
        }
        synchronized (this) {
            TreeMap treeMap = null;
            for (int i = 0; i < dVar.b.length; i++) {
                l.b bVar = dVar.b[i];
                if (bVar.j) {
                    this.a.remove(bVar.a);
                } else if (bVar.d != null) {
                    if (treeMap == null) {
                        treeMap = new TreeMap();
                    }
                    treeMap.put(bVar.a, bVar.d);
                } else {
                    if (!HttpConstant.HTTP.equalsIgnoreCase(bVar.c) && !HttpConstant.HTTPS.equalsIgnoreCase(bVar.c)) {
                        this.a.put(bVar.a, NO_RESULT);
                    } else {
                        this.a.put(bVar.a, bVar.c);
                    }
                    if (!TextUtils.isEmpty(bVar.e)) {
                        this.b.put(bVar.a, bVar.e);
                    } else {
                        this.b.remove(bVar.a);
                    }
                }
            }
            if (treeMap != null) {
                for (Map.Entry entry : treeMap.entrySet()) {
                    String str = (String) entry.getValue();
                    if (this.a.containsKey(str)) {
                        this.a.put(entry.getKey(), this.a.get(str));
                    } else {
                        this.a.put(entry.getKey(), NO_RESULT);
                    }
                }
            }
        }
        if (ALog.isPrintLog(1)) {
            ALog.d("awcn.StrategyConfig", "", null, "SchemeMap", this.a.toString());
            ALog.d("awcn.StrategyConfig", "", null, "UnitMap", this.b.toString());
        }
    }

    String a(String str) {
        String str2;
        if (TextUtils.isEmpty(str) || !anet.channel.strategy.utils.c.c(str)) {
            return null;
        }
        synchronized (this) {
            str2 = this.a.get(str);
            if (str2 == null) {
                this.a.put(str, NO_RESULT);
            }
        }
        if (str2 == null) {
            this.c.d().a(str, false);
        } else if (NO_RESULT.equals(str2)) {
            return null;
        }
        return str2;
    }

    String b(String str) {
        String str2;
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        synchronized (this) {
            str2 = this.b.get(str);
        }
        return str2;
    }
}
