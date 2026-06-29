package c.t.m.g;

import com.taobao.weex.el.parse.Operators;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class r3 {
    public static final byte[] a = new byte[0];

    public static String a(double[] dArr, int i, boolean z) {
        if (dArr == null) {
            return "null";
        }
        int length = dArr.length - 1;
        if (length == -1) {
            return z ? "[]" : "";
        }
        StringBuilder sb = new StringBuilder();
        if (z) {
            sb.append(Operators.ARRAY_START);
        }
        int i2 = 0;
        while (true) {
            sb.append(z4.a(dArr[i2], i));
            if (i2 == length) {
                break;
            }
            sb.append(",");
            i2++;
        }
        if (z) {
            sb.append(Operators.ARRAY_END);
        }
        return sb.toString();
    }
}
