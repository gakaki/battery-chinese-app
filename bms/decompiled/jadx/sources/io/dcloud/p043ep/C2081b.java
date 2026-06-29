package io.dcloud.p043ep;

import android.content.Context;
import android.text.TextUtils;
import com.taobao.weex.common.Constants;
import io.dcloud.common.adapter.util.PlatformUtil;
import io.dcloud.p043ep.C2079K;

/* JADX INFO: renamed from: io.dcloud.ep.b */
/* JADX INFO: loaded from: classes2.dex */
public class C2081b {

    /* JADX INFO: renamed from: a */
    private static String f5577a = "X7YBPqS7I0cDrWg8xDIfY0YVZCGmXWQ5ugQWJrvTAemwpG4BtP7JHZQa8SEE90C9\r/jOaV/jrBnYbCXcLfwIDAQAB\r";

    /* JADX INFO: renamed from: b */
    static char[] f5578b = {'x', 'v', '/', 't', 'E', 'C', 'D', 'b', 'i', 'A', 'D', 'x', 'L', 'w', 'y', 'q', 'b', 'e', '0', 'G', 'b', 'f', 'G', '6', 't', 'c'};

    /* JADX INFO: renamed from: c */
    static char[] f5579c = {'H', 'B', 'y', 'W', 'j', 'U', 'H', 'g', 'm', '3', 'C', 'p', 'Z', 'a', 'c', 'r', 'I', 'x', 'K', 'A', '4', 'J', 'S', 'W', 'k', 'y', 'b', 's', 'y', 'Y', 'c', 'O', 'y', '3', 'D', 'v', '2', 't', 'y', 'N', 'w', 'N', 'A', '6', 'N', 'a', 'D', 'O', 'u', 'P', 'i', 'R', 'K', 'b', 'p', 'N', 'y', 'q', 'A', '0', 'W', 'y', 'l', 'K', 'F', 'e', '9', 'X', 'q', 'm', 'e'};

    /* JADX INFO: renamed from: d */
    private static String f5580d;

    /* JADX INFO: renamed from: e */
    private static String f5581e;

    /* JADX INFO: renamed from: io.dcloud.ep.b$a */
    class a implements C2079K.a {
        a() {
        }

        @Override // io.dcloud.p043ep.C2079K.a
        /* JADX INFO: renamed from: a */
        public String mo5855a(String j) {
            return j.replace(C2081b.m5865b() + 'i' + C2081b.m5865b(), C2081b.m5865b());
        }
    }

    /* JADX INFO: renamed from: a */
    static String m5861a() {
        return "CBQNDHUQDBUTEhUOFAkNBSo2YTNkODhmYS00YmEwLTQ3OWYtOTQyMi1lNWFhYmUxNTg5N2IxMjg=";
    }

    /* JADX INFO: renamed from: a */
    static String m5862a(Context context, byte type) {
        if (context == null) {
            return "";
        }
        if (type == 2) {
            if (TextUtils.isEmpty(f5580d)) {
                f5580d = m5865b() + C2079K.m5854j(new a());
            }
            return f5580d;
        }
        if (TextUtils.isEmpty(f5581e)) {
            f5581e = PlatformUtil.getFileContent4S("libso.so") + "\r" + m5864a(f5578b, 0) + m5863a(f5579c) + "\r" + f5577a;
        }
        return f5581e;
    }

    /* JADX INFO: renamed from: b */
    static String m5865b() {
        return "M";
    }

    /* JADX INFO: renamed from: a */
    private static String m5863a(char[] args) {
        return new String(args).replaceAll(Constants.Name.f4646Y, "");
    }

    /* JADX INFO: renamed from: a */
    private static String m5864a(char[] args, int count) {
        return new String(args, 2, args.length - 3).replaceAll("b", "");
    }
}
