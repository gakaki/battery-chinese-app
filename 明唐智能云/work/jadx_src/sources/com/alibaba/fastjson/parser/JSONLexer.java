package com.alibaba.fastjson.parser;

import anetwork.channel.util.RequestConstant;
import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONException;
import com.mtxny.ibms.util.LogUtil;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Locale;
import java.util.TimeZone;
import kotlin.text.Typography;

/* JADX INFO: loaded from: classes.dex */
public final class JSONLexer {
    public static final char[] CA;
    public static final int END = 4;
    public static final char EOI = 26;
    static final int[] IA;
    public static final int NOT_MATCH = -1;
    public static final int NOT_MATCH_NAME = -2;
    public static final int UNKNOWN = 0;
    private static boolean V6 = false;
    public static final int VALUE = 3;
    protected static final int[] digits;
    public static final boolean[] firstIdentifierFlags;
    public static final boolean[] identifierFlags;
    private static final ThreadLocal<char[]> sbufLocal;
    protected int bp;
    protected Calendar calendar;
    protected char ch;
    public boolean disableCircularReferenceDetect;
    protected int eofPos;
    public int features;
    protected boolean hasSpecial;
    protected final int len;
    public Locale locale;
    public int matchStat;
    protected int np;
    protected int pos;
    protected char[] sbuf;
    protected int sp;
    protected String stringDefaultValue;
    protected final String text;
    public TimeZone timeZone;
    protected int token;

    static boolean checkDate(char c, char c2, char c3, char c4, char c5, char c6, int i, int i2) {
        if ((c == '1' || c == '2') && c2 >= '0' && c2 <= '9' && c3 >= '0' && c3 <= '9' && c4 >= '0' && c4 <= '9') {
            if (c5 == '0') {
                if (c6 < '1' || c6 > '9') {
                    return false;
                }
            } else if (c5 != '1' || (c6 != '0' && c6 != '1' && c6 != '2')) {
                return false;
            }
            if (i == 48) {
                return i2 >= 49 && i2 <= 57;
            }
            if (i != 49 && i != 50) {
                return i == 51 && (i2 == 48 || i2 == 49);
            }
            if (i2 >= 48 && i2 <= 57) {
                return true;
            }
        }
        return false;
    }

    static boolean checkTime(char c, char c2, char c3, char c4, char c5, char c6) {
        if (c == '0') {
            if (c2 < '0' || c2 > '9') {
                return false;
            }
        } else {
            if (c != '1') {
                if (c == '2' && c2 >= '0' && c2 <= '4') {
                }
                return false;
            }
            if (c2 < '0' || c2 > '9') {
                return false;
            }
        }
        if (c3 < '0' || c3 > '5') {
            if (c3 != '6' || c4 != '0') {
                return false;
            }
        } else if (c4 < '0' || c4 > '9') {
            return false;
        }
        return (c5 < '0' || c5 > '5') ? c5 == '6' && c6 == '0' : c6 >= '0' && c6 <= '9';
    }

    static {
        int i;
        try {
            i = Class.forName("android.os.Build$VERSION").getField("SDK_INT").getInt(null);
        } catch (Exception unused) {
            i = -1;
        }
        char c = 0;
        V6 = i >= 23;
        sbufLocal = new ThreadLocal<>();
        digits = new int[103];
        for (int i2 = 48; i2 <= 57; i2++) {
            digits[i2] = i2 - 48;
        }
        for (int i3 = 97; i3 <= 102; i3++) {
            digits[i3] = (i3 - 97) + 10;
        }
        for (int i4 = 65; i4 <= 70; i4++) {
            digits[i4] = (i4 - 65) + 10;
        }
        CA = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".toCharArray();
        int[] iArr = new int[256];
        IA = iArr;
        Arrays.fill(iArr, -1);
        int length = CA.length;
        for (int i5 = 0; i5 < length; i5++) {
            IA[CA[i5]] = i5;
        }
        IA[61] = 0;
        firstIdentifierFlags = new boolean[256];
        char c2 = 0;
        while (true) {
            boolean[] zArr = firstIdentifierFlags;
            if (c2 >= zArr.length) {
                break;
            }
            if (c2 >= 'A' && c2 <= 'Z') {
                zArr[c2] = true;
            } else if (c2 >= 'a' && c2 <= 'z') {
                firstIdentifierFlags[c2] = true;
            } else if (c2 == '_') {
                firstIdentifierFlags[c2] = true;
            }
            c2 = (char) (c2 + 1);
        }
        identifierFlags = new boolean[256];
        while (true) {
            boolean[] zArr2 = identifierFlags;
            if (c >= zArr2.length) {
                return;
            }
            if (c >= 'A' && c <= 'Z') {
                zArr2[c] = true;
            } else if (c >= 'a' && c <= 'z') {
                identifierFlags[c] = true;
            } else if (c == '_') {
                identifierFlags[c] = true;
            } else if (c >= '0' && c <= '9') {
                identifierFlags[c] = true;
            }
            c = (char) (c + 1);
        }
    }

    public JSONLexer(String str) {
        this(str, JSON.DEFAULT_PARSER_FEATURE);
    }

    public JSONLexer(char[] cArr, int i) {
        this(cArr, i, JSON.DEFAULT_PARSER_FEATURE);
    }

    public JSONLexer(char[] cArr, int i, int i2) {
        this(new String(cArr, 0, i), i2);
    }

    public JSONLexer(String str, int i) {
        this.features = JSON.DEFAULT_PARSER_FEATURE;
        this.timeZone = JSON.defaultTimeZone;
        this.locale = JSON.defaultLocale;
        this.calendar = null;
        this.matchStat = 0;
        char[] cArr = sbufLocal.get();
        this.sbuf = cArr;
        if (cArr == null) {
            this.sbuf = new char[512];
        }
        this.features = i;
        this.text = str;
        int length = str.length();
        this.len = length;
        this.bp = -1;
        int i2 = (-1) + 1;
        this.bp = i2;
        char cCharAt = i2 >= length ? EOI : this.text.charAt(i2);
        this.ch = cCharAt;
        if (cCharAt == 65279) {
            next();
        }
        this.stringDefaultValue = (Feature.InitStringFieldAsEmpty.mask & i) != 0 ? "" : null;
        this.disableCircularReferenceDetect = (Feature.DisableCircularReferenceDetect.mask & i) != 0;
    }

    public final int token() {
        return this.token;
    }

    public void close() {
        char[] cArr = this.sbuf;
        if (cArr.length <= 8196) {
            sbufLocal.set(cArr);
        }
        this.sbuf = null;
    }

    public char next() {
        int i = this.bp + 1;
        this.bp = i;
        char cCharAt = i >= this.len ? EOI : this.text.charAt(i);
        this.ch = cCharAt;
        return cCharAt;
    }

    public final void config(Feature feature, boolean z) {
        if (z) {
            this.features |= feature.mask;
        } else {
            this.features &= ~feature.mask;
        }
        if (feature == Feature.InitStringFieldAsEmpty) {
            this.stringDefaultValue = z ? "" : null;
        }
        this.disableCircularReferenceDetect = (this.features & Feature.DisableCircularReferenceDetect.mask) != 0;
    }

    public final boolean isEnabled(Feature feature) {
        return (feature.mask & this.features) != 0;
    }

    public final void nextTokenWithChar(char c) {
        this.sp = 0;
        while (true) {
            char c2 = this.ch;
            if (c2 == c) {
                int i = this.bp + 1;
                this.bp = i;
                this.ch = i >= this.len ? EOI : this.text.charAt(i);
                nextToken();
                return;
            }
            if (c2 == ' ' || c2 == '\n' || c2 == '\r' || c2 == '\t' || c2 == '\f' || c2 == '\b') {
                next();
            } else {
                throw new JSONException("not match " + c + LogUtil.TAG_DELIMETER + this.ch);
            }
        }
    }

    public final boolean isRef() {
        return this.sp == 4 && this.text.startsWith("$ref", this.np + 1);
    }

    public final String numberString() {
        char cCharAt = this.text.charAt((this.np + this.sp) - 1);
        int i = this.sp;
        if (cCharAt == 'L' || cCharAt == 'S' || cCharAt == 'B' || cCharAt == 'F' || cCharAt == 'D') {
            i--;
        }
        return subString(this.np, i);
    }

    protected char charAt(int i) {
        return i >= this.len ? EOI : this.text.charAt(i);
    }

