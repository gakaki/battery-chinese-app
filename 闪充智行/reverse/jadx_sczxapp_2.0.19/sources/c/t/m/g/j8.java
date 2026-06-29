package c.t.m.g;

import java.util.regex.Pattern;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class j8 {
    public static final Pattern a;
    public static final Pattern b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Pattern f132c;

    static {
        Pattern patternCompile = Pattern.compile("[0-9a-zA-Z+-]*");
        a = patternCompile;
        b = patternCompile;
        f132c = Pattern.compile("[A-Z0-9]{12}");
    }

    public static String a(String str, Pattern pattern) {
        return (str != null && pattern.matcher(str).matches()) ? str : "";
    }
}
