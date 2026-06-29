package c.t.m.g;

import java.util.Iterator;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class d8 {
    public final String a;

    public d8(String str) {
        this.a = a(str);
    }

    public static d8 b(String str) {
        return new d8(str);
    }

    public final String a(String str) {
        str.getClass();
        return str;
    }

    public final String a(Iterable<?> iterable) {
        return a(iterable.iterator());
    }

    public final String a(Iterator<?> it) {
        return a(new StringBuilder(), it).toString();
    }

    public final StringBuilder a(StringBuilder sb, Iterator<?> it) {
        Object next;
        if (it.hasNext() && (next = it.next()) != null) {
            sb.append(next.toString());
        }
        while (it.hasNext()) {
            Object next2 = it.next();
            if (next2 != null) {
                sb.append(this.a);
                sb.append(next2.toString());
            }
        }
        return sb;
    }
}
