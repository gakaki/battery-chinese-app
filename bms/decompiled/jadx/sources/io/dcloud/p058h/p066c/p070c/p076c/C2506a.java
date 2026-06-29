package io.dcloud.p058h.p066c.p070c.p076c;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import android.util.Base64;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.p058h.p066c.p070c.p072b.p075d.C2504g;
import java.io.UnsupportedEncodingException;
import java.util.Collections;
import java.util.List;

/* JADX INFO: renamed from: io.dcloud.h.c.c.c.a */
/* JADX INFO: loaded from: classes.dex */
public class C2506a {

    /* JADX INFO: renamed from: a */
    private static C2506a f6536a;

    /* JADX INFO: renamed from: b */
    private final String f6537b = "UNIAPP_HostPicker_0817";

    /* JADX INFO: renamed from: c */
    private final String f6538c = "SP_LAST_SUIT_HOST_NAME_0817";

    /* JADX INFO: renamed from: io.dcloud.h.c.c.c.a$b */
    public interface b {
        /* JADX INFO: renamed from: a */
        void mo6768a(a aVar);

        /* JADX INFO: renamed from: b */
        boolean mo6769b(a aVar);

        void onNoOnePicked();
    }

    private C2506a() {
    }

    /* JADX INFO: renamed from: a */
    private void m6829a(Context context, List<a> list, String str) {
        String str2 = "SP_LAST_SUIT_HOST_NAME_0817" + str;
        SharedPreferences sharedPreferences = context.getSharedPreferences("UNIAPP_HostPicker_0817", 0);
        String string = sharedPreferences.getString(str2, "");
        for (a aVar : list) {
            if (!aVar.m6834c()) {
                throw new RuntimeException("error format host");
            }
            if (!TextUtils.isEmpty(string)) {
                if (string.equals(aVar.f6539a)) {
                    aVar.f6540b = a.EnumC3472a.FIRST;
                } else {
                    aVar.f6540b = a.EnumC3472a.NORMAL;
                }
            }
        }
        sharedPreferences.edit().remove(str2).apply();
    }

    /* JADX INFO: renamed from: io.dcloud.h.c.c.c.a$a */
    public static class a implements Comparable<a>, Cloneable {

        /* JADX INFO: renamed from: a */
        String f6539a;

        /* JADX INFO: renamed from: b */
        EnumC3472a f6540b;

        /* JADX INFO: renamed from: io.dcloud.h.c.c.c.a$a$a, reason: collision with other inner class name */
        public enum EnumC3472a {
            NORMAL(0),
            FIRST(1),
            BACKUP(-1);


            /* JADX INFO: renamed from: e */
            int f6545e;

            EnumC3472a(int i) {
                this.f6545e = i;
            }
        }

        public a(String str, EnumC3472a enumC3472a) {
            EnumC3472a enumC3472a2 = EnumC3472a.NORMAL;
            this.f6539a = str;
            this.f6540b = enumC3472a;
        }

        @Override // java.lang.Comparable
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compareTo(a aVar) {
            if (aVar == null) {
                return 1;
            }
            return aVar.f6540b.f6545e - this.f6540b.f6545e;
        }

        /* JADX INFO: renamed from: b */
        public String m6833b() {
            String str = "";
            if (TextUtils.isEmpty(this.f6539a)) {
                return "";
            }
            try {
                str = new String(Base64.decode(this.f6539a.getBytes("UTF-8"), 2), "UTF-8");
            } catch (UnsupportedEncodingException e) {
                e.printStackTrace();
            }
            return C2504g.m6818d(str);
        }

        /* JADX INFO: renamed from: c */
        public boolean m6834c() {
            return !TextUtils.isEmpty(this.f6539a);
        }

        public boolean equals(Object obj) {
            if (!(obj instanceof a)) {
                return false;
            }
            a aVar = (a) obj;
            if (TextUtils.isEmpty(aVar.f6539a)) {
                return false;
            }
            return aVar.f6539a.equals(this.f6539a);
        }

        public int hashCode() {
            return this.f6539a.hashCode();
        }

        public String toString() {
            return "Host{hostUrl='" + this.f6539a + "', priority=" + this.f6540b + Operators.BLOCK_END;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public a clone() {
            return new a(this.f6539a, this.f6540b);
        }
    }

    /* JADX INFO: renamed from: a */
    public static C2506a m6828a() {
        if (f6536a == null) {
            synchronized (C2506a.class) {
                if (f6536a == null) {
                    f6536a = new C2506a();
                }
            }
        }
        return f6536a;
    }

    /* JADX INFO: renamed from: a */
    public void m6830a(Context context, List<a> list, String str, b bVar) {
        if (list != null && !list.isEmpty()) {
            m6829a(context, list, str);
            Collections.sort(list);
            for (a aVar : list) {
                if (bVar.mo6769b(aVar)) {
                    if (aVar.f6540b != a.EnumC3472a.BACKUP) {
                        context.getSharedPreferences("UNIAPP_HostPicker_0817", 0).edit().putString("SP_LAST_SUIT_HOST_NAME_0817" + str, aVar.f6539a).apply();
                    }
                    bVar.mo6768a(aVar);
                    return;
                }
            }
            bVar.onNoOnePicked();
            return;
        }
        throw new RuntimeException("call initHosts first");
    }
}
