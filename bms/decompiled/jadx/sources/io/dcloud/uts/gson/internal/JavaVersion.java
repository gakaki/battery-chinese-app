package io.dcloud.uts.gson.internal;

/* JADX INFO: loaded from: classes2.dex */
public final class JavaVersion {
    private static final int majorJavaVersion = determineMajorJavaVersion();

    public static int getMajorJavaVersion() {
        return majorJavaVersion;
    }

    public static boolean isJava9OrLater() {
        return majorJavaVersion >= 9;
    }

    private static int determineMajorJavaVersion() {
        return getMajorJavaVersion(System.getProperty("java.version"));
    }

    static int getMajorJavaVersion(String javaVersion) {
        int dotted = parseDotted(javaVersion);
        if (dotted == -1) {
            dotted = extractBeginningInt(javaVersion);
        }
        if (dotted == -1) {
            return 6;
        }
        return dotted;
    }

    private static int parseDotted(String javaVersion) {
        try {
            String[] strArrSplit = javaVersion.split("[._]");
            int i = Integer.parseInt(strArrSplit[0]);
            return (i != 1 || strArrSplit.length <= 1) ? i : Integer.parseInt(strArrSplit[1]);
        } catch (NumberFormatException unused) {
            return -1;
        }
    }

    private static int extractBeginningInt(String javaVersion) {
        try {
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < javaVersion.length(); i++) {
                char cCharAt = javaVersion.charAt(i);
                if (!Character.isDigit(cCharAt)) {
                    break;
                }
                sb.append(cCharAt);
            }
            return Integer.parseInt(sb.toString());
        } catch (NumberFormatException unused) {
            return -1;
        }
    }

    private JavaVersion() {
    }
}