    /* JADX WARN: Code restructure failed: missing block: B:16:0x0027, code lost:
    
        scanNumber();
     */
    /* JADX WARN: Code restructure failed: missing block: B:17:0x002a, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:86:0x00e0, code lost:
    
        scanIdent();
     */
    /* JADX WARN: Code restructure failed: missing block: B:87:0x00e3, code lost:
    
        return;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final void nextToken() {
        /*
            Method dump skipped, instruction units count: 342
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alibaba.fastjson.parser.JSONLexer.nextToken():void");
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:126:0x00a3 A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final void nextToken(int r11) {
        /*
            Method dump skipped, instruction units count: 354
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alibaba.fastjson.parser.JSONLexer.nextToken(int):void");
    }

    public final void nextIdent() {
        while (true) {
            char c = this.ch;
            if (!(c <= ' ' && (c == ' ' || c == '\n' || c == '\r' || c == '\t' || c == '\f' || c == '\b'))) {
                break;
            } else {
                next();
            }
        }
        char c2 = this.ch;
        if (c2 == '_' || Character.isLetter(c2)) {
            scanIdent();
        } else {
            nextToken();
        }
    }

    public final String tokenName() {
        return JSONToken.name(this.token);
    }

    /* JADX WARN: Removed duplicated region for block: B:19:0x0053  */
    /* JADX WARN: Removed duplicated region for block: B:28:0x0085  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:27:0x0083 -> B:16:0x004d). Please report as a decompilation issue!!! */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Number integerValue() throws java.lang.NumberFormatException {
        /*
            Method dump skipped, instruction units count: 227
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alibaba.fastjson.parser.JSONLexer.integerValue():java.lang.Number");
    }

    public final String scanSymbol(SymbolTable symbolTable) {
        char c;
        while (true) {
            c = this.ch;
            if (c != ' ' && c != '\n' && c != '\r' && c != '\t' && c != '\f' && c != '\b') {
                break;
            }
            next();
        }
        if (c == '\"') {
            return scanSymbol(symbolTable, Typography.quote);
        }
        if (c == '\'') {
            if ((this.features & Feature.AllowSingleQuotes.mask) == 0) {
                throw new JSONException("syntax error");
            }
            return scanSymbol(symbolTable, '\'');
        }
        if (c == '}') {
            next();
            this.token = 13;
            return null;
        }
        if (c == ',') {
            next();
            this.token = 16;
            return null;
        }
        if (c == 26) {
            this.token = 20;
            return null;
        }
        if ((this.features & Feature.AllowUnQuotedFieldNames.mask) == 0) {
            throw new JSONException("syntax error");
        }
        return scanSymbolUnQuoted(symbolTable);
    }

    public String scanSymbol(SymbolTable symbolTable, char c) {
        String string;
        int i = this.bp + 1;
        int iIndexOf = this.text.indexOf(c, i);
        if (iIndexOf == -1) {
            throw new JSONException("unclosed str, " + info());
        }
        int i2 = iIndexOf - i;
        char[] cArrSub_chars = sub_chars(this.bp + 1, i2);
        boolean z = false;
        while (i2 > 0 && cArrSub_chars[i2 - 1] == '\\') {
            int i3 = 1;
            for (int i4 = i2 - 2; i4 >= 0 && cArrSub_chars[i4] == '\\'; i4--) {
                i3++;
            }
            if (i3 % 2 == 0) {
                break;
            }
            int iIndexOf2 = this.text.indexOf(c, iIndexOf + 1);
            int i5 = (iIndexOf2 - iIndexOf) + i2;
            if (i5 >= cArrSub_chars.length) {
                int length = (cArrSub_chars.length * 3) / 2;
                if (length < i5) {
                    length = i5;
                }
                char[] cArr = new char[length];
                System.arraycopy(cArrSub_chars, 0, cArr, 0, cArrSub_chars.length);
                cArrSub_chars = cArr;
            }
            this.text.getChars(iIndexOf, iIndexOf2, cArrSub_chars, i2);
            iIndexOf = iIndexOf2;
            i2 = i5;
            z = true;
        }
        if (z) {
            string = readString(cArrSub_chars, i2);
        } else {
            int i6 = 0;
            for (int i7 = 0; i7 < i2; i7++) {
                char c2 = cArrSub_chars[i7];
                i6 = (i6 * 31) + c2;
                if (c2 == '\\') {
                    z = true;
                }
            }
            if (z) {
                string = readString(cArrSub_chars, i2);
            } else {
                string = i2 < 20 ? symbolTable.addSymbol(cArrSub_chars, 0, i2, i6) : new String(cArrSub_chars, 0, i2);
            }
        }
        int i8 = iIndexOf + 1;
        this.bp = i8;
        this.ch = i8 >= this.len ? EOI : this.text.charAt(i8);
        return string;
    }

    /* JADX WARN: Removed duplicated region for block: B:46:0x00e9  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static java.lang.String readString(char[] r12, int r13) {
        /*
            Method dump skipped, instruction units count: 292
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alibaba.fastjson.parser.JSONLexer.readString(char[], int):java.lang.String");
    }

    public String info() {
        StringBuilder sb = new StringBuilder();
        sb.append("pos ");
        sb.append(this.bp);
        sb.append(", json : ");
        sb.append(this.text.length() < 65536 ? this.text : this.text.substring(0, 65536));
        return sb.toString();
    }

    protected void skipComment() {
        next();
        char c = this.ch;
        if (c == '/') {
            do {
                next();
            } while (this.ch != '\n');
            next();
        } else if (c == '*') {
            next();
            while (true) {
                char c2 = this.ch;
                if (c2 == 26) {
                    return;
                }
                if (c2 == '*') {
                    next();
                    if (this.ch == '/') {
                        next();
                        return;
                    }
                } else {
                    next();
                }
            }
        } else {
            throw new JSONException("invalid comment");
        }
    }

    public final String scanSymbolUnQuoted(SymbolTable symbolTable) {
        int i = this.ch;
        boolean[] zArr = firstIdentifierFlags;
        if (!(i >= zArr.length || zArr[i])) {
            throw new JSONException("illegal identifier : " + this.ch + ", " + info());
        }
        this.np = this.bp;
        this.sp = 1;
        while (true) {
            char next = next();
            boolean[] zArr2 = identifierFlags;
            if (next < zArr2.length && !zArr2[next]) {
                break;
            }
            i = (i * 31) + next;
            this.sp++;
        }
        this.ch = charAt(this.bp);
        this.token = 18;
        if (this.sp == 4 && this.text.startsWith("null", this.np)) {
            return null;
        }
        return symbolTable.addSymbol(this.text, this.np, this.sp, i);
    }

    public final void scanString() {
        char c = this.ch;
        int i = this.bp + 1;
        int iIndexOf = this.text.indexOf(c, i);
        if (iIndexOf == -1) {
            throw new JSONException("unclosed str, " + info());
        }
        int i2 = iIndexOf - i;
        char[] cArrSub_chars = sub_chars(this.bp + 1, i2);
        boolean z = false;
        while (i2 > 0 && cArrSub_chars[i2 - 1] == '\\') {
            int i3 = 1;
            for (int i4 = i2 - 2; i4 >= 0 && cArrSub_chars[i4] == '\\'; i4--) {
                i3++;
            }
            if (i3 % 2 == 0) {
                break;
            }
            int iIndexOf2 = this.text.indexOf(c, iIndexOf + 1);
            int i5 = (iIndexOf2 - iIndexOf) + i2;
            if (i5 >= cArrSub_chars.length) {
                int length = (cArrSub_chars.length * 3) / 2;
                if (length < i5) {
                    length = i5;
                }
                char[] cArr = new char[length];
                System.arraycopy(cArrSub_chars, 0, cArr, 0, cArrSub_chars.length);
                cArrSub_chars = cArr;
            }
            this.text.getChars(iIndexOf, iIndexOf2, cArrSub_chars, i2);
            iIndexOf = iIndexOf2;
            i2 = i5;
            z = true;
        }
        if (!z) {
            for (int i6 = 0; i6 < i2; i6++) {
                if (cArrSub_chars[i6] == '\\') {
                    z = true;
                }
            }
        }
        this.sbuf = cArrSub_chars;
        this.sp = i2;
        this.np = this.bp;
        this.hasSpecial = z;
        int i7 = iIndexOf + 1;
        this.bp = i7;
        this.ch = i7 >= this.len ? EOI : this.text.charAt(i7);
        this.token = 4;
    }

    public String scanStringValue(char c) {
        String str;
        int i = this.bp + 1;
        int iIndexOf = this.text.indexOf(c, i);
        if (iIndexOf == -1) {
            throw new JSONException("unclosed str, " + info());
        }
        if (V6) {
            str = this.text.substring(i, iIndexOf);
        } else {
            int i2 = iIndexOf - i;
            str = new String(sub_chars(this.bp + 1, i2), 0, i2);
        }
        if (str.indexOf(92) != -1) {
            while (true) {
                int i3 = 0;
                for (int i4 = iIndexOf - 1; i4 >= 0 && this.text.charAt(i4) == '\\'; i4--) {
                    i3++;
                }
                if (i3 % 2 == 0) {
                    break;
                }
                iIndexOf = this.text.indexOf(c, iIndexOf + 1);
            }
            int i5 = iIndexOf - i;
            str = readString(sub_chars(this.bp + 1, i5), i5);
        }
        int i6 = iIndexOf + 1;
        this.bp = i6;
        this.ch = i6 >= this.len ? EOI : this.text.charAt(i6);
        return str;
    }

    public Calendar getCalendar() {
        return this.calendar;
    }

    public final int intValue() {
        int i;
        boolean z;
        int i2 = this.np;
        int i3 = this.sp + i2;
        int i4 = 0;
        if (charAt(i2) == '-') {
            i = Integer.MIN_VALUE;
            i2++;
            z = true;
        } else {
            i = -2147483647;
            z = false;
        }
        if (i2 < i3) {
            i4 = -(charAt(i2) - '0');
            i2++;
        }
        while (i2 < i3) {
            int i5 = i2 + 1;
            char cCharAt = charAt(i2);
            if (cCharAt == 'L' || cCharAt == 'S' || cCharAt == 'B') {
                i2 = i5;
                break;
            }
            int i6 = cCharAt - '0';
            if (i4 < -214748364) {
                throw new NumberFormatException(numberString());
            }
            int i7 = i4 * 10;
            if (i7 < i + i6) {
                throw new NumberFormatException(numberString());
            }
            i4 = i7 - i6;
            i2 = i5;
        }
        if (!z) {
            return -i4;
        }
        if (i2 > this.np + 1) {
            return i4;
        }
        throw new NumberFormatException(numberString());
    }

    public byte[] bytesValue() {
        return decodeFast(this.text, this.np + 1, this.sp);
    }

    private void scanTrue() {
        if (this.text.startsWith(RequestConstant.TRUE, this.bp)) {
            int i = this.bp + 4;
            this.bp = i;
            char cCharAt = charAt(i);
            this.ch = cCharAt;
            if (cCharAt == ' ' || cCharAt == ',' || cCharAt == '}' || cCharAt == ']' || cCharAt == '\n' || cCharAt == '\r' || cCharAt == '\t' || cCharAt == 26 || cCharAt == '\f' || cCharAt == '\b' || cCharAt == ':') {
                this.token = 6;
                return;
            }
        }
        throw new JSONException("scan true error");
    }

    private void scanNullOrNew() {
        int i;
        if (this.text.startsWith("null", this.bp)) {
            this.bp += 4;
            i = 8;
        } else if (this.text.startsWith("new", this.bp)) {
            this.bp += 3;
            i = 9;
        } else {
            i = 0;
        }
        if (i != 0) {
            char cCharAt = charAt(this.bp);
            this.ch = cCharAt;
            if (cCharAt == ' ' || cCharAt == ',' || cCharAt == '}' || cCharAt == ']' || cCharAt == '\n' || cCharAt == '\r' || cCharAt == '\t' || cCharAt == 26 || cCharAt == '\f' || cCharAt == '\b') {
                this.token = i;
                return;
            }
        }
        throw new JSONException("scan null/new error");
    }

    private void scanFalse() {
        if (this.text.startsWith(RequestConstant.FALSE, this.bp)) {
            int i = this.bp + 5;
            this.bp = i;
            char cCharAt = charAt(i);
            this.ch = cCharAt;
            if (cCharAt == ' ' || cCharAt == ',' || cCharAt == '}' || cCharAt == ']' || cCharAt == '\n' || cCharAt == '\r' || cCharAt == '\t' || cCharAt == 26 || cCharAt == '\f' || cCharAt == '\b' || cCharAt == ':') {
                this.token = 7;
                return;
            }
        }
        throw new JSONException("scan false error");
    }

    private void scanIdent() {
        this.np = this.bp - 1;
        this.hasSpecial = false;
        do {
            this.sp++;
            next();
        } while (Character.isLetterOrDigit(this.ch));
        String strStringVal = stringVal();
        if (strStringVal.equals("null")) {
            this.token = 8;
            return;
        }
        if (strStringVal.equals(RequestConstant.TRUE)) {
            this.token = 6;
            return;
        }
        if (strStringVal.equals(RequestConstant.FALSE)) {
            this.token = 7;
            return;
        }
        if (strStringVal.equals("new")) {
            this.token = 9;
            return;
        }
        if (strStringVal.equals("undefined")) {
            this.token = 23;
            return;
        }
        if (strStringVal.equals("Set")) {
            this.token = 21;
        } else if (strStringVal.equals("TreeSet")) {
            this.token = 22;
        } else {
            this.token = 18;
        }
    }

    public final String stringVal() {
        if (this.hasSpecial) {
            return readString(this.sbuf, this.sp);
        }
        return subString(this.np + 1, this.sp);
    }

    private final String subString(int i, int i2) {
        char[] cArr = this.sbuf;
        if (i2 < cArr.length) {
            this.text.getChars(i, i + i2, cArr, 0);
            return new String(this.sbuf, 0, i2);
        }
        char[] cArr2 = new char[i2];
        this.text.getChars(i, i2 + i, cArr2, 0);
        return new String(cArr2);
    }

    final char[] sub_chars(int i, int i2) {
        char[] cArr = this.sbuf;
        if (i2 < cArr.length) {
            this.text.getChars(i, i2 + i, cArr, 0);
            return this.sbuf;
        }
        char[] cArr2 = new char[i2];
        this.sbuf = cArr2;
        this.text.getChars(i, i2 + i, cArr2, 0);
        return cArr2;
    }

    public final boolean isBlankInput() {
        int i = 0;
        while (true) {
            char cCharAt = charAt(i);
            boolean z = true;
            if (cCharAt == 26) {
                return true;
            }
            if (cCharAt > ' ' || (cCharAt != ' ' && cCharAt != '\n' && cCharAt != '\r' && cCharAt != '\t' && cCharAt != '\f' && cCharAt != '\b')) {
                z = false;
            }
            if (!z) {
                return false;
            }
            i++;
        }
    }

    final void skipWhitespace() {
        while (true) {
            char c = this.ch;
            if (c > '/') {
                return;
            }
            if (c == ' ' || c == '\r' || c == '\n' || c == '\t' || c == '\f' || c == '\b') {
                next();
            } else if (c != '/') {
                return;
            } else {
                skipComment();
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:79:0x0141  */
    /* JADX WARN: Removed duplicated region for block: B:80:0x0145  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final void scanNumber() {
        /*
            Method dump skipped, instruction units count: 329
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alibaba.fastjson.parser.JSONLexer.scanNumber():void");
    }

    public boolean scanBoolean() {
        boolean z = false;
        int i = 1;
        if (this.text.startsWith(RequestConstant.FALSE, this.bp)) {
            i = 5;
        } else if (this.text.startsWith(RequestConstant.TRUE, this.bp)) {
            z = true;
            i = 4;
        } else {
            char c = this.ch;
            if (c == '1') {
                z = true;
            } else if (c != '0') {
                this.matchStat = -1;
                return false;
            }
        }
        int i2 = this.bp + i;
        this.bp = i2;
        this.ch = charAt(i2);
        return z;
    }

    public final Number scanNumberValue() {
        long j;
        boolean z;
        Number numberValueOf;
        boolean z2;
        char c;
        Number numberValueOf2;
        int i = this.bp;
        this.np = 0;
        boolean z3 = true;
        if (this.ch == '-') {
            j = Long.MIN_VALUE;
            this.np = 0 + 1;
            int i2 = i + 1;
            this.bp = i2;
            this.ch = i2 >= this.len ? EOI : this.text.charAt(i2);
            z = true;
        } else {
            j = -9223372036854775807L;
            z = false;
        }
        long j2 = 0;
        boolean z4 = false;
        while (true) {
            char c2 = this.ch;
            if (c2 < '0' || c2 > '9') {
                break;
            }
            int i3 = c2 - '0';
            if (j2 < -922337203685477580L) {
                z4 = true;
            }
            long j3 = j2 * 10;
            long j4 = i3;
            if (j3 < j + j4) {
                z4 = true;
            }
            j2 = j3 - j4;
            this.np++;
            int i4 = this.bp + 1;
            this.bp = i4;
            this.ch = i4 >= this.len ? EOI : this.text.charAt(i4);
        }
        if (!z) {
            j2 = -j2;
        }
        char c3 = this.ch;
        if (c3 == 'L') {
            this.np++;
            next();
            numberValueOf = Long.valueOf(j2);
        } else if (c3 == 'S') {
            this.np++;
            next();
            numberValueOf = Short.valueOf((short) j2);
        } else if (c3 == 'B') {
            this.np++;
            next();
            numberValueOf = Byte.valueOf((byte) j2);
        } else if (c3 == 'F') {
            this.np++;
            next();
            numberValueOf = Float.valueOf(j2);
        } else if (c3 == 'D') {
            this.np++;
            next();
            numberValueOf = Double.valueOf(j2);
        } else {
            numberValueOf = null;
        }
        if (this.ch == '.') {
            this.np++;
            int i5 = this.bp + 1;
            this.bp = i5;
            this.ch = i5 >= this.len ? EOI : this.text.charAt(i5);
            while (true) {
                char c4 = this.ch;
                if (c4 < '0' || c4 > '9') {
                    break;
                }
                this.np++;
                int i6 = this.bp + 1;
                this.bp = i6;
                this.ch = i6 >= this.len ? EOI : this.text.charAt(i6);
            }
            z2 = true;
        } else {
            z2 = false;
        }
        char c5 = this.ch;
        if (c5 == 'e' || c5 == 'E') {
            this.np++;
            int i7 = this.bp + 1;
            this.bp = i7;
            char cCharAt = i7 >= this.len ? EOI : this.text.charAt(i7);
            this.ch = cCharAt;
            if (cCharAt == '+' || cCharAt == '-') {
                this.np++;
                int i8 = this.bp + 1;
                this.bp = i8;
                this.ch = i8 >= this.len ? EOI : this.text.charAt(i8);
            }
            while (true) {
                char c6 = this.ch;
                if (c6 < '0' || c6 > '9') {
                    break;
                }
                this.np++;
                int i9 = this.bp + 1;
                this.bp = i9;
                this.ch = i9 >= this.len ? EOI : this.text.charAt(i9);
            }
            char c7 = this.ch;
            if (c7 == 'D' || c7 == 'F') {
                this.np++;
                c = this.ch;
                next();
            } else {
                c = 0;
            }
        } else {
            c = 0;
            z3 = false;
        }
        if (!z2 && !z3) {
            if (z4) {
                int i10 = this.bp;
                char[] cArr = new char[i10 - i];
                this.text.getChars(i, i10, cArr, 0);
                numberValueOf = new BigInteger(new String(cArr));
            }
            if (numberValueOf != null) {
                return numberValueOf;
            }
            if (j2 > -2147483648L && j2 < 2147483647L) {
                return Integer.valueOf((int) j2);
            }
            return Long.valueOf(j2);
        }
        int i11 = this.bp - i;
        if (c != 0) {
            i11--;
        }
        char[] cArr2 = new char[i11];
        this.text.getChars(i, i11 + i, cArr2, 0);
        if (!z3 && (this.features & Feature.UseBigDecimal.mask) != 0) {
            return new BigDecimal(cArr2);
        }
        String str = new String(cArr2);
        try {
            if (c == 'F') {
                numberValueOf2 = Float.valueOf(str);
            } else {
                numberValueOf2 = Double.valueOf(Double.parseDouble(str));
            }
            return numberValueOf2;
        } catch (NumberFormatException e) {
            throw new JSONException(e.getMessage() + ", " + info(), e);
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:28:0x00c3, code lost:
    
        if (r0 != false) goto L37;
     */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x00c6, code lost:
    
        return -r5;
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:?, code lost:
    
        return r5;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final long scanLongValue() {
        /*
            r13 = this;
            r0 = 0
            r13.np = r0
            char r1 = r13.ch
            r2 = 1
            r3 = 45
            if (r1 != r3) goto L3f
            r0 = -9223372036854775808
            r3 = 0
            int r3 = r3 + r2
            r13.np = r3
            int r3 = r13.bp
            int r3 = r3 + r2
            r13.bp = r3
            int r4 = r13.len
            if (r3 >= r4) goto L24
            java.lang.String r4 = r13.text
            char r3 = r4.charAt(r3)
            r13.ch = r3
            r3 = r0
            r0 = 1
            goto L44
        L24:
            com.alibaba.fastjson.JSONException r0 = new com.alibaba.fastjson.JSONException
            java.lang.StringBuilder r1 = new java.lang.StringBuilder
            r1.<init>()
            java.lang.String r2 = "syntax error, "
            r1.append(r2)
            java.lang.String r2 = r13.info()
            r1.append(r2)
            java.lang.String r1 = r1.toString()
            r0.<init>(r1)
            throw r0
        L3f:
            r3 = -9223372036854775807(0x8000000000000001, double:-4.9E-324)
        L44:
            r5 = 0
        L46:
            char r1 = r13.ch
            r7 = 48
            if (r1 < r7) goto Lc3
            r7 = 57
            if (r1 > r7) goto Lc3
            int r1 = r1 + (-48)
            r7 = -922337203685477580(0xf333333333333334, double:-8.390303882365713E246)
            java.lang.String r9 = ", "
            java.lang.String r10 = "error long value, "
            int r11 = (r5 > r7 ? 1 : (r5 == r7 ? 0 : -1))
            if (r11 < 0) goto La4
            r7 = 10
            long r5 = r5 * r7
            long r7 = (long) r1
            long r11 = r3 + r7
            int r1 = (r5 > r11 ? 1 : (r5 == r11 ? 0 : -1))
            if (r1 < 0) goto L85
            long r5 = r5 - r7
            int r1 = r13.np
            int r1 = r1 + r2
            r13.np = r1
            int r1 = r13.bp
            int r1 = r1 + r2
            r13.bp = r1
            int r7 = r13.len
            if (r1 < r7) goto L7c
            r1 = 26
            goto L82
        L7c:
            java.lang.String r7 = r13.text
            char r1 = r7.charAt(r1)
        L82:
            r13.ch = r1
            goto L46
        L85:
            com.alibaba.fastjson.JSONException r0 = new com.alibaba.fastjson.JSONException
            java.lang.StringBuilder r1 = new java.lang.StringBuilder
            r1.<init>()
            r1.append(r10)
            r1.append(r5)
            r1.append(r9)
            java.lang.String r2 = r13.info()
            r1.append(r2)
            java.lang.String r1 = r1.toString()
            r0.<init>(r1)
            throw r0
        La4:
            com.alibaba.fastjson.JSONException r0 = new com.alibaba.fastjson.JSONException
            java.lang.StringBuilder r1 = new java.lang.StringBuilder
            r1.<init>()
            r1.append(r10)
            r1.append(r5)
            r1.append(r9)
            java.lang.String r2 = r13.info()
            r1.append(r2)
            java.lang.String r1 = r1.toString()
            r0.<init>(r1)
            throw r0
        Lc3:
            if (r0 != 0) goto Lc6
            long r5 = -r5
        Lc6:
            return r5
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alibaba.fastjson.parser.JSONLexer.scanLongValue():long");
    }

    /* JADX WARN: Removed duplicated region for block: B:11:0x002c  */
    /* JADX WARN: Removed duplicated region for block: B:33:0x0077  */
    /* JADX WARN: Removed duplicated region for block: B:38:0x0087  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:26:0x005e -> B:8:0x0026). Please report as a decompilation issue!!! */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final long longValue() throws java.lang.NumberFormatException {
        /*
            r13 = this;
            int r0 = r13.np
            int r1 = r13.sp
            int r1 = r1 + r0
            char r2 = r13.charAt(r0)
            r3 = 1
            r4 = 45
            if (r2 != r4) goto L14
            r4 = -9223372036854775808
            int r0 = r0 + 1
            r2 = 1
            goto L1a
        L14:
            r4 = -9223372036854775807(0x8000000000000001, double:-4.9E-324)
            r2 = 0
        L1a:
            if (r0 >= r1) goto L28
            int r6 = r0 + 1
            char r0 = r13.charAt(r0)
            int r0 = r0 + (-48)
            int r0 = -r0
            long r7 = (long) r0
        L26:
            r0 = r6
            goto L2a
        L28:
            r7 = 0
        L2a:
            if (r0 >= r1) goto L75
            int r6 = r0 + 1
            int r9 = r13.len
            if (r0 < r9) goto L35
            r0 = 26
            goto L3b
        L35:
            java.lang.String r9 = r13.text
            char r0 = r9.charAt(r0)
        L3b:
            r9 = 76
            if (r0 == r9) goto L74
            r9 = 83
            if (r0 == r9) goto L74
            r9 = 66
            if (r0 != r9) goto L48
            goto L74
        L48:
            int r0 = r0 + (-48)
            r9 = -922337203685477580(0xf333333333333334, double:-8.390303882365713E246)
            int r11 = (r7 > r9 ? 1 : (r7 == r9 ? 0 : -1))
            if (r11 < 0) goto L6a
            r9 = 10
            long r7 = r7 * r9
            long r9 = (long) r0
            long r11 = r4 + r9
            int r0 = (r7 > r11 ? 1 : (r7 == r11 ? 0 : -1))
            if (r0 < 0) goto L60
            long r7 = r7 - r9
            goto L26
        L60:
            java.lang.NumberFormatException r0 = new java.lang.NumberFormatException
            java.lang.String r1 = r13.numberString()
            r0.<init>(r1)
            throw r0
        L6a:
            java.lang.NumberFormatException r0 = new java.lang.NumberFormatException
            java.lang.String r1 = r13.numberString()
            r0.<init>(r1)
            throw r0
        L74:
            r0 = r6
        L75:
            if (r2 == 0) goto L87
            int r1 = r13.np
            int r1 = r1 + r3
            if (r0 <= r1) goto L7d
            return r7
        L7d:
            java.lang.NumberFormatException r0 = new java.lang.NumberFormatException
            java.lang.String r1 = r13.numberString()
            r0.<init>(r1)
            throw r0
        L87:
            long r0 = -r7
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alibaba.fastjson.parser.JSONLexer.longValue():long");
    }

    public final Number decimalValue(boolean z) {
        char cCharAt = charAt((this.np + this.sp) - 1);
        try {
            if (cCharAt == 'F') {
                return Float.valueOf(Float.parseFloat(numberString()));
            }
            if (cCharAt == 'D') {
                return Double.valueOf(Double.parseDouble(numberString()));
            }
            if (z) {
                return decimalValue();
            }
            return Double.valueOf(Double.parseDouble(numberString()));
        } catch (NumberFormatException e) {
            throw new JSONException(e.getMessage() + ", " + info());
        }
    }

    public final BigDecimal decimalValue() {
        return new BigDecimal(numberString());
    }

    public boolean matchField(char[] cArr) {
        if (!charArrayCompare(cArr)) {
            return false;
        }
        int length = this.bp + cArr.length;
        this.bp = length;
        if (length >= this.len) {
            throw new JSONException("unclosed str, " + info());
        }
        char cCharAt = this.text.charAt(length);
        this.ch = cCharAt;
        char cCharAt2 = EOI;
        if (cCharAt == '{') {
            int i = this.bp + 1;
            this.bp = i;
            if (i < this.len) {
                cCharAt2 = this.text.charAt(i);
            }
            this.ch = cCharAt2;
            this.token = 12;
        } else if (cCharAt == '[') {
            int i2 = this.bp + 1;
            this.bp = i2;
            if (i2 < this.len) {
                cCharAt2 = this.text.charAt(i2);
            }
            this.ch = cCharAt2;
            this.token = 14;
        } else {
            nextToken();
        }
        return true;
    }

    private boolean charArrayCompare(char[] cArr) {
        int length = cArr.length;
        if (this.bp + length > this.len) {
            return false;
        }
        for (int i = 0; i < length; i++) {
            if (cArr[i] != this.text.charAt(this.bp + i)) {
                return false;
            }
        }
        return true;
    }

    public int scanFieldInt(char[] cArr) {
        boolean z;
        int i;
        char cCharAt;
        this.matchStat = 0;
        if (!charArrayCompare(cArr)) {
            this.matchStat = -2;
            return 0;
        }
        int length = cArr.length;
        int i2 = length + 1;
        char cCharAt2 = charAt(this.bp + length);
        char cCharAt3 = EOI;
        if (cCharAt2 == '\"') {
            int i3 = i2 + 1;
            int i4 = this.bp + i2;
            cCharAt2 = i4 >= this.len ? EOI : this.text.charAt(i4);
            i2 = i3;
            z = true;
        } else {
            z = false;
        }
        if (cCharAt2 < '0' || cCharAt2 > '9') {
            this.matchStat = -1;
            return 0;
        }
        int i5 = cCharAt2 - '0';
        while (true) {
            i = i2 + 1;
            cCharAt = charAt(this.bp + i2);
            if (cCharAt < '0' || cCharAt > '9') {
                break;
            }
            i5 = (i5 * 10) + (cCharAt - '0');
            i2 = i;
        }
        if (cCharAt == '.') {
            this.matchStat = -1;
            return 0;
        }
        if (cCharAt == '\"') {
            if (!z) {
                this.matchStat = -1;
                return 0;
            }
            int i6 = i + 1;
            int i7 = this.bp + i;
            i = i6;
            cCharAt = i7 >= this.len ? EOI : this.text.charAt(i7);
        }
        if (i5 < 0) {
            this.matchStat = -1;
            return 0;
        }
        if (cCharAt == ',') {
            int i8 = this.bp + (i - 1);
            this.bp = i8;
            int i9 = i8 + 1;
            this.bp = i9;
            if (i9 < this.len) {
                cCharAt3 = this.text.charAt(i9);
            }
            this.ch = cCharAt3;
            this.matchStat = 3;
            this.token = 16;
            return i5;
        }
        if (cCharAt == '}') {
            int i10 = i + 1;
            char cCharAt4 = charAt(this.bp + i);
            if (cCharAt4 == ',') {
                this.token = 16;
                int i11 = this.bp + (i10 - 1);
                this.bp = i11;
                int i12 = i11 + 1;
                this.bp = i12;
                if (i12 < this.len) {
                    cCharAt3 = this.text.charAt(i12);
                }
                this.ch = cCharAt3;
            } else if (cCharAt4 == ']') {
                this.token = 15;
                int i13 = this.bp + (i10 - 1);
                this.bp = i13;
                int i14 = i13 + 1;
                this.bp = i14;
                if (i14 < this.len) {
                    cCharAt3 = this.text.charAt(i14);
                }
                this.ch = cCharAt3;
            } else if (cCharAt4 == '}') {
                this.token = 13;
                int i15 = this.bp + (i10 - 1);
                this.bp = i15;
                int i16 = i15 + 1;
                this.bp = i16;
                if (i16 < this.len) {
                    cCharAt3 = this.text.charAt(i16);
                }
                this.ch = cCharAt3;
            } else if (cCharAt4 == 26) {
                this.token = 20;
                this.bp += i10 - 1;
                this.ch = EOI;
            } else {
                this.matchStat = -1;
                return 0;
            }
            this.matchStat = 4;
            return i5;
        }
        this.matchStat = -1;
        return 0;
    }

    public long scanFieldLong(char[] cArr) {
        int i;
        char cCharAt;
        boolean z = false;
        this.matchStat = 0;
        if (!charArrayCompare(cArr)) {
            this.matchStat = -2;
            return 0L;
        }
        int length = cArr.length;
        int i2 = length + 1;
        int i3 = this.bp + length;
        char cCharAt2 = i3 >= this.len ? EOI : this.text.charAt(i3);
        if (cCharAt2 == '\"') {
            int i4 = i2 + 1;
            int i5 = this.bp + i2;
            i2 = i4;
            cCharAt2 = i5 >= this.len ? EOI : this.text.charAt(i5);
            z = true;
        }
        if (cCharAt2 < '0' || cCharAt2 > '9') {
            this.matchStat = -1;
            return 0L;
        }
        long j = cCharAt2 - '0';
        while (true) {
            i = i2 + 1;
            int i6 = this.bp + i2;
            cCharAt = i6 >= this.len ? EOI : this.text.charAt(i6);
            if (cCharAt < '0' || cCharAt > '9') {
                break;
            }
            j = (j * 10) + ((long) (cCharAt - '0'));
            i2 = i;
        }
        if (cCharAt == '.') {
            this.matchStat = -1;
            return 0L;
        }
        if (cCharAt == '\"') {
            if (!z) {
                this.matchStat = -1;
                return 0L;
            }
            int i7 = i + 1;
            int i8 = this.bp + i;
            i = i7;
            cCharAt = i8 >= this.len ? EOI : this.text.charAt(i8);
        }
        if (j < 0) {
            this.matchStat = -1;
            return 0L;
        }
        if (cCharAt == ',') {
            int i9 = this.bp + (i - 1);
            this.bp = i9;
            int i10 = i9 + 1;
            this.bp = i10;
            this.ch = i10 >= this.len ? EOI : this.text.charAt(i10);
            this.matchStat = 3;
            this.token = 16;
            return j;
        }
        if (cCharAt == '}') {
            int i11 = i + 1;
            char cCharAt3 = charAt(this.bp + i);
            if (cCharAt3 == ',') {
                this.token = 16;
                int i12 = this.bp + (i11 - 1);
                this.bp = i12;
                int i13 = i12 + 1;
                this.bp = i13;
                this.ch = i13 >= this.len ? EOI : this.text.charAt(i13);
            } else if (cCharAt3 == ']') {
                this.token = 15;
                int i14 = this.bp + (i11 - 1);
                this.bp = i14;
                int i15 = i14 + 1;
                this.bp = i15;
                this.ch = i15 >= this.len ? EOI : this.text.charAt(i15);
            } else if (cCharAt3 == '}') {
                this.token = 13;
                int i16 = this.bp + (i11 - 1);
                this.bp = i16;
                int i17 = i16 + 1;
                this.bp = i17;
                this.ch = i17 >= this.len ? EOI : this.text.charAt(i17);
            } else if (cCharAt3 == 26) {
                this.token = 20;
                this.bp += i11 - 1;
                this.ch = EOI;
            } else {
                this.matchStat = -1;
                return 0L;
            }
            this.matchStat = 4;
            return j;
        }
        this.matchStat = -1;
        return 0L;
    }

    public String scanFieldString(char[] cArr) {
        String str;
        this.matchStat = 0;
        if (!charArrayCompare(cArr)) {
            this.matchStat = -2;
            return this.stringDefaultValue;
        }
        int length = cArr.length;
        int i = length + 1;
        int i2 = this.bp + length;
        if (i2 >= this.len) {
            throw new JSONException("unclosed str, " + info());
        }
        if (this.text.charAt(i2) != '\"') {
            this.matchStat = -1;
            return this.stringDefaultValue;
        }
        int i3 = this.bp + i;
        int iIndexOf = this.text.indexOf(34, i3);
        if (iIndexOf == -1) {
            throw new JSONException("unclosed str, " + info());
        }
        if (V6) {
            str = this.text.substring(i3, iIndexOf);
        } else {
            int i4 = iIndexOf - i3;
            str = new String(sub_chars(this.bp + i, i4), 0, i4);
        }
        if (str.indexOf(92) != -1) {
            boolean z = false;
            while (true) {
                int i5 = iIndexOf - 1;
                int i6 = 0;
                while (i5 >= 0 && this.text.charAt(i5) == '\\') {
                    i6++;
                    i5--;
                    z = true;
                }
                if (i6 % 2 == 0) {
                    break;
                }
                iIndexOf = this.text.indexOf(34, iIndexOf + 1);
            }
            int i7 = iIndexOf - i3;
            char[] cArrSub_chars = sub_chars(this.bp + i, i7);
            if (z) {
                str = readString(cArrSub_chars, i7);
            } else {
                str = new String(cArrSub_chars, 0, i7);
                if (str.indexOf(92) != -1) {
                    str = readString(cArrSub_chars, i7);
                }
            }
        }
        int i8 = iIndexOf + 1;
        int i9 = this.len;
        char cCharAt = EOI;
        char cCharAt2 = i8 >= i9 ? EOI : this.text.charAt(i8);
        if (cCharAt2 == ',') {
            this.bp = i8;
            int i10 = i8 + 1;
            this.bp = i10;
            if (i10 < this.len) {
                cCharAt = this.text.charAt(i10);
            }
            this.ch = cCharAt;
            this.matchStat = 3;
            this.token = 16;
            return str;
        }
        if (cCharAt2 == '}') {
            int i11 = i8 + 1;
            char cCharAt3 = charAt(i11);
            if (cCharAt3 == ',') {
                this.token = 16;
                this.bp = i11;
                next();
            } else if (cCharAt3 == ']') {
                this.token = 15;
                this.bp = i11;
                next();
            } else if (cCharAt3 == '}') {
                this.token = 13;
                this.bp = i11;
                next();
            } else if (cCharAt3 == 26) {
                this.token = 20;
                this.bp = i11;
                this.ch = EOI;
            } else {
                this.matchStat = -1;
                return this.stringDefaultValue;
            }
            this.matchStat = 4;
            return str;
        }
        this.matchStat = -1;
        return this.stringDefaultValue;
    }

    /* JADX WARN: Removed duplicated region for block: B:22:0x0063  */
    /* JADX WARN: Removed duplicated region for block: B:28:0x007f  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public boolean scanFieldBoolean(char[] r12) {
        /*
            Method dump skipped, instruction units count: 253
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alibaba.fastjson.parser.JSONLexer.scanFieldBoolean(char[]):boolean");
    }

    public final float scanFieldFloat(char[] cArr) {
        int i;
        char cCharAt;
        this.matchStat = 0;
        if (!charArrayCompare(cArr)) {
            this.matchStat = -2;
            return 0.0f;
        }
        int length = cArr.length;
        int i2 = length + 1;
        char cCharAt2 = charAt(this.bp + length);
        if (cCharAt2 >= '0' && cCharAt2 <= '9') {
            while (true) {
                i = i2 + 1;
                cCharAt = charAt(this.bp + i2);
                if (cCharAt < '0' || cCharAt > '9') {
                    break;
                }
                i2 = i;
            }
            if (cCharAt == '.') {
                int i3 = i + 1;
                char cCharAt3 = charAt(this.bp + i);
                if (cCharAt3 < '0' || cCharAt3 > '9') {
                    this.matchStat = -1;
                    return 0.0f;
                }
                while (true) {
                    i = i3 + 1;
                    cCharAt = charAt(this.bp + i3);
                    if (cCharAt < '0' || cCharAt > '9') {
                        break;
                    }
                    i3 = i;
                }
            }
            float f = Float.parseFloat(subString(cArr.length + this.bp, ((r3 + i) - r9) - 1));
            if (cCharAt == ',') {
                this.bp += i - 1;
                next();
                this.matchStat = 3;
                this.token = 16;
                return f;
            }
            if (cCharAt == '}') {
                int i4 = i + 1;
                char cCharAt4 = charAt(this.bp + i);
                if (cCharAt4 == ',') {
                    this.token = 16;
                    this.bp += i4 - 1;
                    next();
                } else if (cCharAt4 == ']') {
                    this.token = 15;
                    this.bp += i4 - 1;
                    next();
                } else if (cCharAt4 == '}') {
                    this.token = 13;
                    this.bp += i4 - 1;
                    next();
                } else if (cCharAt4 == 26) {
                    this.bp += i4 - 1;
                    this.token = 20;
                    this.ch = EOI;
                } else {
                    this.matchStat = -1;
                    return 0.0f;
                }
                this.matchStat = 4;
                return f;
            }
            this.matchStat = -1;
            return 0.0f;
        }
        this.matchStat = -1;
        return 0.0f;
    }

    /* JADX WARN: Removed duplicated region for block: B:37:0x007b A[ADDED_TO_REGION] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:38:0x007d -> B:34:0x006e). Please report as a decompilation issue!!! */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final double scanFieldDouble(char[] r11) {
        /*
            Method dump skipped, instruction units count: 267
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alibaba.fastjson.parser.JSONLexer.scanFieldDouble(char[]):double");
    }

    public String scanFieldSymbol(char[] cArr, SymbolTable symbolTable) {
        int i = 0;
        this.matchStat = 0;
        if (!charArrayCompare(cArr)) {
            this.matchStat = -2;
            return null;
        }
        int length = cArr.length;
        int i2 = length + 1;
        if (charAt(this.bp + length) != '\"') {
            this.matchStat = -1;
            return null;
        }
        while (true) {
            int i3 = i2 + 1;
            char cCharAt = charAt(this.bp + i2);
            if (cCharAt == '\"') {
                String strAddSymbol = symbolTable.addSymbol(this.text, cArr.length + this.bp + 1, ((r1 + i3) - r8) - 1, i);
                int i4 = i3 + 1;
                char cCharAt2 = charAt(this.bp + i3);
                char cCharAt3 = EOI;
                if (cCharAt2 == ',') {
                    int i5 = this.bp + (i4 - 1);
                    this.bp = i5;
                    int i6 = i5 + 1;
                    this.bp = i6;
                    if (i6 < this.len) {
                        cCharAt3 = this.text.charAt(i6);
                    }
                    this.ch = cCharAt3;
                    this.matchStat = 3;
                    return strAddSymbol;
                }
                if (cCharAt2 == '}') {
                    int i7 = i4 + 1;
                    char cCharAt4 = charAt(this.bp + i4);
                    if (cCharAt4 == ',') {
                        this.token = 16;
                        this.bp += i7 - 1;
                        next();
                    } else if (cCharAt4 == ']') {
                        this.token = 15;
                        this.bp += i7 - 1;
                        next();
                    } else if (cCharAt4 == '}') {
                        this.token = 13;
                        this.bp += i7 - 1;
                        next();
                    } else if (cCharAt4 == 26) {
                        this.token = 20;
                        this.bp += i7 - 1;
                        this.ch = EOI;
                    } else {
                        this.matchStat = -1;
                        return null;
                    }
                    this.matchStat = 4;
                    return strAddSymbol;
                }
                this.matchStat = -1;
                return null;
            }
            i = (i * 31) + cCharAt;
            if (cCharAt == '\\') {
                this.matchStat = -1;
                return null;
            }
            i2 = i3;
        }
    }

    public boolean scanISO8601DateIfMatch(boolean z) {
        int i;
        int i2;
        int i3;
        char c;
        char cCharAt;
        int i4;
        char cCharAt2;
        int i5;
        int i6;
        char cCharAt3;
        int length = this.text.length();
        int i7 = this.bp;
        int i8 = length - i7;
        if (!z && i8 > 13 && this.text.startsWith("/Date(", i7) && charAt((this.bp + i8) - 1) == '/' && charAt((this.bp + i8) - 2) == ')') {
            int i9 = -1;
            for (int i10 = 6; i10 < i8; i10++) {
                char cCharAt4 = charAt(this.bp + i10);
                if (cCharAt4 != '+') {
                    if (cCharAt4 < '0' || cCharAt4 > '9') {
                        break;
                    }
                } else {
                    i9 = i10;
                }
            }
            if (i9 == -1) {
                return false;
            }
            int i11 = this.bp + 6;
            long j = Long.parseLong(subString(i11, i9 - i11));
            Calendar calendar = Calendar.getInstance(this.timeZone, this.locale);
            this.calendar = calendar;
            calendar.setTimeInMillis(j);
            this.token = 5;
            return true;
        }
        if (i8 == 8 || i8 == 14 || i8 == 17) {
            int i12 = 0;
            if (z) {
                return false;
            }
            char cCharAt5 = charAt(this.bp);
            char cCharAt6 = charAt(this.bp + 1);
            char cCharAt7 = charAt(this.bp + 2);
            char cCharAt8 = charAt(this.bp + 3);
            char cCharAt9 = charAt(this.bp + 4);
            char cCharAt10 = charAt(this.bp + 5);
            char cCharAt11 = charAt(this.bp + 6);
            char cCharAt12 = charAt(this.bp + 7);
            if (!checkDate(cCharAt5, cCharAt6, cCharAt7, cCharAt8, cCharAt9, cCharAt10, cCharAt11, cCharAt12)) {
                return false;
            }
            setCalendar(cCharAt5, cCharAt6, cCharAt7, cCharAt8, cCharAt9, cCharAt10, cCharAt11, cCharAt12);
            if (i8 != 8) {
                char cCharAt13 = charAt(this.bp + 8);
                char cCharAt14 = charAt(this.bp + 9);
                char cCharAt15 = charAt(this.bp + 10);
                char cCharAt16 = charAt(this.bp + 11);
                char cCharAt17 = charAt(this.bp + 12);
                char cCharAt18 = charAt(this.bp + 13);
                if (!checkTime(cCharAt13, cCharAt14, cCharAt15, cCharAt16, cCharAt17, cCharAt18)) {
                    return false;
                }
                if (i8 == 17) {
                    char cCharAt19 = charAt(this.bp + 14);
                    char cCharAt20 = charAt(this.bp + 15);
                    char cCharAt21 = charAt(this.bp + 16);
                    c = '0';
                    if (cCharAt19 < '0' || cCharAt19 > '9' || cCharAt20 < '0' || cCharAt20 > '9' || cCharAt21 < '0' || cCharAt21 > '9') {
                        return false;
                    }
                    i12 = ((cCharAt19 - '0') * 100) + ((cCharAt20 - '0') * 10) + (cCharAt21 - '0');
                } else {
                    c = '0';
                }
                i3 = (cCharAt14 - c) + ((cCharAt13 - c) * 10);
                i2 = ((cCharAt17 - '0') * 10) + (cCharAt18 - '0');
                int i13 = i12;
                i12 = ((cCharAt15 - c) * 10) + (cCharAt16 - c);
                i = i13;
            } else {
                i = 0;
                i2 = 0;
                i3 = 0;
            }
            this.calendar.set(11, i3);
            this.calendar.set(12, i12);
            this.calendar.set(13, i2);
            this.calendar.set(14, i);
            this.token = 5;
            return true;
        }
        if (i8 < 10 || charAt(this.bp + 4) != '-' || charAt(this.bp + 7) != '-') {
            return false;
        }
        char cCharAt22 = charAt(this.bp);
        char cCharAt23 = charAt(this.bp + 1);
        char cCharAt24 = charAt(this.bp + 2);
        char cCharAt25 = charAt(this.bp + 3);
        char cCharAt26 = charAt(this.bp + 5);
        char cCharAt27 = charAt(this.bp + 6);
        char cCharAt28 = charAt(this.bp + 8);
        char cCharAt29 = charAt(this.bp + 9);
        if (!checkDate(cCharAt22, cCharAt23, cCharAt24, cCharAt25, cCharAt26, cCharAt27, cCharAt28, cCharAt29)) {
            return false;
        }
        setCalendar(cCharAt22, cCharAt23, cCharAt24, cCharAt25, cCharAt26, cCharAt27, cCharAt28, cCharAt29);
        char cCharAt30 = charAt(this.bp + 10);
        if (cCharAt30 != 'T' && (cCharAt30 != ' ' || z)) {
            if (cCharAt30 != '\"' && cCharAt30 != 26) {
                return false;
            }
            this.calendar.set(11, 0);
            this.calendar.set(12, 0);
            this.calendar.set(13, 0);
            this.calendar.set(14, 0);
            int i14 = this.bp + 10;
            this.bp = i14;
            this.ch = charAt(i14);
            this.token = 5;
            return true;
        }
        if (i8 < 19 || charAt(this.bp + 13) != ':' || charAt(this.bp + 16) != ':') {
            return false;
        }
        char cCharAt31 = charAt(this.bp + 11);
        char cCharAt32 = charAt(this.bp + 12);
        char cCharAt33 = charAt(this.bp + 14);
        char cCharAt34 = charAt(this.bp + 15);
        char cCharAt35 = charAt(this.bp + 17);
        char cCharAt36 = charAt(this.bp + 18);
        if (!checkTime(cCharAt31, cCharAt32, cCharAt33, cCharAt34, cCharAt35, cCharAt36)) {
            return false;
        }
        this.calendar.set(11, ((cCharAt31 - '0') * 10) + (cCharAt32 - '0'));
        this.calendar.set(12, ((cCharAt33 - '0') * 10) + (cCharAt34 - '0'));
        this.calendar.set(13, ((cCharAt35 - '0') * 10) + (cCharAt36 - '0'));
        char cCharAt37 = charAt(this.bp + 19);
        if (cCharAt37 != '.') {
            this.calendar.set(14, 0);
            int i15 = this.bp + 19;
            this.bp = i15;
            this.ch = charAt(i15);
            this.token = 5;
            if (cCharAt37 == 'Z' && this.calendar.getTimeZone().getRawOffset() != 0) {
                String[] availableIDs = TimeZone.getAvailableIDs(0);
                if (availableIDs.length > 0) {
                    this.calendar.setTimeZone(TimeZone.getTimeZone(availableIDs[0]));
                }
            }
            return true;
        }
        if (i8 >= 23 && (cCharAt = charAt(this.bp + 20)) >= '0' && cCharAt <= '9') {
            int i16 = digits[cCharAt];
            char cCharAt38 = charAt(this.bp + 21);
            if (cCharAt38 < '0' || cCharAt38 > '9') {
                i4 = 1;
            } else {
                i16 = (i16 * 10) + digits[cCharAt38];
                i4 = 2;
            }
            if (i4 == 2 && (cCharAt3 = charAt(this.bp + 22)) >= '0' && cCharAt3 <= '9') {
                i16 = (i16 * 10) + digits[cCharAt3];
                i4 = 3;
            }
            this.calendar.set(14, i16);
            char cCharAt39 = charAt(this.bp + 20 + i4);
            if (cCharAt39 == '+' || cCharAt39 == '-') {
                char cCharAt40 = charAt(this.bp + 20 + i4 + 1);
                if (cCharAt40 >= '0' && cCharAt40 <= '1' && (cCharAt2 = charAt(this.bp + 20 + i4 + 2)) >= '0' && cCharAt2 <= '9') {
                    char cCharAt41 = charAt(this.bp + 20 + i4 + 3);
                    if (cCharAt41 == ':') {
                        if (charAt(this.bp + 20 + i4 + 4) != '0' || charAt(this.bp + 20 + i4 + 5) != '0') {
                            return false;
                        }
                        i5 = 6;
                    } else if (cCharAt41 != '0') {
                        i5 = 3;
                    } else {
                        if (charAt(this.bp + 20 + i4 + 4) != '0') {
                            return false;
                        }
                        i5 = 5;
                    }
                    int[] iArr = digits;
                    int i17 = ((iArr[cCharAt40] * 10) + iArr[cCharAt2]) * 3600 * 1000;
                    if (cCharAt39 == '-') {
                        i17 = -i17;
                    }
                    if (this.calendar.getTimeZone().getRawOffset() != i17) {
                        String[] availableIDs2 = TimeZone.getAvailableIDs(i17);
                        if (availableIDs2.length > 0) {
                            this.calendar.setTimeZone(TimeZone.getTimeZone(availableIDs2[0]));
                        }
                    }
                    i6 = i5;
                }
            } else if (cCharAt39 == 'Z') {
                if (this.calendar.getTimeZone().getRawOffset() != 0) {
                    String[] availableIDs3 = TimeZone.getAvailableIDs(0);
                    if (availableIDs3.length > 0) {
                        this.calendar.setTimeZone(TimeZone.getTimeZone(availableIDs3[0]));
                    }
                }
                i6 = 1;
            } else {
                i6 = 0;
            }
            int i18 = i4 + 20 + i6;
            char cCharAt42 = charAt(this.bp + i18);
            if (cCharAt42 != 26 && cCharAt42 != '\"') {
                return false;
            }
            int i19 = this.bp + i18;
            this.bp = i19;
            this.ch = charAt(i19);
            this.token = 5;
            return true;
        }
        return false;
    }

    private void setCalendar(char c, char c2, char c3, char c4, char c5, char c6, char c7, char c8) {
        Calendar calendar = Calendar.getInstance(this.timeZone, this.locale);
        this.calendar = calendar;
        calendar.set(1, ((c - '0') * 1000) + ((c2 - '0') * 100) + ((c3 - '0') * 10) + (c4 - '0'));
        this.calendar.set(2, (((c5 - '0') * 10) + (c6 - '0')) - 1);
        this.calendar.set(5, ((c7 - '0') * 10) + (c8 - '0'));
    }

    public static final byte[] decodeFast(char[] cArr, int i, int i2) {
        int i3;
        int i4 = 0;
        if (i2 == 0) {
            return new byte[0];
        }
        int i5 = (i + i2) - 1;
        while (i < i5 && IA[cArr[i]] < 0) {
            i++;
        }
        while (i5 > 0 && IA[cArr[i5]] < 0) {
            i5--;
        }
        int i6 = cArr[i5] == '=' ? cArr[i5 + (-1)] == '=' ? 2 : 1 : 0;
        int i7 = (i5 - i) + 1;
        if (i2 > 76) {
            i3 = (cArr[76] == '\r' ? i7 / 78 : 0) << 1;
        } else {
            i3 = 0;
        }
        int i8 = (((i7 - i3) * 6) >> 3) - i6;
        byte[] bArr = new byte[i8];
        int i9 = (i8 / 3) * 3;
        int i10 = 0;
        int i11 = 0;
        while (i10 < i9) {
            int[] iArr = IA;
            int i12 = i + 1;
            int i13 = i12 + 1;
            int i14 = (iArr[cArr[i]] << 18) | (iArr[cArr[i12]] << 12);
            int i15 = i13 + 1;
            int i16 = i14 | (iArr[cArr[i13]] << 6);
            int i17 = i15 + 1;
            int i18 = i16 | iArr[cArr[i15]];
            int i19 = i10 + 1;
            bArr[i10] = (byte) (i18 >> 16);
            int i20 = i19 + 1;
            bArr[i19] = (byte) (i18 >> 8);
            int i21 = i20 + 1;
            bArr[i20] = (byte) i18;
            if (i3 <= 0 || (i11 = i11 + 1) != 19) {
                i = i17;
            } else {
                i = i17 + 2;
                i11 = 0;
            }
            i10 = i21;
        }
        if (i10 < i8) {
            int i22 = 0;
            while (i <= i5 - i6) {
                i4 |= IA[cArr[i]] << (18 - (i22 * 6));
                i22++;
                i++;
            }
            int i23 = 16;
            while (i10 < i8) {
                bArr[i10] = (byte) (i4 >> i23);
                i23 -= 8;
                i10++;
            }
        }
        return bArr;
    }

    public static final byte[] decodeFast(String str, int i, int i2) {
        int i3;
        int i4 = 0;
        if (i2 == 0) {
            return new byte[0];
        }
        int i5 = (i + i2) - 1;
        while (i < i5 && IA[str.charAt(i)] < 0) {
            i++;
        }
        while (i5 > 0 && IA[str.charAt(i5)] < 0) {
            i5--;
        }
        int i6 = str.charAt(i5) == '=' ? str.charAt(i5 + (-1)) == '=' ? 2 : 1 : 0;
        int i7 = (i5 - i) + 1;
        if (i2 > 76) {
            i3 = (str.charAt(76) == '\r' ? i7 / 78 : 0) << 1;
        } else {
            i3 = 0;
        }
        int i8 = (((i7 - i3) * 6) >> 3) - i6;
        byte[] bArr = new byte[i8];
        int i9 = (i8 / 3) * 3;
        int i10 = 0;
        int i11 = 0;
        while (i10 < i9) {
            int i12 = i + 1;
            int i13 = i12 + 1;
            int i14 = (IA[str.charAt(i)] << 18) | (IA[str.charAt(i12)] << 12);
            int i15 = i13 + 1;
            int i16 = i14 | (IA[str.charAt(i13)] << 6);
            int i17 = i15 + 1;
            int i18 = i16 | IA[str.charAt(i15)];
            int i19 = i10 + 1;
            bArr[i10] = (byte) (i18 >> 16);
            int i20 = i19 + 1;
            bArr[i19] = (byte) (i18 >> 8);
            int i21 = i20 + 1;
            bArr[i20] = (byte) i18;
            if (i3 <= 0 || (i11 = i11 + 1) != 19) {
                i = i17;
            } else {
                i = i17 + 2;
                i11 = 0;
            }
            i10 = i21;
        }
        if (i10 < i8) {
            int i22 = 0;
            while (i <= i5 - i6) {
                i4 |= IA[str.charAt(i)] << (18 - (i22 * 6));
                i22++;
                i++;
            }
            int i23 = 16;
            while (i10 < i8) {
                bArr[i10] = (byte) (i4 >> i23);
                i23 -= 8;
                i10++;
            }
        }
        return bArr;
    }

    public static final byte[] decodeFast(String str) {
        int i;
        int length = str.length();
        int i2 = 0;
        if (length == 0) {
            return new byte[0];
        }
        int i3 = length - 1;
        int i4 = 0;
        while (i4 < i3 && IA[str.charAt(i4) & 255] < 0) {
            i4++;
        }
        while (i3 > 0 && IA[str.charAt(i3) & 255] < 0) {
            i3--;
        }
        int i5 = str.charAt(i3) == '=' ? str.charAt(i3 + (-1)) == '=' ? 2 : 1 : 0;
        int i6 = (i3 - i4) + 1;
        if (length > 76) {
            i = (str.charAt(76) == '\r' ? i6 / 78 : 0) << 1;
        } else {
            i = 0;
        }
        int i7 = (((i6 - i) * 6) >> 3) - i5;
        byte[] bArr = new byte[i7];
        int i8 = (i7 / 3) * 3;
        int i9 = 0;
        int i10 = 0;
        while (i9 < i8) {
            int i11 = i4 + 1;
            int i12 = i11 + 1;
            int i13 = (IA[str.charAt(i4)] << 18) | (IA[str.charAt(i11)] << 12);
            int i14 = i12 + 1;
            int i15 = i13 | (IA[str.charAt(i12)] << 6);
            int i16 = i14 + 1;
            int i17 = i15 | IA[str.charAt(i14)];
            int i18 = i9 + 1;
            bArr[i9] = (byte) (i17 >> 16);
            int i19 = i18 + 1;
            bArr[i18] = (byte) (i17 >> 8);
            int i20 = i19 + 1;
            bArr[i19] = (byte) i17;
            if (i <= 0 || (i10 = i10 + 1) != 19) {
                i4 = i16;
            } else {
                i4 = i16 + 2;
                i10 = 0;
            }
            i9 = i20;
        }
        if (i9 < i7) {
            int i21 = 0;
            while (i4 <= i3 - i5) {
                i2 |= IA[str.charAt(i4)] << (18 - (i21 * 6));
                i21++;
                i4++;
            }
            int i22 = 16;
            while (i9 < i7) {
                bArr[i9] = (byte) (i2 >> i22);
                i22 -= 8;
                i9++;
            }
        }
        return bArr;
    }
}
