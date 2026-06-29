package c.t.m.g;

import android.content.SharedPreferences;
import java.util.Hashtable;
import java.util.Map;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class z0 {
    public final SharedPreferences b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f214c;
    public int a = 30;
    public final Map<Long, Long> d = a();

    public z0(SharedPreferences sharedPreferences, String str) {
        this.b = sharedPreferences;
        this.f214c = str;
    }

    public final Map<Long, Long> a() {
        Hashtable hashtable = new Hashtable(40);
        try {
            String str = (String) f5.a(this.b, this.f214c, (Object) "");
            if (u4.a()) {
                u4.a("MonthTrafficRecord", "readLastMonthTrafficFromSp: " + str);
            }
            String[] strArrSplit = b5.a(str) ? null : str.split(",");
            if (!b5.c(strArrSplit)) {
                long j = Long.parseLong(strArrSplit[0]);
                long jA = a(j);
                for (int i = 1; i < strArrSplit.length; i++) {
                    hashtable.put(Long.valueOf((j - (((long) (i - 1)) * 86400000)) - jA), Long.valueOf(Long.parseLong(strArrSplit[i])));
                }
            }
        } catch (Throwable th) {
            if (u4.a()) {
                u4.a("MonthTrafficRecord", "readLastMonthTrafficFromSp: error.", th);
            }
        }
        return hashtable;
    }

    public long b(long j) {
        long jA = a(j);
        long jLongValue = 0;
        for (int i = 0; i < this.a; i++) {
            Long l = this.d.get(Long.valueOf((j - (((long) i) * 86400000)) - jA));
            jLongValue += l == null ? 0L : l.longValue();
        }
        return jLongValue;
    }

    public long c(long j) {
        Long l = this.d.get(Long.valueOf(j - a(j)));
        if (l == null) {
            return 0L;
        }
        return l.longValue();
    }

    public void d(long j) {
        StringBuilder sb = new StringBuilder();
        long jA = a(j);
        for (int i = 0; i < this.a; i++) {
            if (i == 0) {
                sb.append(j);
            }
            Long l = this.d.get(Long.valueOf((j - (((long) i) * 86400000)) - jA));
            sb.append(",");
            sb.append(l == null ? 0L : l.longValue());
        }
        String string = sb.toString();
        f5.b(this.b, this.f214c, (Object) string);
        if (u4.a()) {
            u4.a("MonthTrafficRecord", "UploadLocalDirTask: saveOneMonthTrafficToSp: " + this.f214c + ": " + string);
        }
    }

    public void a(long j, long j2) {
        this.d.put(Long.valueOf(j - a(j)), Long.valueOf(c(j) + j2));
    }

    public long a(long j) {
        return (j + 28800000) % 86400000;
    }
}
