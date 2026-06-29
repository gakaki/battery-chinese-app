package com.alibaba.fastjson.parser;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONException;
import com.alibaba.fastjson.util.ASMUtils;
import com.alibaba.fastjson.util.IOUtils;
import com.alibaba.fastjson.util.TypeUtils;
import com.taobao.weex.common.WXRequest;
import java.math.BigDecimal;
import java.math.MathContext;
import java.util.Calendar;
import java.util.Collection;
import java.util.Date;
import java.util.SimpleTimeZone;
import java.util.TimeZone;

/* JADX INFO: loaded from: classes.dex */
public final class JSONScanner extends JSONLexerBase {
    private final int len;
    private final String text;

    static boolean checkDate(char c, char c2, char c3, char c4, char c5, char c6, int i, int i2) {
        if (c >= '0' && c <= '9' && c2 >= '0' && c2 <= '9' && c3 >= '0' && c3 <= '9' && c4 >= '0' && c4 <= '9') {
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

    private boolean checkTime(char c, char c2, char c3, char c4, char c5, char c6) {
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

    public JSONScanner(String str) {
        this(str, JSON.DEFAULT_PARSER_FEATURE);
    }

    public JSONScanner(String str, int i) {
        super(i);
        this.text = str;
        this.len = str.length();
        this.f75bp = -1;
        next();
        if (this.f76ch == 65279) {
            next();
        }
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    public final char charAt(int i) {
        return i >= this.len ? JSONLexer.EOI : this.text.charAt(i);
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase, com.alibaba.fastjson.parser.JSONLexer
    public final char next() {
        int i = this.f75bp + 1;
        this.f75bp = i;
        char cCharAt = i >= this.len ? JSONLexer.EOI : this.text.charAt(i);
        this.f76ch = cCharAt;
        return cCharAt;
    }

    public JSONScanner(char[] cArr, int i) {
        this(cArr, i, JSON.DEFAULT_PARSER_FEATURE);
    }

    public JSONScanner(char[] cArr, int i, int i2) {
        this(new String(cArr, 0, i), i2);
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    protected final void copyTo(int i, int i2, char[] cArr) {
        this.text.getChars(i, i2 + i, cArr, 0);
    }

    static boolean charArrayCompare(String str, int i, char[] cArr) {
        int length = cArr.length;
        if (length + i > str.length()) {
            return false;
        }
        for (int i2 = 0; i2 < length; i2++) {
            if (cArr[i2] != str.charAt(i + i2)) {
                return false;
            }
        }
        return true;
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    public final boolean charArrayCompare(char[] cArr) {
        return charArrayCompare(this.text, this.f75bp, cArr);
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    public final int indexOf(char c, int i) {
        return this.text.indexOf(c, i);
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    public final String addSymbol(int i, int i2, int i3, SymbolTable symbolTable) {
        return symbolTable.addSymbol(this.text, i, i2, i3);
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase, com.alibaba.fastjson.parser.JSONLexer
    public byte[] bytesValue() {
        if (this.token == 26) {
            int i = this.f77np + 1;
            int i2 = this.f78sp;
            if (i2 % 2 != 0) {
                throw new JSONException("illegal state. " + i2);
            }
            int i3 = i2 / 2;
            byte[] bArr = new byte[i3];
            for (int i4 = 0; i4 < i3; i4++) {
                int i5 = (i4 * 2) + i;
                char cCharAt = this.text.charAt(i5);
                char cCharAt2 = this.text.charAt(i5 + 1);
                char c = '0';
                int i6 = cCharAt - (cCharAt <= '9' ? '0' : '7');
                if (cCharAt2 > '9') {
                    c = '7';
                }
                bArr[i4] = (byte) ((i6 << 4) | (cCharAt2 - c));
            }
            return bArr;
        }
        if (!this.hasSpecial) {
            return IOUtils.decodeBase64(this.text, this.f77np + 1, this.f78sp);
        }
        return IOUtils.decodeBase64(new String(this.sbuf, 0, this.f78sp));
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase, com.alibaba.fastjson.parser.JSONLexer
    public final String stringVal() {
        if (!this.hasSpecial) {
            return subString(this.f77np + 1, this.f78sp);
        }
        return new String(this.sbuf, 0, this.f78sp);
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    public final String subString(int i, int i2) {
        if (ASMUtils.IS_ANDROID) {
            if (i2 < this.sbuf.length) {
                this.text.getChars(i, i + i2, this.sbuf, 0);
                return new String(this.sbuf, 0, i2);
            }
            char[] cArr = new char[i2];
            this.text.getChars(i, i2 + i, cArr, 0);
            return new String(cArr);
        }
        return this.text.substring(i, i2 + i);
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    public final char[] sub_chars(int i, int i2) {
        if (ASMUtils.IS_ANDROID && i2 < this.sbuf.length) {
            this.text.getChars(i, i2 + i, this.sbuf, 0);
            return this.sbuf;
        }
        char[] cArr = new char[i2];
        this.text.getChars(i, i2 + i, cArr, 0);
        return cArr;
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase, com.alibaba.fastjson.parser.JSONLexer
    public final String numberString() {
        char cCharAt = charAt((this.f77np + this.f78sp) - 1);
        int i = this.f78sp;
        if (cCharAt == 'L' || cCharAt == 'S' || cCharAt == 'B' || cCharAt == 'F' || cCharAt == 'D') {
            i--;
        }
        return subString(this.f77np, i);
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase, com.alibaba.fastjson.parser.JSONLexer
    public final BigDecimal decimalValue() {
        char cCharAt = charAt((this.f77np + this.f78sp) - 1);
        int i = this.f78sp;
        if (cCharAt == 'L' || cCharAt == 'S' || cCharAt == 'B' || cCharAt == 'F' || cCharAt == 'D') {
            i--;
        }
        if (i > 65535) {
            throw new JSONException("decimal overflow");
        }
        int i2 = this.f77np;
        if (i < this.sbuf.length) {
            this.text.getChars(i2, i2 + i, this.sbuf, 0);
            return new BigDecimal(this.sbuf, 0, i, MathContext.UNLIMITED);
        }
        char[] cArr = new char[i];
        this.text.getChars(i2, i2 + i, cArr, 0);
        return new BigDecimal(cArr, 0, i, MathContext.UNLIMITED);
    }

    public boolean scanISO8601DateIfMatch() {
        return scanISO8601DateIfMatch(true);
    }

    public boolean scanISO8601DateIfMatch(boolean z) {
        return scanISO8601DateIfMatch(z, this.len - this.f75bp);
    }

    private boolean scanISO8601DateIfMatch(boolean z, int i) {
        char cCharAt;
        char c;
        char c2;
        char c3;
        int i2;
        int i3;
        int i4;
        int i5;
        char c4;
        char c5;
        char cCharAt2;
        char c6;
        char c7;
        char c8;
        int i6;
        char c9;
        char c10;
        char c11;
        char c12;
        char c13;
        int i7;
        char c14;
        char c15;
        int i8;
        int i9;
        char cCharAt3;
        char cCharAt4;
        char cCharAt5;
        char cCharAt6;
        char cCharAt7;
        char cCharAt8;
        if (i < 8) {
            return false;
        }
        char cCharAt9 = charAt(this.f75bp);
        char cCharAt10 = charAt(this.f75bp + 1);
        char cCharAt11 = charAt(this.f75bp + 2);
        int i10 = 3;
        char cCharAt12 = charAt(this.f75bp + 3);
        char cCharAt13 = charAt(this.f75bp + 4);
        char cCharAt14 = charAt(this.f75bp + 5);
        char cCharAt15 = charAt(this.f75bp + 6);
        char cCharAt16 = charAt(this.f75bp + 7);
        if (!z) {
            if (i > 13) {
                char cCharAt17 = charAt((this.f75bp + i) - 1);
                char cCharAt18 = charAt((this.f75bp + i) - 2);
                if (cCharAt9 == '/' && cCharAt10 == 'D' && cCharAt11 == 'a' && cCharAt12 == 't' && cCharAt13 == 'e' && cCharAt14 == '(' && cCharAt17 == '/' && cCharAt18 == ')') {
                    int i11 = -1;
                    for (int i12 = 6; i12 < i; i12++) {
                        char cCharAt19 = charAt(this.f75bp + i12);
                        if (cCharAt19 != '+') {
                            if (cCharAt19 < '0' || cCharAt19 > '9') {
                                break;
                            }
                        } else {
                            i11 = i12;
                        }
                    }
                    if (i11 == -1) {
                        return false;
                    }
                    int i13 = this.f75bp + 6;
                    long j = Long.parseLong(subString(i13, (this.f75bp + i11) - i13));
                    this.calendar = Calendar.getInstance(this.timeZone, this.locale);
                    this.calendar.setTimeInMillis(j);
                    this.token = 5;
                    return true;
                }
            }
        }
        if (i == 8 || i == 14 || ((i == 16 && ((cCharAt8 = charAt(this.f75bp + 10)) == 'T' || cCharAt8 == ' ')) || (i == 17 && charAt(this.f75bp + 6) != '-'))) {
            if (z) {
                return false;
            }
            char cCharAt20 = charAt(this.f75bp + 8);
            boolean z2 = cCharAt13 == '-' && cCharAt16 == '-';
            boolean z3 = z2 && i == 16;
            boolean z4 = z2 && i == 17;
            if (z4 || z3) {
                cCharAt = charAt(this.f75bp + 9);
                c = cCharAt14;
                c2 = cCharAt15;
                c3 = cCharAt20;
            } else if (cCharAt13 == '-' && cCharAt15 == '-') {
                c2 = cCharAt14;
                cCharAt = cCharAt16;
                c = '0';
                c3 = '0';
            } else {
                c = cCharAt13;
                c2 = cCharAt14;
                c3 = cCharAt15;
                cCharAt = cCharAt16;
            }
            if (!checkDate(cCharAt9, cCharAt10, cCharAt11, cCharAt12, c, c2, c3, cCharAt)) {
                return false;
            }
            setCalendar(cCharAt9, cCharAt10, cCharAt11, cCharAt12, c, c2, c3, cCharAt);
            if (i != 8) {
                char cCharAt21 = charAt(this.f75bp + 9);
                char cCharAt22 = charAt(this.f75bp + 10);
                char cCharAt23 = charAt(this.f75bp + 11);
                char cCharAt24 = charAt(this.f75bp + 12);
                char cCharAt25 = charAt(this.f75bp + 13);
                if ((z4 && cCharAt22 == 'T' && cCharAt25 == ':' && charAt(this.f75bp + 16) == 'Z') || (z3 && ((cCharAt22 == ' ' || cCharAt22 == 'T') && cCharAt25 == ':'))) {
                    char cCharAt26 = charAt(this.f75bp + 14);
                    cCharAt2 = charAt(this.f75bp + 15);
                    c5 = cCharAt26;
                    c7 = cCharAt23;
                    c4 = cCharAt24;
                    c8 = '0';
                    c6 = '0';
                } else {
                    c4 = cCharAt21;
                    c5 = cCharAt22;
                    cCharAt2 = cCharAt23;
                    c6 = cCharAt25;
                    c7 = cCharAt20;
                    c8 = cCharAt24;
                }
                if (!checkTime(c7, c4, c5, cCharAt2, c8, c6)) {
                    return false;
                }
                if (i != 17 || z4) {
                    i6 = 0;
                } else {
                    char cCharAt27 = charAt(this.f75bp + 14);
                    char cCharAt28 = charAt(this.f75bp + 15);
                    char cCharAt29 = charAt(this.f75bp + 16);
                    if (cCharAt27 < '0' || cCharAt27 > '9' || cCharAt28 < '0' || cCharAt28 > '9' || cCharAt29 < '0' || cCharAt29 > '9') {
                        return false;
                    }
                    i6 = ((cCharAt27 - '0') * 100) + ((cCharAt28 - '0') * 10) + (cCharAt29 - '0');
                }
                i3 = ((c8 - '0') * 10) + (c6 - '0');
                i5 = ((c7 - '0') * 10) + (c4 - '0');
                i4 = i6;
                i2 = ((c5 - '0') * 10) + (cCharAt2 - '0');
            } else {
                i2 = 0;
                i3 = 0;
                i4 = 0;
                i5 = 0;
            }
            this.calendar.set(11, i5);
            this.calendar.set(12, i2);
            this.calendar.set(13, i3);
            this.calendar.set(14, i4);
            this.token = 5;
            return true;
        }
        if (i < 9) {
            return false;
        }
        char cCharAt30 = charAt(this.f75bp + 8);
        char cCharAt31 = charAt(this.f75bp + 9);
        if ((cCharAt13 == '-' && cCharAt16 == '-') || (cCharAt13 == '/' && cCharAt16 == '/')) {
            if (cCharAt31 == ' ') {
                c9 = cCharAt14;
                c10 = cCharAt12;
                c11 = cCharAt9;
                c12 = cCharAt10;
                c13 = '0';
                i7 = 9;
                cCharAt10 = cCharAt30;
                c15 = cCharAt15;
                c14 = cCharAt11;
            } else {
                c10 = cCharAt12;
                c11 = cCharAt9;
                i7 = 10;
                c13 = cCharAt30;
                c15 = cCharAt15;
                c14 = cCharAt11;
                c9 = cCharAt14;
                c12 = cCharAt10;
                cCharAt10 = cCharAt31;
            }
        } else if (cCharAt13 == '-' && cCharAt15 == '-') {
            if (cCharAt30 == ' ') {
                c14 = cCharAt11;
                c15 = cCharAt14;
                c11 = cCharAt9;
                c12 = cCharAt10;
                c9 = '0';
                i7 = 8;
                cCharAt10 = cCharAt16;
                c10 = cCharAt12;
                c13 = '0';
            } else {
                c14 = cCharAt11;
                c11 = cCharAt9;
                c9 = '0';
                i7 = 9;
                c15 = cCharAt14;
                c12 = cCharAt10;
                cCharAt10 = cCharAt30;
                c13 = cCharAt16;
                c10 = cCharAt12;
            }
        } else if ((cCharAt11 == '.' && cCharAt14 == '.') || (cCharAt11 == '-' && cCharAt14 == '-')) {
            c12 = cCharAt16;
            c10 = cCharAt31;
            c9 = cCharAt12;
            c13 = cCharAt9;
            i7 = 10;
            c15 = cCharAt13;
            c11 = cCharAt15;
            c14 = cCharAt30;
        } else if (cCharAt30 == 'T') {
            c9 = cCharAt13;
            c15 = cCharAt14;
            c11 = cCharAt9;
            c12 = cCharAt10;
            i7 = 8;
            cCharAt10 = cCharAt16;
            c10 = cCharAt12;
            c13 = cCharAt15;
            c14 = cCharAt11;
        } else {
            if (cCharAt13 != 24180 && cCharAt13 != 45380) {
                return false;
            }
            if (cCharAt16 != 26376 && cCharAt16 != 50900) {
                if (cCharAt15 != 26376 && cCharAt15 != 50900) {
                    return false;
                }
                if (cCharAt30 == 26085 || cCharAt30 == 51068) {
                    c14 = cCharAt11;
                    c15 = cCharAt14;
                    c11 = cCharAt9;
                    c12 = cCharAt10;
                    c9 = '0';
                    i7 = 10;
                    cCharAt10 = cCharAt16;
                    c10 = cCharAt12;
                    c13 = '0';
                } else {
                    if (cCharAt31 != 26085 && cCharAt31 != 51068) {
                        return false;
                    }
                    c14 = cCharAt11;
                    c11 = cCharAt9;
                    c9 = '0';
                    i7 = 10;
                    c15 = cCharAt14;
                    c12 = cCharAt10;
                    cCharAt10 = cCharAt30;
                    c13 = cCharAt16;
                    c10 = cCharAt12;
                }
            } else if (cCharAt31 == 26085 || cCharAt31 == 51068) {
                c9 = cCharAt14;
                c10 = cCharAt12;
                c11 = cCharAt9;
                c12 = cCharAt10;
                c13 = '0';
                i7 = 10;
                cCharAt10 = cCharAt30;
                c15 = cCharAt15;
                c14 = cCharAt11;
            } else {
                if (charAt(this.f75bp + 10) != 26085 && charAt(this.f75bp + 10) != 51068) {
                    return false;
                }
                c10 = cCharAt12;
                c11 = cCharAt9;
                i7 = 11;
                c13 = cCharAt30;
                c15 = cCharAt15;
                c14 = cCharAt11;
                c9 = cCharAt14;
                c12 = cCharAt10;
                cCharAt10 = cCharAt31;
            }
        }
        if (!checkDate(c11, c12, c14, c10, c9, c15, c13, cCharAt10)) {
            return false;
        }
        setCalendar(c11, c12, c14, c10, c9, c15, c13, cCharAt10);
        char cCharAt32 = charAt(this.f75bp + i7);
        char c16 = 'T';
        if (cCharAt32 == 'T') {
            if (i == 16 && i7 == 8 && charAt(this.f75bp + 15) == 'Z') {
                char cCharAt33 = charAt(this.f75bp + i7 + 1);
                char cCharAt34 = charAt(this.f75bp + i7 + 2);
                char cCharAt35 = charAt(this.f75bp + i7 + 3);
                char cCharAt36 = charAt(this.f75bp + i7 + 4);
                char cCharAt37 = charAt(this.f75bp + i7 + 5);
                char cCharAt38 = charAt(this.f75bp + i7 + 6);
                if (!checkTime(cCharAt33, cCharAt34, cCharAt35, cCharAt36, cCharAt37, cCharAt38)) {
                    return false;
                }
                setTime(cCharAt33, cCharAt34, cCharAt35, cCharAt36, cCharAt37, cCharAt38);
                this.calendar.set(14, 0);
                if (this.calendar.getTimeZone().getRawOffset() != 0) {
                    String[] availableIDs = TimeZone.getAvailableIDs(0);
                    if (availableIDs.length > 0) {
                        this.calendar.setTimeZone(TimeZone.getTimeZone(availableIDs[0]));
                    }
                }
                this.token = 5;
                return true;
            }
            c16 = 'T';
        }
        if (cCharAt32 != c16 && (cCharAt32 != ' ' || z)) {
            if (cCharAt32 == '\"' || cCharAt32 == 26 || cCharAt32 == 26085 || cCharAt32 == 51068) {
                this.calendar.set(11, 0);
                this.calendar.set(12, 0);
                this.calendar.set(13, 0);
                this.calendar.set(14, 0);
                int i14 = this.f75bp + i7;
                this.f75bp = i14;
                this.f76ch = charAt(i14);
                this.token = 5;
                return true;
            }
            if ((cCharAt32 != '+' && cCharAt32 != '-') || this.len != i7 + 6 || charAt(this.f75bp + i7 + 3) != ':' || charAt(this.f75bp + i7 + 4) != '0' || charAt(this.f75bp + i7 + 5) != '0') {
                return false;
            }
            setTime('0', '0', '0', '0', '0', '0');
            this.calendar.set(14, 0);
            setTimeZone(cCharAt32, charAt(this.f75bp + i7 + 1), charAt(this.f75bp + i7 + 2));
            return true;
        }
        if (i < i7 + 9 || charAt(this.f75bp + i7 + 3) != ':' || charAt(this.f75bp + i7 + 6) != ':') {
            return false;
        }
        char cCharAt39 = charAt(this.f75bp + i7 + 1);
        char cCharAt40 = charAt(this.f75bp + i7 + 2);
        char cCharAt41 = charAt(this.f75bp + i7 + 4);
        char cCharAt42 = charAt(this.f75bp + i7 + 5);
        char cCharAt43 = charAt(this.f75bp + i7 + 7);
        char cCharAt44 = charAt(this.f75bp + i7 + 8);
        if (!checkTime(cCharAt39, cCharAt40, cCharAt41, cCharAt42, cCharAt43, cCharAt44)) {
            return false;
        }
        setTime(cCharAt39, cCharAt40, cCharAt41, cCharAt42, cCharAt43, cCharAt44);
        if (charAt(this.f75bp + i7 + 9) == '.') {
            int i15 = i7 + 11;
            if (i < i15 || (cCharAt5 = charAt(this.f75bp + i7 + 10)) < '0' || cCharAt5 > '9') {
                return false;
            }
            int i16 = cCharAt5 - '0';
            if (i <= i15 || (cCharAt7 = charAt(this.f75bp + i7 + 11)) < '0' || cCharAt7 > '9') {
                i8 = 1;
            } else {
                i16 = (i16 * 10) + (cCharAt7 - '0');
                i8 = 2;
            }
            if (i8 != 2 || (cCharAt6 = charAt(this.f75bp + i7 + 12)) < '0' || cCharAt6 > '9') {
                i9 = i16;
            } else {
                i9 = (cCharAt6 - '0') + (i16 * 10);
                i8 = 3;
            }
        } else {
            i8 = -1;
            i9 = 0;
        }
        this.calendar.set(14, i9);
        char cCharAt45 = charAt(this.f75bp + i7 + 10 + i8);
        if (cCharAt45 == ' ') {
            i8++;
            cCharAt45 = charAt(this.f75bp + i7 + 10 + i8);
        }
        char c17 = cCharAt45;
        if (c17 == '+' || c17 == '-') {
            char cCharAt46 = charAt(this.f75bp + i7 + 10 + i8 + 1);
            if (cCharAt46 < '0' || cCharAt46 > '1' || (cCharAt3 = charAt(this.f75bp + i7 + 10 + i8 + 2)) < '0' || cCharAt3 > '9') {
                return false;
            }
            char cCharAt47 = charAt(this.f75bp + i7 + 10 + i8 + 3);
            char c18 = '3';
            if (cCharAt47 == ':') {
                char cCharAt48 = charAt(this.f75bp + i7 + 10 + i8 + 4);
                cCharAt4 = charAt(this.f75bp + i7 + 10 + i8 + 5);
                if (cCharAt48 == '4' && cCharAt4 == '5') {
                    if (cCharAt46 != '1' || (cCharAt3 != '2' && cCharAt3 != '3')) {
                        if (cCharAt46 != '0') {
                            return false;
                        }
                        if (cCharAt3 != '5' && cCharAt3 != '8') {
                            return false;
                        }
                    }
                } else if ((cCharAt48 != '0' && cCharAt48 != '3') || cCharAt4 != '0') {
                    return false;
                }
                c18 = cCharAt48;
                i10 = 6;
            } else {
                if (cCharAt47 == '0') {
                    char cCharAt49 = charAt(this.f75bp + i7 + 10 + i8 + 4);
                    if (cCharAt49 != '0' && cCharAt49 != '3') {
                        return false;
                    }
                    c18 = cCharAt49;
                } else {
                    if (cCharAt47 != '3' || charAt(this.f75bp + i7 + 10 + i8 + 4) != '0') {
                        if (cCharAt47 == '4' && charAt(this.f75bp + i7 + 10 + i8 + 4) == '5') {
                            c18 = '4';
                            cCharAt4 = '5';
                        } else {
                            c18 = '0';
                            cCharAt4 = '0';
                        }
                    }
                    i10 = 5;
                }
                cCharAt4 = '0';
                i10 = 5;
            }
            setTimeZone(c17, cCharAt46, cCharAt3, c18, cCharAt4);
        } else if (c17 == 'Z') {
            if (this.calendar.getTimeZone().getRawOffset() != 0) {
                String[] availableIDs2 = TimeZone.getAvailableIDs(0);
                if (availableIDs2.length > 0) {
                    this.calendar.setTimeZone(TimeZone.getTimeZone(availableIDs2[0]));
                }
            }
            i10 = 1;
        } else {
            i10 = 0;
        }
        int i17 = i7 + 10 + i8 + i10;
        char cCharAt50 = charAt(this.f75bp + i17);
        if (cCharAt50 != 26 && cCharAt50 != '\"') {
            return false;
        }
        int i18 = this.f75bp + i17;
        this.f75bp = i18;
        this.f76ch = charAt(i18);
        this.token = 5;
        return true;
    }

    protected void setTime(char c, char c2, char c3, char c4, char c5, char c6) {
        this.calendar.set(11, ((c - '0') * 10) + (c2 - '0'));
        this.calendar.set(12, ((c3 - '0') * 10) + (c4 - '0'));
        this.calendar.set(13, ((c5 - '0') * 10) + (c6 - '0'));
    }

    protected void setTimeZone(char c, char c2, char c3) {
        setTimeZone(c, c2, c3, '0', '0');
    }

    protected void setTimeZone(char c, char c2, char c3, char c4, char c5) {
        int i = ((((c2 - '0') * 10) + (c3 - '0')) * 3600000) + ((((c4 - '0') * 10) + (c5 - '0')) * WXRequest.DEFAULT_TIMEOUT_MS);
        if (c == '-') {
            i = -i;
        }
        if (this.calendar.getTimeZone().getRawOffset() != i) {
            this.calendar.setTimeZone(new SimpleTimeZone(i, Integer.toString(i)));
        }
    }

    private void setCalendar(char c, char c2, char c3, char c4, char c5, char c6, char c7, char c8) {
        this.calendar = Calendar.getInstance(this.timeZone, this.locale);
        this.calendar.set(1, ((c - '0') * 1000) + ((c2 - '0') * 100) + ((c3 - '0') * 10) + (c4 - '0'));
        this.calendar.set(2, (((c5 - '0') * 10) + (c6 - '0')) - 1);
        this.calendar.set(5, ((c7 - '0') * 10) + (c8 - '0'));
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    public boolean isEOF() {
        if (this.f75bp != this.len) {
            return this.f76ch == 26 && this.f75bp + 1 >= this.len;
        }
        return true;
    }

    /* JADX WARN: Code restructure failed: missing block: B:32:0x0065, code lost:
    
        if (r12 != '.') goto L35;
     */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x0067, code lost:
    
        r14.matchStat = -1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x0069, code lost:
    
        return 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x006a, code lost:
    
        if (r4 >= 0) goto L38;
     */
    /* JADX WARN: Code restructure failed: missing block: B:36:0x006c, code lost:
    
        r14.matchStat = -1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x006e, code lost:
    
        return 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:38:0x006f, code lost:
    
        if (r7 == false) goto L89;
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x0071, code lost:
    
        if (r12 == '\"') goto L42;
     */
    /* JADX WARN: Code restructure failed: missing block: B:40:0x0073, code lost:
    
        r14.matchStat = -1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:41:0x0075, code lost:
    
        return 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:42:0x0076, code lost:
    
        r15 = r15 + 2;
        r12 = charAt(r11);
     */
    /* JADX WARN: Code restructure failed: missing block: B:43:0x007c, code lost:
    
        r11 = r15;
     */
    /* JADX WARN: Code restructure failed: missing block: B:45:0x0081, code lost:
    
        if (r12 == ',') goto L87;
     */
    /* JADX WARN: Code restructure failed: missing block: B:46:0x0083, code lost:
    
        if (r12 != '}') goto L48;
     */
    /* JADX WARN: Code restructure failed: missing block: B:49:0x008a, code lost:
    
        if (isWhitespace(r12) == false) goto L86;
     */
    /* JADX WARN: Code restructure failed: missing block: B:50:0x008c, code lost:
    
        r15 = r11 + 1;
        r12 = charAt(r11);
     */
    /* JADX WARN: Code restructure failed: missing block: B:51:0x0093, code lost:
    
        r14.matchStat = -1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:52:0x0095, code lost:
    
        return 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:53:0x0096, code lost:
    
        r11 = r11 - 1;
        r14.f75bp = r11;
     */
    /* JADX WARN: Code restructure failed: missing block: B:54:0x009b, code lost:
    
        if (r12 != ',') goto L59;
     */
    /* JADX WARN: Code restructure failed: missing block: B:55:0x009d, code lost:
    
        r15 = r14.f75bp + 1;
        r14.f75bp = r15;
        r14.f76ch = charAt(r15);
        r14.matchStat = 3;
        r14.token = 16;
     */
    /* JADX WARN: Code restructure failed: missing block: B:56:0x00ad, code lost:
    
        if (r3 == false) goto L95;
     */
    /* JADX WARN: Code restructure failed: missing block: B:58:0x00b0, code lost:
    
        return -r4;
     */
    /* JADX WARN: Code restructure failed: missing block: B:59:0x00b1, code lost:
    
        if (r12 != '}') goto L77;
     */
    /* JADX WARN: Code restructure failed: missing block: B:60:0x00b3, code lost:
    
        r14.f75bp = r11;
        r8 = r14.f75bp + 1;
        r14.f75bp = r8;
        r8 = charAt(r8);
     */
    /* JADX WARN: Code restructure failed: missing block: B:61:0x00be, code lost:
    
        if (r8 != ',') goto L63;
     */
    /* JADX WARN: Code restructure failed: missing block: B:62:0x00c0, code lost:
    
        r14.token = 16;
        r15 = r14.f75bp + 1;
        r14.f75bp = r15;
        r14.f76ch = charAt(r15);
     */
    /* JADX WARN: Code restructure failed: missing block: B:64:0x00d0, code lost:
    
        if (r8 != ']') goto L66;
     */
    /* JADX WARN: Code restructure failed: missing block: B:65:0x00d2, code lost:
    
        r14.token = 15;
        r15 = r14.f75bp + 1;
        r14.f75bp = r15;
        r14.f76ch = charAt(r15);
     */
    /* JADX WARN: Code restructure failed: missing block: B:66:0x00e2, code lost:
    
        if (r8 != '}') goto L68;
     */
    /* JADX WARN: Code restructure failed: missing block: B:67:0x00e4, code lost:
    
        r14.token = 13;
        r15 = r14.f75bp + 1;
        r14.f75bp = r15;
        r14.f76ch = charAt(r15);
     */
    /* JADX WARN: Code restructure failed: missing block: B:69:0x00f6, code lost:
    
        if (r8 != 26) goto L72;
     */
    /* JADX WARN: Code restructure failed: missing block: B:70:0x00f8, code lost:
    
        r14.token = 20;
     */
    /* JADX WARN: Code restructure failed: missing block: B:71:0x00fc, code lost:
    
        r14.matchStat = 4;
     */
    /* JADX WARN: Code restructure failed: missing block: B:73:0x0104, code lost:
    
        if (isWhitespace(r8) == false) goto L93;
     */
    /* JADX WARN: Code restructure failed: missing block: B:74:0x0106, code lost:
    
        r8 = r14.f75bp + 1;
        r14.f75bp = r8;
        r8 = charAt(r8);
     */
    /* JADX WARN: Code restructure failed: missing block: B:75:0x0110, code lost:
    
        r14.f75bp = r1;
        r14.f76ch = r2;
        r14.matchStat = -1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:76:0x0116, code lost:
    
        return 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:77:0x0117, code lost:
    
        if (r3 == false) goto L96;
     */
    /* JADX WARN: Code restructure failed: missing block: B:79:0x011a, code lost:
    
        return -r4;
     */
    /* JADX WARN: Code restructure failed: missing block: B:82:0x007c, code lost:
    
        r11 = r15;
     */
    /* JADX WARN: Code restructure failed: missing block: B:95:?, code lost:
    
        return r4;
     */
    /* JADX WARN: Code restructure failed: missing block: B:96:?, code lost:
    
        return r4;
     */
    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public int scanFieldInt(char[] cArr) {
        this.matchStat = 0;
        int i = this.f75bp;
        char c = this.f76ch;
        if (!charArrayCompare(this.text, this.f75bp, cArr)) {
            this.matchStat = -2;
            return 0;
        }
        int length = this.f75bp + cArr.length;
        int i2 = length + 1;
        char cCharAt = charAt(length);
        boolean z = cCharAt == '\"';
        if (z) {
            cCharAt = charAt(i2);
            i2 = length + 2;
        }
        boolean z2 = cCharAt == '-';
        if (z2) {
            cCharAt = charAt(i2);
            i2++;
        }
        if (cCharAt < '0' || cCharAt > '9') {
            this.matchStat = -1;
            return 0;
        }
        int i3 = cCharAt - '0';
        while (true) {
            int i4 = i2 + 1;
            char cCharAt2 = charAt(i2);
            if (cCharAt2 < '0' || cCharAt2 > '9') {
                break;
            }
            int i5 = i3 * 10;
            if (i5 < i3) {
                this.matchStat = -1;
                return 0;
            }
            i3 = i5 + (cCharAt2 - '0');
            i2 = i4;
        }
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    public String scanFieldString(char[] cArr) {
        this.matchStat = 0;
        int i = this.f75bp;
        char c = this.f76ch;
        while (!charArrayCompare(this.text, this.f75bp, cArr)) {
            if (isWhitespace(this.f76ch)) {
                next();
                while (isWhitespace(this.f76ch)) {
                    next();
                }
            } else {
                this.matchStat = -2;
                return stringDefaultValue();
            }
        }
        int length = this.f75bp + cArr.length;
        int i2 = length + 1;
        char cCharAt = charAt(length);
        int i3 = 0;
        if (cCharAt != '\"') {
            while (isWhitespace(cCharAt)) {
                i3++;
                int i4 = i2 + 1;
                char cCharAt2 = charAt(i2);
                i2 = i4;
                cCharAt = cCharAt2;
            }
            if (cCharAt != '\"') {
                this.matchStat = -1;
                return stringDefaultValue();
            }
        }
        int iIndexOf = indexOf('\"', i2);
        if (iIndexOf == -1) {
            throw new JSONException("unclosed str");
        }
        String strSubString = subString(i2, iIndexOf - i2);
        if (strSubString.indexOf(92) != -1) {
            while (true) {
                int i5 = 0;
                for (int i6 = iIndexOf - 1; i6 >= 0 && charAt(i6) == '\\'; i6--) {
                    i5++;
                }
                if (i5 % 2 == 0) {
                    break;
                }
                iIndexOf = indexOf('\"', iIndexOf + 1);
            }
            int length2 = iIndexOf - (((this.f75bp + cArr.length) + 1) + i3);
            strSubString = readString(sub_chars(this.f75bp + cArr.length + 1 + i3, length2), length2);
        }
        if ((this.features & Feature.TrimStringFieldValue.mask) != 0) {
            strSubString = strSubString.trim();
        }
        char cCharAt3 = charAt(iIndexOf + 1);
        while (cCharAt3 != ',' && cCharAt3 != '}') {
            if (isWhitespace(cCharAt3)) {
                char cCharAt4 = charAt(iIndexOf + 2);
                iIndexOf++;
                cCharAt3 = cCharAt4;
            } else {
                this.matchStat = -1;
                return stringDefaultValue();
            }
        }
        this.f75bp = iIndexOf + 1;
        this.f76ch = cCharAt3;
        if (cCharAt3 == ',') {
            int i7 = this.f75bp + 1;
            this.f75bp = i7;
            this.f76ch = charAt(i7);
            this.matchStat = 3;
            return strSubString;
        }
        int i8 = this.f75bp + 1;
        this.f75bp = i8;
        char cCharAt5 = charAt(i8);
        if (cCharAt5 == ',') {
            this.token = 16;
            int i9 = this.f75bp + 1;
            this.f75bp = i9;
            this.f76ch = charAt(i9);
        } else if (cCharAt5 == ']') {
            this.token = 15;
            int i10 = this.f75bp + 1;
            this.f75bp = i10;
            this.f76ch = charAt(i10);
        } else if (cCharAt5 == '}') {
            this.token = 13;
            int i11 = this.f75bp + 1;
            this.f75bp = i11;
            this.f76ch = charAt(i11);
        } else if (cCharAt5 == 26) {
            this.token = 20;
        } else {
            this.f75bp = i;
            this.f76ch = c;
            this.matchStat = -1;
            return stringDefaultValue();
        }
        this.matchStat = 4;
        return strSubString;
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    public Date scanFieldDate(char[] cArr) {
        long j;
        Date date;
        char cCharAt;
        char cCharAt2;
        boolean z = false;
        this.matchStat = 0;
        int i = this.f75bp;
        char c = this.f76ch;
        if (!charArrayCompare(this.text, this.f75bp, cArr)) {
            this.matchStat = -2;
            return null;
        }
        int length = this.f75bp + cArr.length;
        int i2 = length + 1;
        char cCharAt3 = charAt(length);
        if (cCharAt3 == '\"') {
            int iIndexOf = indexOf('\"', i2);
            if (iIndexOf == -1) {
                throw new JSONException("unclosed str");
            }
            this.f75bp = i2;
            if (scanISO8601DateIfMatch(false, iIndexOf - i2)) {
                date = this.calendar.getTime();
                cCharAt = charAt(iIndexOf + 1);
                this.f75bp = i;
                while (cCharAt != ',' && cCharAt != '}') {
                    if (isWhitespace(cCharAt)) {
                        int i3 = iIndexOf + 1;
                        char cCharAt4 = charAt(iIndexOf + 2);
                        iIndexOf = i3;
                        cCharAt = cCharAt4;
                    } else {
                        this.matchStat = -1;
                        return null;
                    }
                }
                this.f75bp = iIndexOf + 1;
                this.f76ch = cCharAt;
            } else {
                this.f75bp = i;
                this.matchStat = -1;
                return null;
            }
        } else {
            char c2 = '9';
            char c3 = '0';
            if (cCharAt3 != '-' && (cCharAt3 < '0' || cCharAt3 > '9')) {
                this.matchStat = -1;
                return null;
            }
            if (cCharAt3 == '-') {
                cCharAt3 = charAt(i2);
                i2 = length + 2;
                z = true;
            }
            if (cCharAt3 < '0' || cCharAt3 > '9') {
                j = 0;
            } else {
                long j2 = cCharAt3 - '0';
                while (true) {
                    int i4 = i2 + 1;
                    cCharAt2 = charAt(i2);
                    if (cCharAt2 < c3 || cCharAt2 > c2) {
                        break;
                    }
                    j2 = (j2 * 10) + ((long) (cCharAt2 - '0'));
                    i2 = i4;
                    c2 = '9';
                    c3 = '0';
                }
                if (cCharAt2 == ',' || cCharAt2 == '}') {
                    this.f75bp = i2;
                }
                long j3 = j2;
                cCharAt3 = cCharAt2;
                j = j3;
            }
            if (j < 0) {
                this.matchStat = -1;
                return null;
            }
            if (z) {
                j = -j;
            }
            date = new Date(j);
            cCharAt = cCharAt3;
        }
        if (cCharAt == ',') {
            int i5 = this.f75bp + 1;
            this.f75bp = i5;
            this.f76ch = charAt(i5);
            this.matchStat = 3;
            this.token = 16;
            return date;
        }
        int i6 = this.f75bp + 1;
        this.f75bp = i6;
        char cCharAt5 = charAt(i6);
        if (cCharAt5 == ',') {
            this.token = 16;
            int i7 = this.f75bp + 1;
            this.f75bp = i7;
            this.f76ch = charAt(i7);
        } else if (cCharAt5 == ']') {
            this.token = 15;
            int i8 = this.f75bp + 1;
            this.f75bp = i8;
            this.f76ch = charAt(i8);
        } else if (cCharAt5 == '}') {
            this.token = 13;
            int i9 = this.f75bp + 1;
            this.f75bp = i9;
            this.f76ch = charAt(i9);
        } else if (cCharAt5 == 26) {
            this.token = 20;
        } else {
            this.f75bp = i;
            this.f76ch = c;
            this.matchStat = -1;
            return null;
        }
        this.matchStat = 4;
        return date;
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    public long scanFieldSymbol(char[] cArr) {
        this.matchStat = 0;
        while (!charArrayCompare(this.text, this.f75bp, cArr)) {
            if (isWhitespace(this.f76ch)) {
                next();
                while (isWhitespace(this.f76ch)) {
                    next();
                }
            } else {
                this.matchStat = -2;
                return 0L;
            }
        }
        int length = this.f75bp + cArr.length;
        int i = length + 1;
        char cCharAt = charAt(length);
        if (cCharAt != '\"') {
            while (isWhitespace(cCharAt)) {
                cCharAt = charAt(i);
                i++;
            }
            if (cCharAt != '\"') {
                this.matchStat = -1;
                return 0L;
            }
        }
        long j = TypeUtils.fnv1a_64_magic_hashcode;
        while (true) {
            int i2 = i + 1;
            char cCharAt2 = charAt(i);
            if (cCharAt2 == '\"') {
                this.f75bp = i2;
                char cCharAt3 = charAt(this.f75bp);
                this.f76ch = cCharAt3;
                while (cCharAt3 != ',') {
                    if (cCharAt3 == '}') {
                        next();
                        skipWhitespace();
                        char current = getCurrent();
                        if (current == ',') {
                            this.token = 16;
                            int i3 = this.f75bp + 1;
                            this.f75bp = i3;
                            this.f76ch = charAt(i3);
                        } else if (current == ']') {
                            this.token = 15;
                            int i4 = this.f75bp + 1;
                            this.f75bp = i4;
                            this.f76ch = charAt(i4);
                        } else if (current == '}') {
                            this.token = 13;
                            int i5 = this.f75bp + 1;
                            this.f75bp = i5;
                            this.f76ch = charAt(i5);
                        } else if (current == 26) {
                            this.token = 20;
                        } else {
                            this.matchStat = -1;
                            return 0L;
                        }
                        this.matchStat = 4;
                        return j;
                    }
                    if (isWhitespace(cCharAt3)) {
                        int i6 = this.f75bp + 1;
                        this.f75bp = i6;
                        cCharAt3 = charAt(i6);
                    } else {
                        this.matchStat = -1;
                        return 0L;
                    }
                }
                int i7 = this.f75bp + 1;
                this.f75bp = i7;
                this.f76ch = charAt(i7);
                this.matchStat = 3;
                return j;
            }
            if (i2 > this.len) {
                this.matchStat = -1;
                return 0L;
            }
            j = (j ^ ((long) cCharAt2)) * TypeUtils.fnv1a_64_magic_prime;
            i = i2;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:47:0x00de, code lost:
    
        if (r1 != ']') goto L51;
     */
    /* JADX WARN: Code restructure failed: missing block: B:49:0x00e4, code lost:
    
        if (r3.size() != 0) goto L51;
     */
    /* JADX WARN: Code restructure failed: missing block: B:50:0x00e6, code lost:
    
        r2 = r9 + 1;
        r1 = charAt(r9);
     */
    /* JADX WARN: Code restructure failed: missing block: B:51:0x00ed, code lost:
    
        r17.matchStat = -1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:52:0x00ef, code lost:
    
        return null;
     */
    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public Collection<String> scanFieldStringArray(char[] cArr, Class<?> cls) {
        int i;
        char cCharAt;
        boolean z;
        char cCharAt2;
        int i2;
        this.matchStat = 0;
        while (true) {
            if (this.f76ch != '\n' && this.f76ch != ' ') {
                break;
            }
            int i3 = this.f75bp + 1;
            this.f75bp = i3;
            this.f76ch = i3 >= this.len ? JSONLexer.EOI : this.text.charAt(i3);
        }
        if (!charArrayCompare(this.text, this.f75bp, cArr)) {
            this.matchStat = -2;
            return null;
        }
        Collection<String> collectionNewCollectionByType = newCollectionByType(cls);
        int i4 = this.f75bp;
        char c = this.f76ch;
        int length = this.f75bp + cArr.length;
        int i5 = length + 1;
        if (charAt(length) == '[') {
            int i6 = length + 2;
            char cCharAt3 = charAt(i5);
            while (true) {
                if (cCharAt3 == '\"') {
                    int iIndexOf = indexOf('\"', i6);
                    if (iIndexOf == -1) {
                        throw new JSONException("unclosed str");
                    }
                    String strSubString = subString(i6, iIndexOf - i6);
                    if (strSubString.indexOf(92) != -1) {
                        while (true) {
                            int i7 = 0;
                            for (int i8 = iIndexOf - 1; i8 >= 0 && charAt(i8) == '\\'; i8--) {
                                i7++;
                            }
                            if (i7 % 2 == 0) {
                                break;
                            }
                            iIndexOf = indexOf('\"', iIndexOf + 1);
                        }
                        int i9 = iIndexOf - i6;
                        strSubString = readString(sub_chars(i6, i9), i9);
                    }
                    int i10 = iIndexOf + 1;
                    i2 = iIndexOf + 2;
                    cCharAt2 = charAt(i10);
                    collectionNewCollectionByType.add(strSubString);
                } else {
                    if (cCharAt3 != 'n' || !this.text.startsWith("ull", i6)) {
                        break;
                    }
                    char cCharAt4 = charAt(i6 + 3);
                    collectionNewCollectionByType.add(null);
                    cCharAt2 = cCharAt4;
                    i2 = i6 + 4;
                }
                if (cCharAt2 == ',') {
                    i6 = i2 + 1;
                    cCharAt3 = charAt(i2);
                } else if (cCharAt2 == ']') {
                    i = i2 + 1;
                    cCharAt = charAt(i2);
                    while (isWhitespace(cCharAt)) {
                        int i11 = i + 1;
                        char cCharAt5 = charAt(i);
                        i = i11;
                        cCharAt = cCharAt5;
                    }
                } else {
                    this.matchStat = -1;
                    return null;
                }
            }
        } else if (this.text.startsWith("ull", i5)) {
            i = length + 5;
            cCharAt = charAt(length + 4);
            collectionNewCollectionByType = null;
        } else {
            this.matchStat = -1;
            return null;
        }
        this.f75bp = i;
        if (cCharAt == ',') {
            this.f76ch = charAt(this.f75bp);
            this.matchStat = 3;
            return collectionNewCollectionByType;
        }
        if (cCharAt == '}') {
            char cCharAt6 = charAt(this.f75bp);
            do {
                if (cCharAt6 == ',') {
                    this.token = 16;
                    int i12 = this.f75bp + 1;
                    this.f75bp = i12;
                    this.f76ch = charAt(i12);
                } else if (cCharAt6 == ']') {
                    this.token = 15;
                    int i13 = this.f75bp + 1;
                    this.f75bp = i13;
                    this.f76ch = charAt(i13);
                } else if (cCharAt6 == '}') {
                    this.token = 13;
                    int i14 = this.f75bp + 1;
                    this.f75bp = i14;
                    this.f76ch = charAt(i14);
                } else if (cCharAt6 == 26) {
                    this.token = 20;
                    this.f76ch = cCharAt6;
                } else {
                    z = false;
                    while (isWhitespace(cCharAt6)) {
                        int i15 = i + 1;
                        char cCharAt7 = charAt(i);
                        this.f75bp = i15;
                        z = true;
                        i = i15;
                        cCharAt6 = cCharAt7;
                    }
                }
                this.matchStat = 4;
                return collectionNewCollectionByType;
            } while (z);
            this.matchStat = -1;
            return null;
        }
        this.f76ch = c;
        this.f75bp = i4;
        this.matchStat = -1;
        return null;
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    public long scanFieldLong(char[] cArr) {
        int i;
        char cCharAt;
        boolean z = false;
        this.matchStat = 0;
        int i2 = this.f75bp;
        char c = this.f76ch;
        if (!charArrayCompare(this.text, this.f75bp, cArr)) {
            this.matchStat = -2;
            return 0L;
        }
        int length = this.f75bp + cArr.length;
        int i3 = length + 1;
        char cCharAt2 = charAt(length);
        boolean z2 = cCharAt2 == '\"';
        if (z2) {
            cCharAt2 = charAt(i3);
            i3 = length + 2;
        }
        if (cCharAt2 == '-') {
            cCharAt2 = charAt(i3);
            i3++;
            z = true;
        }
        if (cCharAt2 < '0' || cCharAt2 > '9') {
            this.f75bp = i2;
            this.f76ch = c;
            this.matchStat = -1;
            return 0L;
        }
        long j = cCharAt2 - '0';
        while (true) {
            i = i3 + 1;
            cCharAt = charAt(i3);
            if (cCharAt < '0' || cCharAt > '9') {
                break;
            }
            j = (j * 10) + ((long) (cCharAt - '0'));
            i3 = i;
        }
        if (cCharAt == '.') {
            this.matchStat = -1;
            return 0L;
        }
        if (z2) {
            if (cCharAt != '\"') {
                this.matchStat = -1;
                return 0L;
            }
            cCharAt = charAt(i);
            i = i3 + 2;
        }
        if (cCharAt == ',' || cCharAt == '}') {
            this.f75bp = i - 1;
        }
        if (j < 0 && (j != Long.MIN_VALUE || !z)) {
            this.f75bp = i2;
            this.f76ch = c;
            this.matchStat = -1;
            return 0L;
        }
        while (cCharAt != ',') {
            if (cCharAt == '}') {
                int i4 = 1;
                int i5 = this.f75bp + 1;
                this.f75bp = i5;
                char cCharAt3 = charAt(i5);
                while (true) {
                    if (cCharAt3 == ',') {
                        this.token = 16;
                        int i6 = this.f75bp + i4;
                        this.f75bp = i6;
                        this.f76ch = charAt(i6);
                        break;
                    }
                    if (cCharAt3 == ']') {
                        this.token = 15;
                        int i7 = this.f75bp + i4;
                        this.f75bp = i7;
                        this.f76ch = charAt(i7);
                        break;
                    }
                    if (cCharAt3 == '}') {
                        this.token = 13;
                        int i8 = this.f75bp + i4;
                        this.f75bp = i8;
                        this.f76ch = charAt(i8);
                        break;
                    }
                    if (cCharAt3 == 26) {
                        this.token = 20;
                        break;
                    }
                    if (isWhitespace(cCharAt3)) {
                        int i9 = this.f75bp + 1;
                        this.f75bp = i9;
                        cCharAt3 = charAt(i9);
                        i4 = 1;
                    } else {
                        this.f75bp = i2;
                        this.f76ch = c;
                        this.matchStat = -1;
                        return 0L;
                    }
                }
                this.matchStat = 4;
                return z ? -j : j;
            }
            if (isWhitespace(cCharAt)) {
                this.f75bp = i;
                cCharAt = charAt(i);
                i++;
            } else {
                this.matchStat = -1;
                return 0L;
            }
        }
        int i10 = this.f75bp + 1;
        this.f75bp = i10;
        this.f76ch = charAt(i10);
        this.matchStat = 3;
        this.token = 16;
        return z ? -j : j;
    }

    /* JADX WARN: Removed duplicated region for block: B:110:0x00fb A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:81:0x010c  */
    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean scanFieldBoolean(char[] cArr) {
        char cCharAt;
        boolean z;
        this.matchStat = 0;
        if (!charArrayCompare(this.text, this.f75bp, cArr)) {
            this.matchStat = -2;
            return false;
        }
        int i = this.f75bp;
        int length = this.f75bp + cArr.length;
        int i2 = length + 1;
        char cCharAt2 = charAt(length);
        boolean z2 = cCharAt2 == '\"';
        if (z2) {
            cCharAt2 = charAt(i2);
            i2 = length + 2;
        }
        if (cCharAt2 != 't') {
            if (cCharAt2 == 'f') {
                int i3 = i2 + 1;
                if (charAt(i2) != 'a') {
                    this.matchStat = -1;
                    return false;
                }
                int i4 = i2 + 2;
                if (charAt(i3) != 'l') {
                    this.matchStat = -1;
                    return false;
                }
                int i5 = i2 + 3;
                if (charAt(i4) != 's') {
                    this.matchStat = -1;
                    return false;
                }
                int i6 = i2 + 4;
                if (charAt(i5) != 'e') {
                    this.matchStat = -1;
                    return false;
                }
                if (z2) {
                    int i7 = i2 + 5;
                    if (charAt(i6) != '\"') {
                        this.matchStat = -1;
                        return false;
                    }
                    i6 = i7;
                }
                this.f75bp = i6;
                cCharAt = charAt(this.f75bp);
            } else if (cCharAt2 == '1') {
                if (z2) {
                    int i8 = i2 + 1;
                    if (charAt(i2) != '\"') {
                        this.matchStat = -1;
                        return false;
                    }
                    i2 = i8;
                }
                this.f75bp = i2;
                cCharAt = charAt(this.f75bp);
            } else if (cCharAt2 == '0') {
                if (z2) {
                    int i9 = i2 + 1;
                    if (charAt(i2) != '\"') {
                        this.matchStat = -1;
                        return false;
                    }
                    i2 = i9;
                }
                this.f75bp = i2;
                cCharAt = charAt(this.f75bp);
            } else {
                this.matchStat = -1;
                return false;
            }
            z = false;
            while (true) {
                if (cCharAt != ',') {
                    int i10 = this.f75bp + 1;
                    this.f75bp = i10;
                    this.f76ch = charAt(i10);
                    this.matchStat = 3;
                    this.token = 16;
                    break;
                }
                if (cCharAt == '}') {
                    int i11 = this.f75bp + 1;
                    this.f75bp = i11;
                    char cCharAt3 = charAt(i11);
                    while (true) {
                        if (cCharAt3 == ',') {
                            this.token = 16;
                            int i12 = this.f75bp + 1;
                            this.f75bp = i12;
                            this.f76ch = charAt(i12);
                            break;
                        }
                        if (cCharAt3 == ']') {
                            this.token = 15;
                            int i13 = this.f75bp + 1;
                            this.f75bp = i13;
                            this.f76ch = charAt(i13);
                            break;
                        }
                        if (cCharAt3 == '}') {
                            this.token = 13;
                            int i14 = this.f75bp + 1;
                            this.f75bp = i14;
                            this.f76ch = charAt(i14);
                            break;
                        }
                        if (cCharAt3 == 26) {
                            this.token = 20;
                            break;
                        }
                        if (isWhitespace(cCharAt3)) {
                            int i15 = this.f75bp + 1;
                            this.f75bp = i15;
                            cCharAt3 = charAt(i15);
                        } else {
                            this.matchStat = -1;
                            return false;
                        }
                    }
                    this.matchStat = 4;
                } else if (isWhitespace(cCharAt)) {
                    int i16 = this.f75bp + 1;
                    this.f75bp = i16;
                    cCharAt = charAt(i16);
                } else {
                    this.f75bp = i;
                    charAt(this.f75bp);
                    this.matchStat = -1;
                    return false;
                }
            }
            return z;
        }
        int i17 = i2 + 1;
        if (charAt(i2) != 'r') {
            this.matchStat = -1;
            return false;
        }
        int i18 = i2 + 2;
        if (charAt(i17) != 'u') {
            this.matchStat = -1;
            return false;
        }
        int i19 = i2 + 3;
        if (charAt(i18) != 'e') {
            this.matchStat = -1;
            return false;
        }
        if (z2) {
            int i20 = i2 + 4;
            if (charAt(i19) != '\"') {
                this.matchStat = -1;
                return false;
            }
            i19 = i20;
        }
        this.f75bp = i19;
        cCharAt = charAt(this.f75bp);
        z = true;
        while (true) {
            if (cCharAt != ',') {
            }
            int i162 = this.f75bp + 1;
            this.f75bp = i162;
            cCharAt = charAt(i162);
        }
        return z;
    }

    /* JADX WARN: Code restructure failed: missing block: B:32:0x007d, code lost:
    
        if (r13 != '.') goto L35;
     */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x007f, code lost:
    
        r16.matchStat = -1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x0081, code lost:
    
        return 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x0082, code lost:
    
        if (r7 == false) goto L40;
     */
    /* JADX WARN: Code restructure failed: missing block: B:36:0x0084, code lost:
    
        if (r13 == '\"') goto L39;
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x0086, code lost:
    
        r16.matchStat = -1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:38:0x0088, code lost:
    
        return 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x0089, code lost:
    
        r13 = charAt(r12);
        r12 = r4 + 2;
     */
    /* JADX WARN: Code restructure failed: missing block: B:40:0x0090, code lost:
    
        if (r3 >= 0) goto L43;
     */
    /* JADX WARN: Code restructure failed: missing block: B:41:0x0092, code lost:
    
        r16.matchStat = -1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:42:0x0094, code lost:
    
        return 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:44:0x0097, code lost:
    
        if (r13 != r17) goto L49;
     */
    /* JADX WARN: Code restructure failed: missing block: B:45:0x0099, code lost:
    
        r16.f75bp = r12;
        r16.f76ch = charAt(r16.f75bp);
        r16.matchStat = 3;
        r16.token = 16;
     */
    /* JADX WARN: Code restructure failed: missing block: B:46:0x00a8, code lost:
    
        if (r6 == false) goto L93;
     */
    /* JADX WARN: Code restructure failed: missing block: B:48:0x00ab, code lost:
    
        return -r3;
     */
    /* JADX WARN: Code restructure failed: missing block: B:50:0x00b0, code lost:
    
        if (isWhitespace(r13) == false) goto L87;
     */
    /* JADX WARN: Code restructure failed: missing block: B:51:0x00b2, code lost:
    
        r13 = charAt(r12);
        r12 = r12 + 1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:52:0x00ba, code lost:
    
        r16.matchStat = -1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:53:0x00bc, code lost:
    
        if (r6 == false) goto L94;
     */
    /* JADX WARN: Code restructure failed: missing block: B:55:0x00bf, code lost:
    
        return -r3;
     */
    /* JADX WARN: Code restructure failed: missing block: B:93:?, code lost:
    
        return r3;
     */
    /* JADX WARN: Code restructure failed: missing block: B:94:?, code lost:
    
        return r3;
     */
    @Override // com.alibaba.fastjson.parser.JSONLexerBase, com.alibaba.fastjson.parser.JSONLexer
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final int scanInt(char c) {
        this.matchStat = 0;
        int i = this.f75bp;
        int i2 = this.f75bp;
        int i3 = i2 + 1;
        char cCharAt = charAt(i2);
        while (isWhitespace(cCharAt)) {
            int i4 = i3 + 1;
            char cCharAt2 = charAt(i3);
            i3 = i4;
            cCharAt = cCharAt2;
        }
        boolean z = cCharAt == '\"';
        if (z) {
            int i5 = i3 + 1;
            char cCharAt3 = charAt(i3);
            i3 = i5;
            cCharAt = cCharAt3;
        }
        boolean z2 = cCharAt == '-';
        if (z2) {
            int i6 = i3 + 1;
            char cCharAt4 = charAt(i3);
            i3 = i6;
            cCharAt = cCharAt4;
        }
        if (cCharAt < '0' || cCharAt > '9') {
            if (cCharAt == 'n') {
                int i7 = i3 + 1;
                if (charAt(i3) == 'u') {
                    int i8 = i3 + 2;
                    if (charAt(i7) == 'l') {
                        int i9 = i3 + 3;
                        if (charAt(i8) == 'l') {
                            this.matchStat = 5;
                            int i10 = i3 + 4;
                            char cCharAt5 = charAt(i9);
                            if (z && cCharAt5 == '\"') {
                                cCharAt5 = charAt(i10);
                                i10 = i3 + 5;
                            }
                            while (cCharAt5 != ',') {
                                if (cCharAt5 == ']') {
                                    this.f75bp = i10;
                                    this.f76ch = charAt(this.f75bp);
                                    this.matchStat = 5;
                                    this.token = 15;
                                    return 0;
                                }
                                if (isWhitespace(cCharAt5)) {
                                    char cCharAt6 = charAt(i10);
                                    i10++;
                                    cCharAt5 = cCharAt6;
                                } else {
                                    this.matchStat = -1;
                                    return 0;
                                }
                            }
                            this.f75bp = i10;
                            this.f76ch = charAt(this.f75bp);
                            this.matchStat = 5;
                            this.token = 16;
                            return 0;
                        }
                    }
                }
            }
            this.matchStat = -1;
            return 0;
        }
        int i11 = cCharAt - '0';
        while (true) {
            int i12 = i3 + 1;
            char cCharAt7 = charAt(i3);
            if (cCharAt7 < '0' || cCharAt7 > '9') {
                break;
            }
            int i13 = i11 * 10;
            if (i13 < i11) {
                throw new JSONException("parseInt error : " + subString(i, i3));
            }
            i11 = i13 + (cCharAt7 - '0');
            i3 = i12;
        }
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase, com.alibaba.fastjson.parser.JSONLexer
    public double scanDouble(char c) {
        int i;
        char cCharAt;
        long j;
        int i2;
        int i3;
        double d;
        char cCharAt2;
        this.matchStat = 0;
        int i4 = this.f75bp;
        int i5 = i4 + 1;
        char cCharAt3 = charAt(i4);
        boolean z = cCharAt3 == '\"';
        if (z) {
            cCharAt3 = charAt(i5);
            i5 = i4 + 2;
        }
        boolean z2 = cCharAt3 == '-';
        if (z2) {
            cCharAt3 = charAt(i5);
            i5++;
        }
        if (cCharAt3 >= '0') {
            char c2 = '9';
            if (cCharAt3 <= '9') {
                long j2 = cCharAt3 - '0';
                while (true) {
                    i = i5 + 1;
                    cCharAt = charAt(i5);
                    if (cCharAt < '0' || cCharAt > '9') {
                        break;
                    }
                    j2 = (j2 * 10) + ((long) (cCharAt - '0'));
                    i5 = i;
                }
                if (cCharAt == '.') {
                    int i6 = i5 + 2;
                    char cCharAt4 = charAt(i);
                    if (cCharAt4 < '0' || cCharAt4 > '9') {
                        this.matchStat = -1;
                        return 0.0d;
                    }
                    j2 = (j2 * 10) + ((long) (cCharAt4 - '0'));
                    long j3 = 10;
                    while (true) {
                        i = i6 + 1;
                        cCharAt2 = charAt(i6);
                        if (cCharAt2 < '0' || cCharAt2 > c2) {
                            break;
                        }
                        j2 = (j2 * 10) + ((long) (cCharAt2 - '0'));
                        j3 *= 10;
                        i6 = i;
                        c2 = '9';
                    }
                    long j4 = j3;
                    cCharAt = cCharAt2;
                    j = j4;
                } else {
                    j = 1;
                }
                boolean z3 = cCharAt == 'e' || cCharAt == 'E';
                if (z3) {
                    int i7 = i + 1;
                    char cCharAt5 = charAt(i);
                    if (cCharAt5 == '+' || cCharAt5 == '-') {
                        i += 2;
                        cCharAt = charAt(i7);
                    } else {
                        i = i7;
                        cCharAt = cCharAt5;
                    }
                    while (cCharAt >= '0' && cCharAt <= '9') {
                        int i8 = i + 1;
                        char cCharAt6 = charAt(i);
                        i = i8;
                        cCharAt = cCharAt6;
                    }
                }
                if (!z) {
                    i2 = this.f75bp;
                    i3 = (i - i2) - 1;
                } else {
                    if (cCharAt != '\"') {
                        this.matchStat = -1;
                        return 0.0d;
                    }
                    int i9 = i + 1;
                    char cCharAt7 = charAt(i);
                    i2 = this.f75bp + 1;
                    i3 = (i9 - i2) - 2;
                    i = i9;
                    cCharAt = cCharAt7;
                }
                if (!z3 && i3 < 18) {
                    double d2 = j2;
                    double d3 = j;
                    Double.isNaN(d2);
                    Double.isNaN(d3);
                    d = d2 / d3;
                    if (z2) {
                        d = -d;
                    }
                } else {
                    d = Double.parseDouble(subString(i2, i3));
                }
                if (cCharAt == c) {
                    this.f75bp = i;
                    this.f76ch = charAt(this.f75bp);
                    this.matchStat = 3;
                    this.token = 16;
                    return d;
                }
                this.matchStat = -1;
                return d;
            }
        }
        if (cCharAt3 == 'n') {
            int i10 = i5 + 1;
            if (charAt(i5) == 'u') {
                int i11 = i5 + 2;
                if (charAt(i10) == 'l') {
                    int i12 = i5 + 3;
                    if (charAt(i11) == 'l') {
                        this.matchStat = 5;
                        int i13 = i5 + 4;
                        char cCharAt8 = charAt(i12);
                        if (z && cCharAt8 == '\"') {
                            cCharAt8 = charAt(i13);
                            i13 = i5 + 5;
                        }
                        while (cCharAt8 != ',') {
                            if (cCharAt8 == ']') {
                                this.f75bp = i13;
                                this.f76ch = charAt(this.f75bp);
                                this.matchStat = 5;
                                this.token = 15;
                                return 0.0d;
                            }
                            if (isWhitespace(cCharAt8)) {
                                char cCharAt9 = charAt(i13);
                                i13++;
                                cCharAt8 = cCharAt9;
                            } else {
                                this.matchStat = -1;
                                return 0.0d;
                            }
                        }
                        this.f75bp = i13;
                        this.f76ch = charAt(this.f75bp);
                        this.matchStat = 5;
                        this.token = 16;
                        return 0.0d;
                    }
                }
            }
        }
        this.matchStat = -1;
        return 0.0d;
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase, com.alibaba.fastjson.parser.JSONLexer
    public long scanLong(char c) {
        int i;
        char cCharAt;
        this.matchStat = 0;
        int i2 = this.f75bp;
        int i3 = i2 + 1;
        char cCharAt2 = charAt(i2);
        boolean z = cCharAt2 == '\"';
        if (z) {
            cCharAt2 = charAt(i3);
            i3 = i2 + 2;
        }
        boolean z2 = cCharAt2 == '-';
        if (z2) {
            cCharAt2 = charAt(i3);
            i3++;
        }
        if (cCharAt2 >= '0' && cCharAt2 <= '9') {
            long j = cCharAt2 - '0';
            while (true) {
                i = i3 + 1;
                cCharAt = charAt(i3);
                if (cCharAt < '0' || cCharAt > '9') {
                    break;
                }
                j = (j * 10) + ((long) (cCharAt - '0'));
                i3 = i;
            }
            if (cCharAt == '.') {
                this.matchStat = -1;
                return 0L;
            }
            if (z) {
                if (cCharAt != '\"') {
                    this.matchStat = -1;
                    return 0L;
                }
                cCharAt = charAt(i);
                i = i3 + 2;
            }
            if (j < 0 && (j != Long.MIN_VALUE || !z2)) {
                this.matchStat = -1;
                return 0L;
            }
            while (cCharAt != c) {
                if (isWhitespace(cCharAt)) {
                    cCharAt = charAt(i);
                    i++;
                } else {
                    this.matchStat = -1;
                    return j;
                }
            }
            this.f75bp = i;
            this.f76ch = charAt(this.f75bp);
            this.matchStat = 3;
            this.token = 16;
            return z2 ? -j : j;
        }
        if (cCharAt2 == 'n') {
            int i4 = i3 + 1;
            if (charAt(i3) == 'u') {
                int i5 = i3 + 2;
                if (charAt(i4) == 'l') {
                    int i6 = i3 + 3;
                    if (charAt(i5) == 'l') {
                        this.matchStat = 5;
                        int i7 = i3 + 4;
                        char cCharAt3 = charAt(i6);
                        if (z && cCharAt3 == '\"') {
                            cCharAt3 = charAt(i7);
                            i7 = i3 + 5;
                        }
                        while (cCharAt3 != ',') {
                            if (cCharAt3 == ']') {
                                this.f75bp = i7;
                                this.f76ch = charAt(this.f75bp);
                                this.matchStat = 5;
                                this.token = 15;
                                return 0L;
                            }
                            if (isWhitespace(cCharAt3)) {
                                char cCharAt4 = charAt(i7);
                                i7++;
                                cCharAt3 = cCharAt4;
                            } else {
                                this.matchStat = -1;
                                return 0L;
                            }
                        }
                        this.f75bp = i7;
                        this.f76ch = charAt(this.f75bp);
                        this.matchStat = 5;
                        this.token = 16;
                        return 0L;
                    }
                }
            }
        }
        this.matchStat = -1;
        return 0L;
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    public Date scanDate(char c) {
        char cCharAt;
        long j;
        Date date;
        char cCharAt2;
        boolean z = false;
        this.matchStat = 0;
        int i = this.f75bp;
        char c2 = this.f76ch;
        int i2 = this.f75bp;
        int i3 = i2 + 1;
        char cCharAt3 = charAt(i2);
        if (cCharAt3 == '\"') {
            int iIndexOf = indexOf('\"', i3);
            if (iIndexOf == -1) {
                throw new JSONException("unclosed str");
            }
            this.f75bp = i3;
            if (scanISO8601DateIfMatch(false, iIndexOf - i3)) {
                date = this.calendar.getTime();
                cCharAt = charAt(iIndexOf + 1);
                this.f75bp = i;
                while (cCharAt != ',' && cCharAt != ']') {
                    if (isWhitespace(cCharAt)) {
                        cCharAt = charAt(iIndexOf + 2);
                        iIndexOf++;
                    } else {
                        this.f75bp = i;
                        this.f76ch = c2;
                        this.matchStat = -1;
                        return null;
                    }
                }
                this.f75bp = iIndexOf + 1;
                this.f76ch = cCharAt;
            } else {
                this.f75bp = i;
                this.f76ch = c2;
                this.matchStat = -1;
                return null;
            }
        } else {
            if (cCharAt3 != '-' && (cCharAt3 < '0' || cCharAt3 > '9')) {
                if (cCharAt3 == 'n') {
                    int i4 = i2 + 2;
                    if (charAt(i3) == 'u') {
                        int i5 = i2 + 3;
                        if (charAt(i4) == 'l') {
                            int i6 = i2 + 4;
                            if (charAt(i5) == 'l') {
                                cCharAt = charAt(i6);
                                this.f75bp = i6;
                                date = null;
                            }
                        }
                    }
                }
                this.f75bp = i;
                this.f76ch = c2;
                this.matchStat = -1;
                return null;
            }
            if (cCharAt3 == '-') {
                cCharAt3 = charAt(i3);
                i3 = i2 + 2;
                z = true;
            }
            if (cCharAt3 < '0' || cCharAt3 > '9') {
                cCharAt = cCharAt3;
                j = 0;
            } else {
                j = cCharAt3 - '0';
                while (true) {
                    int i7 = i3 + 1;
                    cCharAt2 = charAt(i3);
                    if (cCharAt2 < '0' || cCharAt2 > '9') {
                        break;
                    }
                    j = (j * 10) + ((long) (cCharAt2 - '0'));
                    i3 = i7;
                }
                if (cCharAt2 == ',' || cCharAt2 == ']') {
                    this.f75bp = i3;
                }
                cCharAt = cCharAt2;
            }
            if (j < 0) {
                this.f75bp = i;
                this.f76ch = c2;
                this.matchStat = -1;
                return null;
            }
            if (z) {
                j = -j;
            }
            date = new Date(j);
        }
        if (cCharAt == ',') {
            int i8 = this.f75bp + 1;
            this.f75bp = i8;
            this.f76ch = charAt(i8);
            this.matchStat = 3;
            return date;
        }
        int i9 = this.f75bp + 1;
        this.f75bp = i9;
        char cCharAt4 = charAt(i9);
        if (cCharAt4 == ',') {
            this.token = 16;
            int i10 = this.f75bp + 1;
            this.f75bp = i10;
            this.f76ch = charAt(i10);
        } else if (cCharAt4 == ']') {
            this.token = 15;
            int i11 = this.f75bp + 1;
            this.f75bp = i11;
            this.f76ch = charAt(i11);
        } else if (cCharAt4 == '}') {
            this.token = 13;
            int i12 = this.f75bp + 1;
            this.f75bp = i12;
            this.f76ch = charAt(i12);
        } else if (cCharAt4 == 26) {
            this.f76ch = JSONLexer.EOI;
            this.token = 20;
        } else {
            this.f75bp = i;
            this.f76ch = c2;
            this.matchStat = -1;
            return null;
        }
        this.matchStat = 4;
        return date;
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    protected final void arrayCopy(int i, char[] cArr, int i2, int i3) {
        this.text.getChars(i, i3 + i, cArr, i2);
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase, com.alibaba.fastjson.parser.JSONLexer
    public String info() {
        StringBuilder sb = new StringBuilder();
        int i = 0;
        int i2 = 1;
        int i3 = 1;
        while (i < this.f75bp) {
            if (this.text.charAt(i) == '\n') {
                i2++;
                i3 = 1;
            }
            i++;
            i3++;
        }
        sb.append("pos ");
        sb.append(this.f75bp);
        sb.append(", line ");
        sb.append(i2);
        sb.append(", column ");
        sb.append(i3);
        if (this.text.length() < 65535) {
            sb.append(this.text);
        } else {
            sb.append(this.text.substring(0, 65535));
        }
        return sb.toString();
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    public String[] scanFieldStringArray(char[] cArr, int i, SymbolTable symbolTable) {
        int i2;
        char cCharAt;
        int i3 = this.f75bp;
        char c = this.f76ch;
        while (isWhitespace(this.f76ch)) {
            next();
        }
        if (cArr != null) {
            this.matchStat = 0;
            if (!charArrayCompare(cArr)) {
                this.matchStat = -2;
                return null;
            }
            int length = this.f75bp + cArr.length;
            int i4 = length + 1;
            char cCharAt2 = this.text.charAt(length);
            while (isWhitespace(cCharAt2)) {
                cCharAt2 = this.text.charAt(i4);
                i4++;
            }
            if (cCharAt2 == ':') {
                i2 = i4 + 1;
                cCharAt = this.text.charAt(i4);
                while (isWhitespace(cCharAt)) {
                    cCharAt = this.text.charAt(i2);
                    i2++;
                }
            } else {
                this.matchStat = -1;
                return null;
            }
        } else {
            i2 = this.f75bp + 1;
            cCharAt = this.f76ch;
        }
        if (cCharAt == '[') {
            this.f75bp = i2;
            this.f76ch = this.text.charAt(this.f75bp);
            String[] strArr = i >= 0 ? new String[i] : new String[4];
            int i5 = 0;
            while (true) {
                if (isWhitespace(this.f76ch)) {
                    next();
                } else {
                    if (this.f76ch != '\"') {
                        this.f75bp = i3;
                        this.f76ch = c;
                        this.matchStat = -1;
                        return null;
                    }
                    String strScanSymbol = scanSymbol(symbolTable, '\"');
                    if (i5 == strArr.length) {
                        String[] strArr2 = new String[strArr.length + (strArr.length >> 1) + 1];
                        System.arraycopy(strArr, 0, strArr2, 0, strArr.length);
                        strArr = strArr2;
                    }
                    int i6 = i5 + 1;
                    strArr[i5] = strScanSymbol;
                    while (isWhitespace(this.f76ch)) {
                        next();
                    }
                    if (this.f76ch == ',') {
                        next();
                        i5 = i6;
                    } else {
                        if (strArr.length != i6) {
                            String[] strArr3 = new String[i6];
                            System.arraycopy(strArr, 0, strArr3, 0, i6);
                            strArr = strArr3;
                        }
                        while (isWhitespace(this.f76ch)) {
                            next();
                        }
                        if (this.f76ch == ']') {
                            next();
                            return strArr;
                        }
                        this.f75bp = i3;
                        this.f76ch = c;
                        this.matchStat = -1;
                        return null;
                    }
                }
            }
        } else {
            if (cCharAt == 'n' && this.text.startsWith("ull", this.f75bp + 1)) {
                this.f75bp += 4;
                this.f76ch = this.text.charAt(this.f75bp);
                return null;
            }
            this.matchStat = -1;
            return null;
        }
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    public boolean matchField2(char[] cArr) {
        while (isWhitespace(this.f76ch)) {
            next();
        }
        if (!charArrayCompare(cArr)) {
            this.matchStat = -2;
            return false;
        }
        int length = this.f75bp + cArr.length;
        int i = length + 1;
        char cCharAt = this.text.charAt(length);
        while (isWhitespace(cCharAt)) {
            cCharAt = this.text.charAt(i);
            i++;
        }
        if (cCharAt == ':') {
            this.f75bp = i;
            this.f76ch = charAt(this.f75bp);
            return true;
        }
        this.matchStat = -2;
        return false;
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    public final void skipObject() {
        skipObject(false);
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    public final void skipObject(boolean z) {
        int i = this.f75bp;
        boolean z2 = false;
        int i2 = 0;
        while (i < this.text.length()) {
            char cCharAt = this.text.charAt(i);
            if (cCharAt == '\\') {
                if (i >= this.len - 1) {
                    this.f76ch = cCharAt;
                    this.f75bp = i;
                    throw new JSONException("illegal str, " + info());
                }
                i++;
            } else if (cCharAt == '\"') {
                z2 = !z2;
            } else if (cCharAt != '{') {
                if (cCharAt == '}' && !z2 && i2 - 1 == -1) {
                    this.f75bp = i + 1;
                    int i3 = this.f75bp;
                    int length = this.text.length();
                    char cCharAt2 = JSONLexer.EOI;
                    if (i3 == length) {
                        this.f76ch = JSONLexer.EOI;
                        this.token = 20;
                        return;
                    }
                    this.f76ch = this.text.charAt(this.f75bp);
                    if (this.f76ch == ',') {
                        this.token = 16;
                        int i4 = this.f75bp + 1;
                        this.f75bp = i4;
                        if (i4 < this.text.length()) {
                            cCharAt2 = this.text.charAt(i4);
                        }
                        this.f76ch = cCharAt2;
                        return;
                    }
                    if (this.f76ch == '}') {
                        this.token = 13;
                        next();
                        return;
                    } else if (this.f76ch == ']') {
                        this.token = 15;
                        next();
                        return;
                    } else {
                        nextToken(16);
                        return;
                    }
                }
            } else if (!z2) {
                i2++;
            }
            i++;
        }
        for (int i5 = 0; i5 < this.f75bp; i5++) {
            if (i5 < this.text.length() && this.text.charAt(i5) == ' ') {
                i++;
            }
        }
        if (i != this.text.length()) {
            return;
        }
        throw new JSONException("illegal str, " + info());
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    public final void skipArray() {
        skipArray(false);
    }

    public final void skipArray(boolean z) {
        int i = this.f75bp;
        boolean z2 = false;
        int i2 = 0;
        while (i < this.text.length()) {
            char cCharAt = this.text.charAt(i);
            if (cCharAt == '\\') {
                if (i >= this.len - 1) {
                    this.f76ch = cCharAt;
                    this.f75bp = i;
                    throw new JSONException("illegal str, " + info());
                }
                i++;
            } else if (cCharAt == '\"') {
                z2 = !z2;
            } else if (cCharAt != '[') {
                char cCharAt2 = JSONLexer.EOI;
                if (cCharAt == '{' && z) {
                    int i3 = this.f75bp + 1;
                    this.f75bp = i3;
                    if (i3 < this.text.length()) {
                        cCharAt2 = this.text.charAt(i3);
                    }
                    this.f76ch = cCharAt2;
                    skipObject(z);
                } else if (cCharAt == ']' && !z2 && i2 - 1 == -1) {
                    this.f75bp = i + 1;
                    if (this.f75bp == this.text.length()) {
                        this.f76ch = JSONLexer.EOI;
                        this.token = 20;
                        return;
                    } else {
                        this.f76ch = this.text.charAt(this.f75bp);
                        nextToken(16);
                        return;
                    }
                }
            } else if (!z2) {
                i2++;
            }
            i++;
        }
        if (i != this.text.length()) {
            return;
        }
        throw new JSONException("illegal str, " + info());
    }

    public final void skipString() {
        if (this.f76ch == '\"') {
            int i = this.f75bp;
            while (true) {
                i++;
                if (i < this.text.length()) {
                    char cCharAt = this.text.charAt(i);
                    if (cCharAt == '\\') {
                        if (i < this.len - 1) {
                            i++;
                        }
                    } else if (cCharAt == '\"') {
                        String str = this.text;
                        int i2 = i + 1;
                        this.f75bp = i2;
                        this.f76ch = str.charAt(i2);
                        return;
                    }
                } else {
                    throw new JSONException("unclosed str");
                }
            }
        } else {
            throw new UnsupportedOperationException();
        }
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    public boolean seekArrayToItem(int i) {
        if (i < 0) {
            throw new IllegalArgumentException("index must > 0, but " + i);
        }
        if (this.token == 20) {
            return false;
        }
        if (this.token != 14) {
            throw new UnsupportedOperationException();
        }
        for (int i2 = 0; i2 < i; i2++) {
            skipWhitespace();
            if (this.f76ch == '\"' || this.f76ch == '\'') {
                skipString();
                if (this.f76ch == ',') {
                    next();
                } else {
                    if (this.f76ch == ']') {
                        next();
                        nextToken(16);
                        return false;
                    }
                    throw new JSONException("illegal json.");
                }
            } else {
                if (this.f76ch == '{') {
                    next();
                    this.token = 12;
                    skipObject(false);
                } else if (this.f76ch == '[') {
                    next();
                    this.token = 14;
                    skipArray(false);
                } else {
                    for (int i3 = this.f75bp + 1; i3 < this.text.length(); i3++) {
                        char cCharAt = this.text.charAt(i3);
                        if (cCharAt == ',') {
                            this.f75bp = i3 + 1;
                            this.f76ch = charAt(this.f75bp);
                        } else {
                            if (cCharAt == ']') {
                                this.f75bp = i3 + 1;
                                this.f76ch = charAt(this.f75bp);
                                nextToken();
                                return false;
                            }
                        }
                    }
                    throw new JSONException("illegal json.");
                }
                if (this.token != 16) {
                    if (this.token == 15) {
                        return false;
                    }
                    throw new UnsupportedOperationException();
                }
            }
        }
        nextToken();
        return true;
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    public int seekObjectToField(long j, boolean z) {
        int i = -1;
        if (this.token == 20) {
            return -1;
        }
        if (this.token != 13) {
            int i2 = 15;
            if (this.token != 15) {
                int i3 = 16;
                if (this.token != 12 && this.token != 16) {
                    throw new UnsupportedOperationException(JSONToken.name(this.token));
                }
                while (this.f76ch != '}') {
                    if (this.f76ch == 26) {
                        return i;
                    }
                    if (this.f76ch != '\"') {
                        skipWhitespace();
                    }
                    if (this.f76ch == '\"') {
                        int i4 = this.f75bp + 1;
                        long j2 = TypeUtils.fnv1a_64_magic_hashcode;
                        while (true) {
                            if (i4 >= this.text.length()) {
                                break;
                            }
                            char cCharAt = this.text.charAt(i4);
                            if (cCharAt == '\\') {
                                i4++;
                                if (i4 == this.text.length()) {
                                    throw new JSONException("unclosed str, " + info());
                                }
                                cCharAt = this.text.charAt(i4);
                            }
                            if (cCharAt == '\"') {
                                this.f75bp = i4 + 1;
                                this.f76ch = this.f75bp >= this.text.length() ? JSONLexer.EOI : this.text.charAt(this.f75bp);
                            } else {
                                j2 = (j2 ^ ((long) cCharAt)) * TypeUtils.fnv1a_64_magic_prime;
                                i4++;
                            }
                        }
                        if (j2 == j) {
                            if (this.f76ch != ':') {
                                skipWhitespace();
                            }
                            if (this.f76ch != ':') {
                                return 3;
                            }
                            int i5 = this.f75bp + 1;
                            this.f75bp = i5;
                            this.f76ch = i5 >= this.text.length() ? JSONLexer.EOI : this.text.charAt(i5);
                            if (this.f76ch == ',') {
                                int i6 = this.f75bp + 1;
                                this.f75bp = i6;
                                this.f76ch = i6 >= this.text.length() ? JSONLexer.EOI : this.text.charAt(i6);
                                this.token = i3;
                                return 3;
                            }
                            if (this.f76ch == ']') {
                                int i7 = this.f75bp + 1;
                                this.f75bp = i7;
                                this.f76ch = i7 >= this.text.length() ? JSONLexer.EOI : this.text.charAt(i7);
                                this.token = i2;
                                return 3;
                            }
                            if (this.f76ch == '}') {
                                int i8 = this.f75bp + 1;
                                this.f75bp = i8;
                                this.f76ch = i8 >= this.text.length() ? JSONLexer.EOI : this.text.charAt(i8);
                                this.token = 13;
                                return 3;
                            }
                            if (this.f76ch >= '0' && this.f76ch <= '9') {
                                this.f78sp = 0;
                                this.pos = this.f75bp;
                                scanNumber();
                                return 3;
                            }
                            nextToken(2);
                            return 3;
                        }
                        if (this.f76ch != ':') {
                            skipWhitespace();
                        }
                        if (this.f76ch == ':') {
                            int i9 = this.f75bp + 1;
                            this.f75bp = i9;
                            this.f76ch = i9 >= this.text.length() ? JSONLexer.EOI : this.text.charAt(i9);
                            if (this.f76ch != '\"' && this.f76ch != '\'' && this.f76ch != '{' && this.f76ch != '[' && this.f76ch != '0' && this.f76ch != '1' && this.f76ch != '2' && this.f76ch != '3' && this.f76ch != '4' && this.f76ch != '5' && this.f76ch != '6' && this.f76ch != '7' && this.f76ch != '8' && this.f76ch != '9' && this.f76ch != '+' && this.f76ch != '-') {
                                skipWhitespace();
                            }
                            if (this.f76ch == '-' || this.f76ch == '+' || (this.f76ch >= '0' && this.f76ch <= '9')) {
                                next();
                                while (this.f76ch >= '0' && this.f76ch <= '9') {
                                    next();
                                }
                                if (this.f76ch == '.') {
                                    next();
                                    while (this.f76ch >= '0' && this.f76ch <= '9') {
                                        next();
                                    }
                                }
                                if (this.f76ch == 'E' || this.f76ch == 'e') {
                                    next();
                                    if (this.f76ch == '-' || this.f76ch == '+') {
                                        next();
                                    }
                                    while (this.f76ch >= '0' && this.f76ch <= '9') {
                                        next();
                                    }
                                }
                                if (this.f76ch != ',') {
                                    skipWhitespace();
                                }
                                if (this.f76ch == ',') {
                                    next();
                                }
                            } else if (this.f76ch == '\"') {
                                skipString();
                                if (this.f76ch != ',' && this.f76ch != '}') {
                                    skipWhitespace();
                                }
                                if (this.f76ch == ',') {
                                    next();
                                }
                            } else if (this.f76ch == 't') {
                                next();
                                if (this.f76ch == 'r') {
                                    next();
                                    if (this.f76ch == 'u') {
                                        next();
                                        if (this.f76ch == 'e') {
                                            next();
                                        }
                                    }
                                }
                                if (this.f76ch != ',' && this.f76ch != '}') {
                                    skipWhitespace();
                                }
                                if (this.f76ch == ',') {
                                    next();
                                }
                            } else if (this.f76ch == 'n') {
                                next();
                                if (this.f76ch == 'u') {
                                    next();
                                    if (this.f76ch == 'l') {
                                        next();
                                        if (this.f76ch == 'l') {
                                            next();
                                        }
                                    }
                                }
                                if (this.f76ch != ',' && this.f76ch != '}') {
                                    skipWhitespace();
                                }
                                if (this.f76ch == ',') {
                                    next();
                                }
                            } else if (this.f76ch == 'f') {
                                next();
                                if (this.f76ch == 'a') {
                                    next();
                                    if (this.f76ch == 'l') {
                                        next();
                                        if (this.f76ch == 's') {
                                            next();
                                            if (this.f76ch == 'e') {
                                                next();
                                            }
                                        }
                                    }
                                }
                                if (this.f76ch != ',' && this.f76ch != '}') {
                                    skipWhitespace();
                                }
                                if (this.f76ch == ',') {
                                    next();
                                }
                            } else if (this.f76ch == '{') {
                                int i10 = this.f75bp + 1;
                                this.f75bp = i10;
                                this.f76ch = i10 >= this.text.length() ? JSONLexer.EOI : this.text.charAt(i10);
                                if (z) {
                                    this.token = 12;
                                    return 1;
                                }
                                skipObject(false);
                                if (this.token == 13) {
                                    return -1;
                                }
                            } else if (this.f76ch == '[') {
                                next();
                                if (z) {
                                    this.token = 14;
                                    return 2;
                                }
                                skipArray(false);
                                if (this.token == 13) {
                                    return -1;
                                }
                            } else {
                                throw new UnsupportedOperationException();
                            }
                            i = -1;
                            i2 = 15;
                            i3 = 16;
                        } else {
                            throw new JSONException("illegal json, " + info());
                        }
                    } else {
                        throw new UnsupportedOperationException();
                    }
                }
                next();
                nextToken();
                return i;
            }
        }
        nextToken();
        return -1;
    }

    /* JADX WARN: Code restructure failed: missing block: B:101:0x0197, code lost:
    
        if (r14.f76ch == '{') goto L129;
     */
    /* JADX WARN: Code restructure failed: missing block: B:103:0x019b, code lost:
    
        if (r14.f76ch == '[') goto L129;
     */
    /* JADX WARN: Code restructure failed: missing block: B:105:0x019f, code lost:
    
        if (r14.f76ch == '0') goto L129;
     */
    /* JADX WARN: Code restructure failed: missing block: B:107:0x01a5, code lost:
    
        if (r14.f76ch == '1') goto L129;
     */
    /* JADX WARN: Code restructure failed: missing block: B:109:0x01ab, code lost:
    
        if (r14.f76ch == '2') goto L129;
     */
    /* JADX WARN: Code restructure failed: missing block: B:111:0x01b1, code lost:
    
        if (r14.f76ch == '3') goto L129;
     */
    /* JADX WARN: Code restructure failed: missing block: B:113:0x01b7, code lost:
    
        if (r14.f76ch == '4') goto L129;
     */
    /* JADX WARN: Code restructure failed: missing block: B:115:0x01bd, code lost:
    
        if (r14.f76ch == '5') goto L129;
     */
    /* JADX WARN: Code restructure failed: missing block: B:117:0x01c3, code lost:
    
        if (r14.f76ch == '6') goto L129;
     */
    /* JADX WARN: Code restructure failed: missing block: B:119:0x01c9, code lost:
    
        if (r14.f76ch == '7') goto L129;
     */
    /* JADX WARN: Code restructure failed: missing block: B:121:0x01cf, code lost:
    
        if (r14.f76ch == '8') goto L129;
     */
    /* JADX WARN: Code restructure failed: missing block: B:123:0x01d3, code lost:
    
        if (r14.f76ch == '9') goto L129;
     */
    /* JADX WARN: Code restructure failed: missing block: B:125:0x01d7, code lost:
    
        if (r14.f76ch == '+') goto L129;
     */
    /* JADX WARN: Code restructure failed: missing block: B:127:0x01db, code lost:
    
        if (r14.f76ch == '-') goto L129;
     */
    /* JADX WARN: Code restructure failed: missing block: B:128:0x01dd, code lost:
    
        skipWhitespace();
     */
    /* JADX WARN: Code restructure failed: missing block: B:130:0x01e2, code lost:
    
        if (r14.f76ch == '-') goto L199;
     */
    /* JADX WARN: Code restructure failed: missing block: B:132:0x01e6, code lost:
    
        if (r14.f76ch == '+') goto L200;
     */
    /* JADX WARN: Code restructure failed: missing block: B:134:0x01ea, code lost:
    
        if (r14.f76ch < '0') goto L210;
     */
    /* JADX WARN: Code restructure failed: missing block: B:136:0x01ee, code lost:
    
        if (r14.f76ch > '9') goto L211;
     */
    /* JADX WARN: Code restructure failed: missing block: B:139:0x01f3, code lost:
    
        if (r14.f76ch != '\"') goto L203;
     */
    /* JADX WARN: Code restructure failed: missing block: B:140:0x01f5, code lost:
    
        skipString();
     */
    /* JADX WARN: Code restructure failed: missing block: B:141:0x01fa, code lost:
    
        if (r14.f76ch == ',') goto L145;
     */
    /* JADX WARN: Code restructure failed: missing block: B:143:0x01fe, code lost:
    
        if (r14.f76ch == '}') goto L145;
     */
    /* JADX WARN: Code restructure failed: missing block: B:144:0x0200, code lost:
    
        skipWhitespace();
     */
    /* JADX WARN: Code restructure failed: missing block: B:146:0x0205, code lost:
    
        if (r14.f76ch != ',') goto L222;
     */
    /* JADX WARN: Code restructure failed: missing block: B:147:0x0207, code lost:
    
        next();
     */
    /* JADX WARN: Code restructure failed: missing block: B:149:0x020e, code lost:
    
        if (r14.f76ch != '{') goto L214;
     */
    /* JADX WARN: Code restructure failed: missing block: B:150:0x0210, code lost:
    
        r1 = r14.f75bp + 1;
        r14.f75bp = r1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:151:0x021c, code lost:
    
        if (r1 < r14.text.length()) goto L153;
     */
    /* JADX WARN: Code restructure failed: missing block: B:153:0x021f, code lost:
    
        r4 = r14.text.charAt(r1);
     */
    /* JADX WARN: Code restructure failed: missing block: B:154:0x0225, code lost:
    
        r14.f76ch = r4;
        skipObject(false);
     */
    /* JADX WARN: Code restructure failed: missing block: B:156:0x022e, code lost:
    
        if (r14.f76ch != '[') goto L216;
     */
    /* JADX WARN: Code restructure failed: missing block: B:157:0x0230, code lost:
    
        next();
        skipArray(false);
     */
    /* JADX WARN: Code restructure failed: missing block: B:159:0x023d, code lost:
    
        throw new java.lang.UnsupportedOperationException();
     */
    /* JADX WARN: Code restructure failed: missing block: B:160:0x023e, code lost:
    
        next();
     */
    /* JADX WARN: Code restructure failed: missing block: B:162:0x0243, code lost:
    
        if (r14.f76ch < '0') goto L229;
     */
    /* JADX WARN: Code restructure failed: missing block: B:164:0x0247, code lost:
    
        if (r14.f76ch > '9') goto L230;
     */
    /* JADX WARN: Code restructure failed: missing block: B:165:0x0249, code lost:
    
        next();
     */
    /* JADX WARN: Code restructure failed: missing block: B:167:0x0251, code lost:
    
        if (r14.f76ch != '.') goto L174;
     */
    /* JADX WARN: Code restructure failed: missing block: B:168:0x0253, code lost:
    
        next();
     */
    /* JADX WARN: Code restructure failed: missing block: B:170:0x0258, code lost:
    
        if (r14.f76ch < '0') goto L231;
     */
    /* JADX WARN: Code restructure failed: missing block: B:172:0x025c, code lost:
    
        if (r14.f76ch > '9') goto L232;
     */
    /* JADX WARN: Code restructure failed: missing block: B:173:0x025e, code lost:
    
        next();
     */
    /* JADX WARN: Code restructure failed: missing block: B:175:0x0266, code lost:
    
        if (r14.f76ch == 'E') goto L178;
     */
    /* JADX WARN: Code restructure failed: missing block: B:177:0x026c, code lost:
    
        if (r14.f76ch != 'e') goto L188;
     */
    /* JADX WARN: Code restructure failed: missing block: B:178:0x026e, code lost:
    
        next();
     */
    /* JADX WARN: Code restructure failed: missing block: B:179:0x0273, code lost:
    
        if (r14.f76ch == '-') goto L182;
     */
    /* JADX WARN: Code restructure failed: missing block: B:181:0x0277, code lost:
    
        if (r14.f76ch != '+') goto L235;
     */
    /* JADX WARN: Code restructure failed: missing block: B:182:0x0279, code lost:
    
        next();
     */
    /* JADX WARN: Code restructure failed: missing block: B:184:0x027e, code lost:
    
        if (r14.f76ch < '0') goto L233;
     */
    /* JADX WARN: Code restructure failed: missing block: B:186:0x0282, code lost:
    
        if (r14.f76ch > '9') goto L234;
     */
    /* JADX WARN: Code restructure failed: missing block: B:187:0x0284, code lost:
    
        next();
     */
    /* JADX WARN: Code restructure failed: missing block: B:189:0x028a, code lost:
    
        if (r14.f76ch == ',') goto L191;
     */
    /* JADX WARN: Code restructure failed: missing block: B:190:0x028c, code lost:
    
        skipWhitespace();
     */
    /* JADX WARN: Code restructure failed: missing block: B:192:0x0291, code lost:
    
        if (r14.f76ch != ',') goto L218;
     */
    /* JADX WARN: Code restructure failed: missing block: B:193:0x0293, code lost:
    
        next();
     */
    /* JADX WARN: Code restructure failed: missing block: B:195:0x02af, code lost:
    
        throw new com.alibaba.fastjson.JSONException("illegal json, " + info());
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x00a7, code lost:
    
        r8 = 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:41:0x00aa, code lost:
    
        if (r8 >= r15.length) goto L227;
     */
    /* JADX WARN: Code restructure failed: missing block: B:43:0x00b0, code lost:
    
        if (r6 != r15[r8]) goto L45;
     */
    /* JADX WARN: Code restructure failed: missing block: B:45:0x00b3, code lost:
    
        r8 = r8 + 1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:46:0x00b6, code lost:
    
        r8 = -1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:48:0x00bf, code lost:
    
        if (r8 == (-1)) goto L87;
     */
    /* JADX WARN: Code restructure failed: missing block: B:50:0x00c3, code lost:
    
        if (r14.f76ch == ':') goto L52;
     */
    /* JADX WARN: Code restructure failed: missing block: B:51:0x00c5, code lost:
    
        skipWhitespace();
     */
    /* JADX WARN: Code restructure failed: missing block: B:53:0x00ca, code lost:
    
        if (r14.f76ch != ':') goto L85;
     */
    /* JADX WARN: Code restructure failed: missing block: B:54:0x00cc, code lost:
    
        r15 = r14.f75bp + 1;
        r14.f75bp = r15;
     */
    /* JADX WARN: Code restructure failed: missing block: B:55:0x00d8, code lost:
    
        if (r15 < r14.text.length()) goto L57;
     */
    /* JADX WARN: Code restructure failed: missing block: B:56:0x00da, code lost:
    
        r15 = com.alibaba.fastjson.parser.JSONLexer.EOI;
     */
    /* JADX WARN: Code restructure failed: missing block: B:57:0x00dd, code lost:
    
        r15 = r14.text.charAt(r15);
     */
    /* JADX WARN: Code restructure failed: missing block: B:58:0x00e3, code lost:
    
        r14.f76ch = r15;
     */
    /* JADX WARN: Code restructure failed: missing block: B:59:0x00e7, code lost:
    
        if (r14.f76ch != ',') goto L65;
     */
    /* JADX WARN: Code restructure failed: missing block: B:60:0x00e9, code lost:
    
        r15 = r14.f75bp + 1;
        r14.f75bp = r15;
     */
    /* JADX WARN: Code restructure failed: missing block: B:61:0x00f5, code lost:
    
        if (r15 < r14.text.length()) goto L63;
     */
    /* JADX WARN: Code restructure failed: missing block: B:63:0x00f8, code lost:
    
        r4 = r14.text.charAt(r15);
     */
    /* JADX WARN: Code restructure failed: missing block: B:64:0x00fe, code lost:
    
        r14.f76ch = r4;
        r14.token = 16;
     */
    /* JADX WARN: Code restructure failed: missing block: B:66:0x0107, code lost:
    
        if (r14.f76ch != ']') goto L72;
     */
    /* JADX WARN: Code restructure failed: missing block: B:67:0x0109, code lost:
    
        r15 = r14.f75bp + 1;
        r14.f75bp = r15;
     */
    /* JADX WARN: Code restructure failed: missing block: B:68:0x0115, code lost:
    
        if (r15 < r14.text.length()) goto L70;
     */
    /* JADX WARN: Code restructure failed: missing block: B:70:0x0118, code lost:
    
        r4 = r14.text.charAt(r15);
     */
    /* JADX WARN: Code restructure failed: missing block: B:71:0x011e, code lost:
    
        r14.f76ch = r4;
        r14.token = 15;
     */
    /* JADX WARN: Code restructure failed: missing block: B:73:0x0127, code lost:
    
        if (r14.f76ch != '}') goto L79;
     */
    /* JADX WARN: Code restructure failed: missing block: B:74:0x0129, code lost:
    
        r15 = r14.f75bp + 1;
        r14.f75bp = r15;
     */
    /* JADX WARN: Code restructure failed: missing block: B:75:0x0135, code lost:
    
        if (r15 < r14.text.length()) goto L77;
     */
    /* JADX WARN: Code restructure failed: missing block: B:77:0x0138, code lost:
    
        r4 = r14.text.charAt(r15);
     */
    /* JADX WARN: Code restructure failed: missing block: B:78:0x013e, code lost:
    
        r14.f76ch = r4;
        r14.token = 13;
     */
    /* JADX WARN: Code restructure failed: missing block: B:80:0x0147, code lost:
    
        if (r14.f76ch < '0') goto L84;
     */
    /* JADX WARN: Code restructure failed: missing block: B:82:0x014b, code lost:
    
        if (r14.f76ch > '9') goto L84;
     */
    /* JADX WARN: Code restructure failed: missing block: B:83:0x014d, code lost:
    
        r14.f78sp = 0;
        r14.pos = r14.f75bp;
        scanNumber();
     */
    /* JADX WARN: Code restructure failed: missing block: B:84:0x0157, code lost:
    
        nextToken(2);
     */
    /* JADX WARN: Code restructure failed: missing block: B:85:0x015b, code lost:
    
        r14.matchStat = 3;
     */
    /* JADX WARN: Code restructure failed: missing block: B:86:0x015e, code lost:
    
        return r8;
     */
    /* JADX WARN: Code restructure failed: missing block: B:88:0x0161, code lost:
    
        if (r14.f76ch == ':') goto L90;
     */
    /* JADX WARN: Code restructure failed: missing block: B:89:0x0163, code lost:
    
        skipWhitespace();
     */
    /* JADX WARN: Code restructure failed: missing block: B:91:0x0168, code lost:
    
        if (r14.f76ch != ':') goto L209;
     */
    /* JADX WARN: Code restructure failed: missing block: B:92:0x016a, code lost:
    
        r3 = r14.f75bp + 1;
        r14.f75bp = r3;
     */
    /* JADX WARN: Code restructure failed: missing block: B:93:0x0176, code lost:
    
        if (r3 < r14.text.length()) goto L95;
     */
    /* JADX WARN: Code restructure failed: missing block: B:94:0x0178, code lost:
    
        r3 = com.alibaba.fastjson.parser.JSONLexer.EOI;
     */
    /* JADX WARN: Code restructure failed: missing block: B:95:0x017b, code lost:
    
        r3 = r14.text.charAt(r3);
     */
    /* JADX WARN: Code restructure failed: missing block: B:96:0x0181, code lost:
    
        r14.f76ch = r3;
     */
    /* JADX WARN: Code restructure failed: missing block: B:97:0x018d, code lost:
    
        if (r14.f76ch == '\"') goto L129;
     */
    /* JADX WARN: Code restructure failed: missing block: B:99:0x0193, code lost:
    
        if (r14.f76ch == '\'') goto L129;
     */
    @Override // com.alibaba.fastjson.parser.JSONLexerBase
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public int seekObjectToField(long[] jArr) {
        if (this.token != 12 && this.token != 16) {
            throw new UnsupportedOperationException();
        }
        while (this.f76ch != '}') {
            char c = this.f76ch;
            char cCharAt = JSONLexer.EOI;
            if (c == 26) {
                this.matchStat = -1;
                return -1;
            }
            if (this.f76ch != '\"') {
                skipWhitespace();
            }
            if (this.f76ch == '\"') {
                int i = this.f75bp + 1;
                long j = TypeUtils.fnv1a_64_magic_hashcode;
                while (true) {
                    if (i >= this.text.length()) {
                        break;
                    }
                    char cCharAt2 = this.text.charAt(i);
                    if (cCharAt2 == '\\') {
                        i++;
                        if (i == this.text.length()) {
                            throw new JSONException("unclosed str, " + info());
                        }
                        cCharAt2 = this.text.charAt(i);
                    }
                    if (cCharAt2 == '\"') {
                        this.f75bp = i + 1;
                        this.f76ch = this.f75bp >= this.text.length() ? JSONLexer.EOI : this.text.charAt(this.f75bp);
                    } else {
                        j = (j ^ ((long) cCharAt2)) * TypeUtils.fnv1a_64_magic_prime;
                        i++;
                    }
                }
            } else {
                throw new UnsupportedOperationException();
            }
        }
        next();
        nextToken();
        this.matchStat = -1;
        return -1;
    }

    @Override // com.alibaba.fastjson.parser.JSONLexerBase, com.alibaba.fastjson.parser.JSONLexer
    public String scanTypeName(SymbolTable symbolTable) {
        int iIndexOf;
        if (!this.text.startsWith("\"@type\":\"", this.f75bp) || (iIndexOf = this.text.indexOf(34, this.f75bp + 9)) == -1) {
            return null;
        }
        this.f75bp += 9;
        int iCharAt = 0;
        for (int i = this.f75bp; i < iIndexOf; i++) {
            iCharAt = (iCharAt * 31) + this.text.charAt(i);
        }
        String strAddSymbol = addSymbol(this.f75bp, iIndexOf - this.f75bp, iCharAt, symbolTable);
        char cCharAt = this.text.charAt(iIndexOf + 1);
        if (cCharAt != ',' && cCharAt != ']') {
            return null;
        }
        this.f75bp = iIndexOf + 2;
        this.f76ch = this.text.charAt(this.f75bp);
        return strAddSymbol;
    }
}
