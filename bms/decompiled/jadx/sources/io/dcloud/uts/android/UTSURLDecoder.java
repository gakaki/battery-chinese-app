package io.dcloud.uts.android;

import io.dcloud.feature.p054ui.nativeui.C2286c;
import io.dcloud.uts.ObjectKt;
import java.nio.charset.Charset;
import java.util.Map;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.CharsKt;

/* JADX INFO: compiled from: UTSURLDecoder.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(m7525d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\f\n\u0000\u0018\u00002\u00020\u0001B\u0011\b\u0016\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\u001a\u0010\f\u001a\u0004\u0018\u00010\r2\u0006\u0010\u000e\u001a\u00020\r2\b\b\u0002\u0010\u000f\u001a\u00020\u0006J\u0010\u0010\u0010\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u0012H\u0002R\"\u0010\u0005\u001a\n \u0007*\u0004\u0018\u00010\u00060\u0006X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\b\u0010\t\"\u0004\b\n\u0010\u000bR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0013"}, m7526d2 = {"Lio/dcloud/uts/android/UTSURLDecoder;", "", "isComponent", "", "(Z)V", "dfltEncName", "Ljava/nio/charset/Charset;", "kotlin.jvm.PlatformType", "getDfltEncName", "()Ljava/nio/charset/Charset;", "setDfltEncName", "(Ljava/nio/charset/Charset;)V", "decode", "", "s", "charset", "isValidHexChar", C2286c.f6186a, "", "utsplugin_release"}, m7527k = 1, m7528mv = {1, 8, 0}, m7530xi = 48)
public final class UTSURLDecoder {
    private Charset dfltEncName;
    private boolean isComponent;

    private final boolean isValidHexChar(char c) {
        return ('0' <= c && c < ':') || ('a' <= c && c < 'g') || ('A' <= c && c < 'G');
    }

    public final Charset getDfltEncName() {
        return this.dfltEncName;
    }

    public final void setDfltEncName(Charset charset) {
        this.dfltEncName = charset;
    }

    public UTSURLDecoder(boolean z) {
        this.dfltEncName = Charset.forName("UTF-8");
        this.isComponent = z;
    }

    public /* synthetic */ UTSURLDecoder(boolean z, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? false : z);
    }

    public static /* synthetic */ String decode$default(UTSURLDecoder uTSURLDecoder, String str, Charset dfltEncName, int i, Object obj) {
        if ((i & 2) != 0) {
            dfltEncName = uTSURLDecoder.dfltEncName;
            Intrinsics.checkNotNullExpressionValue(dfltEncName, "dfltEncName");
        }
        return uTSURLDecoder.decode(str, dfltEncName);
    }

    /* JADX WARN: Code restructure failed: missing block: B:33:0x00c3, code lost:
    
        r2 = io.dcloud.uts.ObjectKt.getGlobalError();
        r3 = java.lang.Thread.currentThread().getName();
        kotlin.jvm.internal.Intrinsics.checkNotNullExpressionValue(r3, "currentThread().name");
        r9 = new java.lang.StringBuilder();
        r9.append("URLDecoder: Illegal hex characters in escape (%) pattern : ");
        r0 = r17.substring(r8, r8 + 3);
        kotlin.jvm.internal.Intrinsics.checkNotNullExpressionValue(r0, "this as java.lang.String…ing(startIndex, endIndex)");
        r9.append(r0);
        r2.put(r3, new java.lang.IllegalArgumentException(r9.toString()));
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x00f4, code lost:
    
        return null;
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x00f5, code lost:
    
        if (r8 >= r3) goto L39;
     */
    /* JADX WARN: Code restructure failed: missing block: B:36:0x00f7, code lost:
    
        if (r11 != '%') goto L39;
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x00f9, code lost:
    
        r0 = io.dcloud.uts.ObjectKt.getGlobalError();
        r2 = java.lang.Thread.currentThread().getName();
        kotlin.jvm.internal.Intrinsics.checkNotNullExpressionValue(r2, "currentThread().name");
        r0.put(r2, new java.lang.IllegalArgumentException("URLDecoder: Incomplete trailing escape (%) pattern"));
     */
    /* JADX WARN: Code restructure failed: missing block: B:38:0x0112, code lost:
    
        return null;
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x0113, code lost:
    
        r4.append(new java.lang.String(r10, 0, r9, r18));
     */
    /* JADX WARN: Code restructure failed: missing block: B:40:0x011c, code lost:
    
        r9 = true;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final String decode(String s, Charset charset) {
        Intrinsics.checkNotNullParameter(s, "s");
        Intrinsics.checkNotNullParameter(charset, "charset");
        Map<String, Exception> globalError = ObjectKt.getGlobalError();
        String name = Thread.currentThread().getName();
        Intrinsics.checkNotNullExpressionValue(name, "currentThread().name");
        globalError.put(name, null);
        int length = s.length();
        StringBuilder sb = new StringBuilder(length > 500 ? length / 2 : length);
        byte[] bArr = null;
        int i = 0;
        boolean z = false;
        loop0: while (i < length) {
            char cCharAt = s.charAt(i);
            if (cCharAt == '%') {
                if (bArr == null) {
                    try {
                        bArr = new byte[(length - i) / 3];
                    } catch (NumberFormatException e) {
                        Map<String, Exception> globalError2 = ObjectKt.getGlobalError();
                        String name2 = Thread.currentThread().getName();
                        Intrinsics.checkNotNullExpressionValue(name2, "currentThread().name");
                        globalError2.put(name2, new IllegalArgumentException("URLDecoder: Illegal hex characters in escape (%) pattern - " + e.getMessage()));
                        return null;
                    }
                }
                int i2 = 0;
                while (true) {
                    int i3 = i + 2;
                    if (i3 < length && cCharAt == '%') {
                        int i4 = i + 1;
                        if (!isValidHexChar(s.charAt(i4)) || !isValidHexChar(s.charAt(i3))) {
                            break loop0;
                        }
                        int i5 = i + 3;
                        String strSubstring = s.substring(i4, i5);
                        Intrinsics.checkNotNullExpressionValue(strSubstring, "this as java.lang.String…ing(startIndex, endIndex)");
                        int i6 = Integer.parseInt(strSubstring, CharsKt.checkRadix(16));
                        if (i6 < 0) {
                            Map<String, Exception> globalError3 = ObjectKt.getGlobalError();
                            String name3 = Thread.currentThread().getName();
                            Intrinsics.checkNotNullExpressionValue(name3, "currentThread().name");
                            StringBuilder sb2 = new StringBuilder();
                            sb2.append("URLDecoder: Illegal hex characters in escape (%) pattern - negative value : ");
                            String strSubstring2 = s.substring(i, i5);
                            Intrinsics.checkNotNullExpressionValue(strSubstring2, "this as java.lang.String…ing(startIndex, endIndex)");
                            sb2.append(strSubstring2);
                            globalError3.put(name3, new IllegalArgumentException(sb2.toString()));
                            return null;
                        }
                        int i7 = i2 + 1;
                        bArr[i2] = (byte) i6;
                        if (i5 < length) {
                            cCharAt = s.charAt(i5);
                        }
                        i2 = i7;
                        i = i5;
                    } else {
                        break;
                    }
                }
            } else {
                sb.append(cCharAt);
                i++;
            }
        }
        return z ? sb.toString() : s;
    }
}
