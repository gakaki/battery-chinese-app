package io.dcloud.uts;

import android.os.Build;
import com.taobao.weex.p023el.parse.Operators;
import com.taobao.weex.p024ui.component.WXBasicComponentType;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.util.ExifInterface;
import io.dcloud.uts.android.ClassLogWrapper;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.Arrays;
import java.util.Iterator;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.collections.IndexedValue;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.IntRange;
import kotlin.ranges.LongRange;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: Number.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(m7525d1 = {"\u0000D\n\u0000\n\u0002\u0010\u0006\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u0004\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u000f\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\b\u000f\u001a\u0016\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b\u001a\u0016\u0010\f\u001a\u00020\u00072\u0006\u0010\r\u001a\u00020\u00012\u0006\u0010\n\u001a\u00020\u000b\u001a\u0016\u0010\u000e\u001a\u00020\u00072\u0006\u0010\r\u001a\u00020\u000f2\u0006\u0010\n\u001a\u00020\u000b\u001a\u000e\u0010\u0010\u001a\u00020\u00112\u0006\u0010\b\u001a\u00020\u000f\u001a\u000e\u0010\u0012\u001a\u00020\u00112\u0006\u0010\b\u001a\u00020\u000f\u001a\u001a\u0010\u0013\u001a\u00020\u00112\b\u0010\u0014\u001a\u0004\u0018\u00010\u000f2\b\u0010\u0015\u001a\u0004\u0018\u00010\u000f\u001a\u000e\u0010\u0016\u001a\u00020\u000f2\u0006\u0010\u0017\u001a\u00020\u0007\u001a\u0010\u0010\u0018\u001a\u00020\u000f2\u0006\u0010\u0017\u001a\u00020\u0007H\u0002\u001a\u001a\u0010\u0019\u001a\u00020\u000f2\u0006\u0010\u0017\u001a\u00020\u00072\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u000f\u001a\u001a\u0010\u001a\u001a\u00020\u000f2\u0006\u0010\u0017\u001a\u00020\u00072\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u000f\u001a\u0015\u0010\u001b\u001a\u00020\u000f*\u00020\u000f2\u0006\u0010\u001c\u001a\u00020\u000fH\u0086\u0004\u001a\u0015\u0010\u001d\u001a\u00020\u000b*\u00020\u000f2\u0006\u0010\u001e\u001a\u00020\u000fH\u0086\u0002\u001a\r\u0010\u001f\u001a\u00020\u000f*\u00020\u000fH\u0086\u0002\u001a\u0015\u0010 \u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u001e\u001a\u00020!H\u0086\u0002\u001a\u0015\u0010 \u001a\u00020\u000f*\u00020\u000f2\u0006\u0010\u001e\u001a\u00020\u000fH\u0086\u0002\u001a\r\u0010\"\u001a\u00020\u000f*\u00020\u000fH\u0086\u0002\u001a\n\u0010#\u001a\u00020\u000f*\u00020\u000f\u001a\u0015\u0010$\u001a\u00020\u000f*\u00020\u000f2\u0006\u0010\u001e\u001a\u00020\u000fH\u0086\u0002\u001a\u0015\u0010%\u001a\u00020\u000f*\u00020\u000f2\u0006\u0010\u001c\u001a\u00020\u000fH\u0086\u0004\u001a\u0015\u0010&\u001a\u00020\u000f*\u00020\u000f2\u0006\u0010\u001e\u001a\u00020\u000fH\u0086\u0002\u001a\u0015\u0010&\u001a\u00020\u0007*\u00020\u000f2\u0006\u0010\u001e\u001a\u00020\u0007H\u0086\u0002\u001a\u0015\u0010'\u001a\u00020(*\u00020\u000b2\u0006\u0010\u001e\u001a\u00020\u000fH\u0086\u0002\u001a\u0015\u0010'\u001a\u00020)*\u00020*2\u0006\u0010\u001e\u001a\u00020\u000fH\u0086\u0002\u001a\u0015\u0010'\u001a\u00020(*\u00020\u000f2\u0006\u0010\u001e\u001a\u00020\u000bH\u0086\u0002\u001a\u0015\u0010'\u001a\u00020)*\u00020\u000f2\u0006\u0010\u001e\u001a\u00020*H\u0086\u0002\u001a\u0015\u0010'\u001a\u00020(*\u00020\u000f2\u0006\u0010\u001e\u001a\u00020\u000fH\u0086\u0002\u001a\u0015\u0010+\u001a\u00020\u000f*\u00020\u000f2\u0006\u0010\u001e\u001a\u00020\u000fH\u0086\u0002\u001a\u0015\u0010,\u001a\u00020\u000f*\u00020\u000f2\u0006\u0010\u001c\u001a\u00020\u000fH\u0086\u0004\u001a\u0015\u0010-\u001a\u00020\u000f*\u00020\u000f2\u0006\u0010\u001c\u001a\u00020\u000fH\u0086\u0004\u001a\u0015\u0010.\u001a\u00020\u000f*\u00020\u000f2\u0006\u0010\u001e\u001a\u00020\u000fH\u0086\u0002\u001a\u0014\u0010/\u001a\u00020\u0007*\u00020\u000f2\b\b\u0002\u00100\u001a\u00020\u000f\u001a\u0012\u00101\u001a\u00020\u0007*\u00020\u000f2\u0006\u00102\u001a\u00020\u000f\u001a\u0014\u00103\u001a\u00020\u0007*\u00020\u000f2\b\b\u0002\u0010\n\u001a\u00020\u000f\u001a\r\u00104\u001a\u00020\u000f*\u00020\u000fH\u0086\u0002\u001a\r\u00105\u001a\u00020\u000f*\u00020\u000fH\u0086\u0002\u001a\u0015\u00106\u001a\u00020\u000f*\u00020\u000f2\u0006\u0010\u001c\u001a\u00020\u000fH\u0086\u0004\u001a\n\u00107\u001a\u00020\u000f*\u00020\u000f\u001a\u0015\u00108\u001a\u00020\u000f*\u00020\u000f2\u0006\u0010\u001c\u001a\u00020\u000fH\u0086\u0004\"\u0014\u0010\u0000\u001a\u00020\u0001X\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\u0002\u0010\u0003\"\u0014\u0010\u0004\u001a\u00020\u0001X\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0003¨\u00069"}, m7526d2 = {"Infinity", "", "getInfinity", "()D", "NaN", "getNaN", "bigIntToString", "", "number", "Ljava/math/BigDecimal;", "radix", "", "doubleToString", "value", "intToString", "", "isFinite", "", "isNaN", "numberEquals", "a", "b", "parseFloat", "string", "parseFloatInternal", "parseInt", "parseIntInternal", "and", "next", "compareTo", "other", "dec", WXBasicComponentType.DIV, "Lio/dcloud/uts/UTSNumber;", "inc", "inv", "minus", "or", IApp.ConfigProperty.CONFIG_PLUS, "rangeTo", "Lkotlin/ranges/IntRange;", "Lkotlin/ranges/LongRange;", "", "rem", "shl", "shr", "times", "toFixed", "fractionDigits", "toPrecision", "precision", "toString", "unaryMinus", "unaryPlus", "ushr", "valueOf", "xor", "utsplugin_release"}, m7527k = 2, m7528mv = {1, 8, 0}, m7530xi = 48)
public final class NumberKt {
    private static final double Infinity = Double.POSITIVE_INFINITY;
    private static final double NaN = Double.NaN;

    public static final double getInfinity() {
        return Infinity;
    }

    public static final double getNaN() {
        return NaN;
    }

    public static final Number valueOf(Number number) {
        Intrinsics.checkNotNullParameter(number, "<this>");
        return number;
    }

    public static final boolean numberEquals(Number number, Number number2) {
        boolean z;
        boolean z2;
        boolean z3;
        boolean z4;
        boolean z5;
        if (number == null && number2 == null) {
            return true;
        }
        if (number2 == null || number == null) {
            return false;
        }
        boolean z6 = number instanceof UTSNumber;
        if (z6 && (number2 instanceof UTSNumber)) {
            return numberEquals(Double.valueOf(((UTSNumber) number).getValue()), Double.valueOf(((UTSNumber) number2).getValue()));
        }
        if (z6) {
            return numberEquals(Double.valueOf(((UTSNumber) number).getValue()), number2);
        }
        if (number2 instanceof UTSNumber) {
            return numberEquals(number, Double.valueOf(((UTSNumber) number2).getValue()));
        }
        boolean z7 = number instanceof Double;
        if ((z7 && (number2 instanceof Double)) || ((((z = number instanceof Float)) && (number2 instanceof Float)) || ((((z2 = number instanceof Integer)) && (number2 instanceof Integer)) || ((((z3 = number instanceof Long)) && (number2 instanceof Long)) || ((((z4 = number instanceof Short)) && (number2 instanceof Short)) || (((z5 = number instanceof Byte)) && (number2 instanceof Byte))))))) {
            return Intrinsics.areEqual(number, number2);
        }
        if (z7) {
            if (number2 instanceof Float) {
                return Intrinsics.areEqual(number.floatValue(), (Float) number2);
            }
            return Intrinsics.areEqual((Double) number, number2.doubleValue());
        }
        if (z) {
            if (number2 instanceof Double) {
                return Intrinsics.areEqual((Float) number, number2.floatValue());
            }
            return Intrinsics.areEqual((Float) number, number2.floatValue());
        }
        if (z3) {
            if (number2 instanceof Double) {
                return Intrinsics.areEqual(number.doubleValue(), (Double) number2);
            }
            if (number2 instanceof Float) {
                return Intrinsics.areEqual(number.floatValue(), (Float) number2);
            }
            return Intrinsics.areEqual(number, Long.valueOf(number2.longValue()));
        }
        if (z2) {
            if (number2 instanceof Double) {
                return Intrinsics.areEqual(number.doubleValue(), (Double) number2);
            }
            if (number2 instanceof Float) {
                return Intrinsics.areEqual(number.floatValue(), (Float) number2);
            }
            boolean z8 = number2 instanceof Long;
            if (z8) {
                return z8 && number.longValue() == number2.longValue();
            }
            return Intrinsics.areEqual(number, Integer.valueOf(number2.intValue()));
        }
        if (z4) {
            if (number2 instanceof Double) {
                return Intrinsics.areEqual(number.doubleValue(), (Double) number2);
            }
            if (number2 instanceof Float) {
                return Intrinsics.areEqual(number.floatValue(), (Float) number2);
            }
            boolean z9 = number2 instanceof Long;
            if (z9) {
                return z9 && number.longValue() == number2.longValue();
            }
            return number.intValue() == number2.intValue();
        }
        if (!z5) {
            return number.intValue() == number2.intValue();
        }
        if (number2 instanceof Double) {
            return Intrinsics.areEqual(number.doubleValue(), (Double) number2);
        }
        if (number2 instanceof Float) {
            return Intrinsics.areEqual(number.floatValue(), (Float) number2);
        }
        boolean z10 = number2 instanceof Long;
        if (z10) {
            return z10 && number.longValue() == number2.longValue();
        }
        return number.intValue() == number2.intValue();
    }

    public static final boolean isFinite(Number number) {
        Intrinsics.checkNotNullParameter(number, "number");
        return UTSNumber.INSTANCE.isFinite(number);
    }

    public static final boolean isNaN(Number number) {
        Intrinsics.checkNotNullParameter(number, "number");
        return UTSNumber.INSTANCE.isNaN(number);
    }

    private static final Number parseFloatInternal(String str) {
        String string = StringsKt.trim((CharSequence) str).toString();
        MatchResult matchResultFind$default = Regex.find$default(new Regex("[^\\d+-.Ee]"), string, 0, 2, null);
        if (matchResultFind$default != null) {
            string = StringKt.substring(str, (Number) 0, Integer.valueOf(matchResultFind$default.getRange().getFirst()));
        }
        String string2 = StringsKt.trim((CharSequence) string).toString();
        String str2 = string2;
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) ExifInterface.LONGITUDE_EAST, false, 2, (java.lang.Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "e", false, 2, (java.lang.Object) null)) {
            return Double.valueOf(new BigDecimal(string2).doubleValue());
        }
        if (!StringsKt.contains$default((CharSequence) str2, (CharSequence) Operators.DOT_STR, false, 2, (java.lang.Object) null)) {
            Number longOrNull = StringsKt.toLongOrNull(string2);
            if (longOrNull == null) {
                longOrNull = Double.valueOf(Double.NaN);
            }
            return longOrNull;
        }
        Double doubleOrNull = StringsKt.toDoubleOrNull(string2);
        if (doubleOrNull == null) {
            doubleOrNull = Double.valueOf(Double.NaN);
        }
        return doubleOrNull;
    }

    public static final Number parseFloat(String string) {
        Intrinsics.checkNotNullParameter(string, "string");
        Number floatInternal = parseFloatInternal(string);
        return !(floatInternal instanceof UTSNumber) ? new UTSNumber(floatInternal) : floatInternal;
    }

    public static /* synthetic */ Number parseIntInternal$default(String str, Number number, int i, java.lang.Object obj) {
        if ((i & 2) != 0) {
            number = (Number) 0;
        }
        return parseIntInternal(str, number);
    }

    public static final Number parseIntInternal(String string, Number number) {
        int iIntValue;
        String strSubstring;
        String strSubstring$default;
        Double dValueOf;
        Intrinsics.checkNotNullParameter(string, "string");
        String str = string;
        if (StringsKt.isBlank(str)) {
            return Double.valueOf(Double.NaN);
        }
        if (number == null || Intrinsics.areEqual((java.lang.Object) number, (java.lang.Object) 0)) {
            iIntValue = 0;
        } else if (CollectionsKt.contains(new IntRange(2, 36), number)) {
            iIntValue = number.intValue();
        } else {
            return Double.valueOf(Double.NaN);
        }
        String lowerCase = StringKt.toLowerCase(StringsKt.trim((CharSequence) str).toString());
        if (StringsKt.startsWith$default(lowerCase, Operators.PLUS, false, 2, (java.lang.Object) null) || StringsKt.startsWith$default(lowerCase, Operators.SUB, false, 2, (java.lang.Object) null)) {
            strSubstring = StringKt.substring(lowerCase, (Number) 0, (Number) 1);
            strSubstring$default = StringKt.substring$default(lowerCase, (Number) 1, null, 2, null);
        } else {
            strSubstring = "";
            strSubstring$default = lowerCase;
        }
        if (iIntValue == 0) {
            if (!StringsKt.startsWith$default(strSubstring$default, "0x", false, 2, (java.lang.Object) null) || strSubstring$default.length() <= 2) {
                iIntValue = 10;
            } else {
                strSubstring$default = StringKt.substring$default(strSubstring$default, (Number) 2, null, 2, null);
                iIntValue = 16;
            }
        } else if (iIntValue == 16 && StringsKt.startsWith$default(lowerCase, "0x", false, 2, (java.lang.Object) null)) {
            strSubstring$default = StringKt.substring$default(strSubstring$default, (Number) 2, null, 2, null);
        }
        String strSubstring2 = StringKt.substring("0123456789abcdefghijklmnopqrstuvwxyz", (Number) 0, Integer.valueOf(iIntValue));
        Iterator<IndexedValue<Character>> it = StringsKt.withIndex(strSubstring$default).iterator();
        double d = 0.0d;
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            IndexedValue<Character> next = it.next();
            int iIndexOf$default = StringsKt.indexOf$default((CharSequence) strSubstring2, next.getValue().charValue(), 0, false, 6, (java.lang.Object) null);
            if (iIndexOf$default < 0) {
                if (next.getIndex() == 0) {
                    return Double.valueOf(Double.NaN);
                }
            } else {
                double d2 = iIntValue;
                Double.isNaN(d2);
                double d3 = d * d2;
                double d4 = iIndexOf$default;
                Double.isNaN(d4);
                d = d3 + d4;
            }
        }
        if (d < 2.147483647E9d) {
            dValueOf = Integer.valueOf((int) d);
        } else if (d < 9.223372036854776E18d) {
            dValueOf = Long.valueOf((long) d);
        } else {
            dValueOf = Double.valueOf(d);
        }
        return Intrinsics.areEqual(strSubstring, Operators.SUB) ? unaryMinus(dValueOf) : dValueOf;
    }

    public static /* synthetic */ Number parseInt$default(String str, Number number, int i, java.lang.Object obj) {
        if ((i & 2) != 0) {
            number = (Number) 0;
        }
        return parseInt(str, number);
    }

    public static final Number parseInt(String string, Number number) {
        Intrinsics.checkNotNullParameter(string, "string");
        Number intInternal = parseIntInternal(string, number);
        return !(intInternal instanceof UTSNumber) ? new UTSNumber(intInternal) : intInternal;
    }

    public static /* synthetic */ String toFixed$default(Number number, Number number2, int i, java.lang.Object obj) {
        if ((i & 1) != 0) {
            number2 = (Number) 0;
        }
        return toFixed(number, number2);
    }

    public static final String toFixed(Number number, Number fractionDigits) {
        Intrinsics.checkNotNullParameter(number, "<this>");
        Intrinsics.checkNotNullParameter(fractionDigits, "fractionDigits");
        if (Build.VERSION.SDK_INT <= 23) {
            if (Intrinsics.areEqual(number, Double.valueOf(Double.NEGATIVE_INFINITY))) {
                return "-Infinity";
            }
            if (Intrinsics.areEqual(number, Double.valueOf(Double.POSITIVE_INFINITY))) {
                return "Infinity";
            }
            if (UTSNumber.INSTANCE.isNaN(number)) {
                return "NaN";
            }
            String plainValue = new BigDecimal(number.doubleValue()).setScale(fractionDigits.intValue(), RoundingMode.HALF_EVEN).toPlainString();
            if (number.doubleValue() < 0.0d) {
                Intrinsics.checkNotNullExpressionValue(plainValue, "plainValue");
                if (Double.parseDouble(plainValue) == 0.0d) {
                    return Operators.SUB + plainValue;
                }
            }
            Intrinsics.checkNotNullExpressionValue(plainValue, "plainValue");
            return plainValue;
        }
        String str = String.format("%." + fractionDigits + 'f', Arrays.copyOf(new java.lang.Object[]{Double.valueOf(number.doubleValue())}, 1));
        Intrinsics.checkNotNullExpressionValue(str, "format(this, *args)");
        return str;
    }

    public static /* synthetic */ String toString$default(Number number, Number number2, int i, java.lang.Object obj) {
        if ((i & 1) != 0) {
            number2 = (Number) 10;
        }
        return toString(number, number2);
    }

    public static final String toString(Number number, Number radix) {
        Intrinsics.checkNotNullParameter(number, "<this>");
        Intrinsics.checkNotNullParameter(radix, "radix");
        if ((number instanceof Double) || (number instanceof Float)) {
            return doubleToString(number.doubleValue(), radix.intValue());
        }
        return intToString(number, radix.intValue());
    }

    public static final String intToString(Number value, int i) {
        Intrinsics.checkNotNullParameter(value, "value");
        String str = "";
        if (i < 2 || i > 36) {
            return "";
        }
        if (i == 10) {
            return value.toString();
        }
        long jAbs = java.lang.Math.abs(value.longValue());
        do {
            long j = i;
            str = StringKt.get("0123456789abcdefghijklmnopqrstuvwxyz", Long.valueOf(jAbs % j)) + str;
            jAbs /= j;
        } while (jAbs > 0);
        if (value.doubleValue() >= 0.0d) {
            return str;
        }
        return Operators.SUB + str;
    }

    public static final String bigIntToString(BigDecimal number, int i) {
        Intrinsics.checkNotNullParameter(number, "number");
        char[] charArray = "0123456789abcdefghijklmnopqrstuvwxyz".toCharArray();
        Intrinsics.checkNotNullExpressionValue(charArray, "this as java.lang.String).toCharArray()");
        BigDecimal quotient = number.abs();
        boolean z = !Intrinsics.areEqual(number, quotient);
        BigDecimal bigDecimal = new BigDecimal(i);
        String str = "";
        while (true) {
            Intrinsics.checkNotNullExpressionValue(quotient, "quotient");
            if (compareTo(quotient, (Number) 0) <= 0) {
                break;
            }
            BigDecimal[] bigDecimalArrDivideAndRemainder = quotient.divideAndRemainder(bigDecimal);
            BigDecimal bigDecimal2 = bigDecimalArrDivideAndRemainder[0];
            str = charArray[bigDecimalArrDivideAndRemainder[1].intValue()] + str;
            quotient = bigDecimal2;
        }
        if (!z) {
            return str;
        }
        return Operators.SUB + str;
    }

    public static final String doubleToString(double d, int i) {
        double dFloor;
        double dAbs;
        String strIntToString;
        String str;
        String str2 = "";
        if (i < 2 || i > 36) {
            return "";
        }
        if (Double.isNaN(d)) {
            return "NaN";
        }
        if (d == Double.POSITIVE_INFINITY) {
            return "Infinity";
        }
        if (d == Double.NEGATIVE_INFINITY) {
            return "-Infinity";
        }
        if (i == 10) {
            return ClassLogWrapper.INSTANCE.wrapNumberText(Double.valueOf(d));
        }
        if (d < 0.0d) {
            dFloor = java.lang.Math.ceil(d);
            dAbs = java.lang.Math.abs(dFloor - d);
        } else {
            dFloor = java.lang.Math.floor(d);
            dAbs = d - dFloor;
        }
        if (dFloor > 9.223372036854776E18d) {
            BigDecimal bigDecimalValueOf = BigDecimal.valueOf(dFloor);
            Intrinsics.checkNotNullExpressionValue(bigDecimalValueOf, "valueOf(integerPart)");
            strIntToString = bigIntToString(bigDecimalValueOf, i);
        } else {
            strIntToString = intToString(Double.valueOf(d), i);
        }
        while (dAbs > 0.0d && str2.length() < 60) {
            double d2 = i;
            Double.isNaN(d2);
            double d3 = dAbs * d2;
            double dFloor2 = java.lang.Math.floor(d3);
            if (dFloor2 > 9.223372036854776E18d) {
                str = str2 + bigIntToString(new BigDecimal(dFloor2), i);
            } else {
                str = str2 + intToString(Long.valueOf((long) dFloor2), i);
            }
            str2 = str;
            dAbs = d3 - dFloor2;
        }
        if (str2.length() == 0) {
            return strIntToString;
        }
        return strIntToString + Operators.DOT + str2;
    }

    public static final String toPrecision(Number number, Number precision) {
        Intrinsics.checkNotNullParameter(number, "<this>");
        Intrinsics.checkNotNullParameter(precision, "precision");
        StringBuilder sb = new StringBuilder("%.");
        if (precision.intValue() <= 0) {
            precision = (Number) 16;
        }
        sb.append(precision);
        sb.append('g');
        String str = String.format(sb.toString(), Arrays.copyOf(new java.lang.Object[]{number}, 1));
        Intrinsics.checkNotNullExpressionValue(str, "format(this, *args)");
        return StringKt.replace(StringKt.replace(str, "e+0", "e+"), "e-0", "e-");
    }

    public static final int compareTo(Number number, Number other) {
        Intrinsics.checkNotNullParameter(number, "<this>");
        Intrinsics.checkNotNullParameter(other, "other");
        if (number instanceof Byte) {
            byte bByteValue = number.byteValue();
            return other instanceof Integer ? Intrinsics.compare((int) bByteValue, other.intValue()) : other instanceof Byte ? Intrinsics.compare((int) bByteValue, (int) other.byteValue()) : other instanceof Short ? Intrinsics.compare((int) bByteValue, (int) other.shortValue()) : other instanceof Long ? Intrinsics.compare(bByteValue, other.longValue()) : other instanceof Float ? Float.compare(bByteValue, other.floatValue()) : Double.compare(bByteValue, other.doubleValue());
        }
        if (number instanceof Short) {
            short sShortValue = number.shortValue();
            return other instanceof Integer ? Intrinsics.compare((int) sShortValue, other.intValue()) : other instanceof Byte ? Intrinsics.compare((int) sShortValue, (int) other.byteValue()) : other instanceof Short ? Intrinsics.compare((int) sShortValue, (int) other.shortValue()) : other instanceof Long ? Intrinsics.compare(sShortValue, other.longValue()) : other instanceof Float ? Float.compare(sShortValue, other.floatValue()) : Double.compare(sShortValue, other.doubleValue());
        }
        if (number instanceof Integer) {
            int iIntValue = number.intValue();
            return other instanceof Integer ? Intrinsics.compare(iIntValue, other.intValue()) : other instanceof Byte ? Intrinsics.compare(iIntValue, (int) other.byteValue()) : other instanceof Short ? Intrinsics.compare(iIntValue, (int) other.shortValue()) : other instanceof Long ? Intrinsics.compare(iIntValue, other.longValue()) : other instanceof Float ? Float.compare(iIntValue, other.floatValue()) : Double.compare(iIntValue, other.doubleValue());
        }
        if (number instanceof Long) {
            long jLongValue = number.longValue();
            return other instanceof Integer ? Intrinsics.compare(jLongValue, other.intValue()) : other instanceof Byte ? Intrinsics.compare(jLongValue, other.byteValue()) : other instanceof Short ? Intrinsics.compare(jLongValue, other.shortValue()) : other instanceof Long ? Intrinsics.compare(jLongValue, other.longValue()) : other instanceof Float ? Float.compare(jLongValue, other.floatValue()) : Double.compare(jLongValue, other.doubleValue());
        }
        if (number instanceof Float) {
            float fFloatValue = number.floatValue();
            return other instanceof Integer ? Float.compare(fFloatValue, other.intValue()) : other instanceof Byte ? Float.compare(fFloatValue, other.byteValue()) : other instanceof Short ? Float.compare(fFloatValue, other.shortValue()) : other instanceof Long ? Float.compare(fFloatValue, other.longValue()) : other instanceof Float ? Float.compare(fFloatValue, other.floatValue()) : Double.compare(fFloatValue, other.doubleValue());
        }
        double dDoubleValue = number.doubleValue();
        return other instanceof Integer ? Double.compare(dDoubleValue, other.intValue()) : other instanceof Byte ? Double.compare(dDoubleValue, other.byteValue()) : other instanceof Short ? Double.compare(dDoubleValue, other.shortValue()) : other instanceof Long ? Double.compare(dDoubleValue, other.longValue()) : other instanceof Float ? Double.compare(dDoubleValue, other.floatValue()) : Double.compare(dDoubleValue, other.doubleValue());
    }

    public static final Number plus(Number number, Number other) {
        Number numberValueOf;
        double dDoubleValue;
        Intrinsics.checkNotNullParameter(number, "<this>");
        Intrinsics.checkNotNullParameter(other, "other");
        if ((number instanceof Byte) || (number instanceof Short) || (number instanceof Integer)) {
            int iIntValue = number.intValue();
            if ((other instanceof Integer) || (other instanceof Byte) || (other instanceof Short)) {
                try {
                    return Integer.valueOf(NumberKt$$ExternalSyntheticBackport0.m$1(iIntValue, other.intValue()));
                } catch (ArithmeticException unused) {
                    return Long.valueOf(((long) iIntValue) + other.longValue());
                }
            }
            if (other instanceof Long) {
                try {
                    return Long.valueOf(NumberKt$$ExternalSyntheticBackport0.m$1(iIntValue, other.longValue()));
                } catch (ArithmeticException unused2) {
                    double d = iIntValue;
                    double dDoubleValue2 = other.doubleValue();
                    Double.isNaN(d);
                    return Double.valueOf(d + dDoubleValue2);
                }
            }
            if (other instanceof Float) {
                numberValueOf = Float.valueOf(iIntValue + other.floatValue());
            } else {
                double d2 = iIntValue;
                double dDoubleValue3 = other.doubleValue();
                Double.isNaN(d2);
                numberValueOf = Double.valueOf(d2 + dDoubleValue3);
            }
        } else if (number instanceof Long) {
            long jLongValue = number.longValue();
            if ((other instanceof Integer) || (other instanceof Byte) || (other instanceof Short) || (other instanceof Long)) {
                try {
                    return Long.valueOf(NumberKt$$ExternalSyntheticBackport0.m$1(jLongValue, other.longValue()));
                } catch (ArithmeticException unused3) {
                    double d3 = jLongValue;
                    double dDoubleValue4 = other.doubleValue();
                    Double.isNaN(d3);
                    return Double.valueOf(d3 + dDoubleValue4);
                }
            }
            if (other instanceof Float) {
                numberValueOf = Float.valueOf(jLongValue + other.floatValue());
            } else {
                double d4 = jLongValue;
                double dDoubleValue5 = other.doubleValue();
                Double.isNaN(d4);
                numberValueOf = Double.valueOf(d4 + dDoubleValue5);
            }
        } else if (number instanceof Float) {
            float fFloatValue = number.floatValue();
            if (other instanceof Integer) {
                numberValueOf = Float.valueOf(fFloatValue + other.intValue());
            } else if (other instanceof Byte) {
                numberValueOf = Float.valueOf(fFloatValue + other.byteValue());
            } else if (other instanceof Short) {
                numberValueOf = Float.valueOf(fFloatValue + other.shortValue());
            } else if (other instanceof Long) {
                numberValueOf = Float.valueOf(fFloatValue + other.longValue());
            } else if (other instanceof Float) {
                numberValueOf = Float.valueOf(fFloatValue + other.floatValue());
            } else {
                double d5 = fFloatValue;
                double dDoubleValue6 = other.doubleValue();
                Double.isNaN(d5);
                numberValueOf = Double.valueOf(d5 + dDoubleValue6);
            }
        } else {
            double dDoubleValue7 = number.doubleValue();
            if (other instanceof Integer) {
                dDoubleValue = other.intValue();
                Double.isNaN(dDoubleValue);
            } else if (other instanceof Byte) {
                dDoubleValue = other.byteValue();
                Double.isNaN(dDoubleValue);
            } else if (other instanceof Short) {
                dDoubleValue = other.shortValue();
                Double.isNaN(dDoubleValue);
            } else if (other instanceof Long) {
                dDoubleValue = other.longValue();
                Double.isNaN(dDoubleValue);
            } else if (other instanceof Float) {
                dDoubleValue = other.floatValue();
                Double.isNaN(dDoubleValue);
            } else {
                dDoubleValue = other.doubleValue();
            }
            numberValueOf = Double.valueOf(dDoubleValue7 + dDoubleValue);
        }
        if ((other instanceof UTSNumber) || (number instanceof UTSNumber)) {
            return new UTSNumber(numberValueOf);
        }
        return numberValueOf;
    }

    public static final String plus(Number number, String other) {
        Intrinsics.checkNotNullParameter(number, "<this>");
        Intrinsics.checkNotNullParameter(other, "other");
        return number + other;
    }

    public static final Number minus(Number number, Number other) {
        Number numberValueOf;
        double dDoubleValue;
        Intrinsics.checkNotNullParameter(number, "<this>");
        Intrinsics.checkNotNullParameter(other, "other");
        if ((number instanceof Byte) || (number instanceof Short) || (number instanceof Integer)) {
            int iIntValue = number.intValue();
            if ((other instanceof Integer) || (other instanceof Byte) || (other instanceof Short)) {
                try {
                    return Integer.valueOf(NumberKt$$ExternalSyntheticBackport0.m7513m(iIntValue, other.intValue()));
                } catch (ArithmeticException unused) {
                    return Long.valueOf(((long) iIntValue) - other.longValue());
                }
            }
            if (other instanceof Long) {
                try {
                    return Long.valueOf(NumberKt$$ExternalSyntheticBackport0.m7515m(iIntValue, other.longValue()));
                } catch (ArithmeticException unused2) {
                    double d = iIntValue;
                    double dDoubleValue2 = other.doubleValue();
                    Double.isNaN(d);
                    return Double.valueOf(d - dDoubleValue2);
                }
            }
            if (other instanceof Float) {
                numberValueOf = Float.valueOf(iIntValue - other.floatValue());
            } else {
                double d2 = iIntValue;
                double dDoubleValue3 = other.doubleValue();
                Double.isNaN(d2);
                numberValueOf = Double.valueOf(d2 - dDoubleValue3);
            }
        } else if (number instanceof Long) {
            long jLongValue = number.longValue();
            if ((other instanceof Integer) || (other instanceof Byte) || (other instanceof Short) || (other instanceof Long)) {
                try {
                    return Long.valueOf(NumberKt$$ExternalSyntheticBackport0.m7515m(jLongValue, other.longValue()));
                } catch (ArithmeticException unused3) {
                    double d3 = jLongValue;
                    double dDoubleValue4 = other.doubleValue();
                    Double.isNaN(d3);
                    return Double.valueOf(d3 - dDoubleValue4);
                }
            }
            if (other instanceof Float) {
                numberValueOf = Float.valueOf(jLongValue - other.floatValue());
            } else {
                double d4 = jLongValue;
                double dDoubleValue5 = other.doubleValue();
                Double.isNaN(d4);
                numberValueOf = Double.valueOf(d4 - dDoubleValue5);
            }
        } else if (number instanceof Float) {
            float fFloatValue = number.floatValue();
            if (other instanceof Integer) {
                numberValueOf = Float.valueOf(fFloatValue - other.intValue());
            } else if (other instanceof Byte) {
                numberValueOf = Float.valueOf(fFloatValue - other.byteValue());
            } else if (other instanceof Short) {
                numberValueOf = Float.valueOf(fFloatValue - other.shortValue());
            } else if (other instanceof Long) {
                numberValueOf = Float.valueOf(fFloatValue - other.longValue());
            } else if (other instanceof Float) {
                numberValueOf = Float.valueOf(fFloatValue - other.floatValue());
            } else {
                double d5 = fFloatValue;
                double dDoubleValue6 = other.doubleValue();
                Double.isNaN(d5);
                numberValueOf = Double.valueOf(d5 - dDoubleValue6);
            }
        } else {
            double dDoubleValue7 = number.doubleValue();
            if (other instanceof Integer) {
                dDoubleValue = other.intValue();
                Double.isNaN(dDoubleValue);
            } else if (other instanceof Byte) {
                dDoubleValue = other.byteValue();
                Double.isNaN(dDoubleValue);
            } else if (other instanceof Short) {
                dDoubleValue = other.shortValue();
                Double.isNaN(dDoubleValue);
            } else if (other instanceof Long) {
                dDoubleValue = other.longValue();
                Double.isNaN(dDoubleValue);
            } else if (other instanceof Float) {
                dDoubleValue = other.floatValue();
                Double.isNaN(dDoubleValue);
            } else {
                dDoubleValue = other.doubleValue();
            }
            numberValueOf = Double.valueOf(dDoubleValue7 - dDoubleValue);
        }
        if ((other instanceof UTSNumber) || (number instanceof UTSNumber)) {
            return new UTSNumber(numberValueOf);
        }
        return numberValueOf;
    }

    public static final Number times(Number number, Number other) {
        Number numberValueOf;
        double dDoubleValue;
        Intrinsics.checkNotNullParameter(number, "<this>");
        Intrinsics.checkNotNullParameter(other, "other");
        if ((number instanceof Byte) || (number instanceof Short) || (number instanceof Integer)) {
            int iIntValue = number.intValue();
            if ((other instanceof Integer) || (other instanceof Byte) || (other instanceof Short)) {
                try {
                    return Integer.valueOf(NumberKt$$ExternalSyntheticBackport0.m$2(iIntValue, other.intValue()));
                } catch (ArithmeticException unused) {
                    return Long.valueOf(((long) iIntValue) * other.longValue());
                }
            }
            if (other instanceof Long) {
                try {
                    return Long.valueOf(NumberKt$$ExternalSyntheticBackport0.m$2(iIntValue, other.longValue()));
                } catch (ArithmeticException unused2) {
                    double d = iIntValue;
                    double dDoubleValue2 = other.doubleValue();
                    Double.isNaN(d);
                    return Double.valueOf(d * dDoubleValue2);
                }
            }
            if (other instanceof Float) {
                numberValueOf = Float.valueOf(iIntValue * other.floatValue());
            } else {
                double d2 = iIntValue;
                double dDoubleValue3 = other.doubleValue();
                Double.isNaN(d2);
                numberValueOf = Double.valueOf(d2 * dDoubleValue3);
            }
        } else if (number instanceof Long) {
            long jLongValue = number.longValue();
            if ((other instanceof Integer) || (other instanceof Byte) || (other instanceof Short) || (other instanceof Long)) {
                try {
                    return Long.valueOf(NumberKt$$ExternalSyntheticBackport0.m$2(jLongValue, other.longValue()));
                } catch (ArithmeticException unused3) {
                    double d3 = jLongValue;
                    double dDoubleValue4 = other.doubleValue();
                    Double.isNaN(d3);
                    return Double.valueOf(d3 * dDoubleValue4);
                }
            }
            if (other instanceof Float) {
                numberValueOf = Float.valueOf(jLongValue * other.floatValue());
            } else {
                double d4 = jLongValue;
                double dDoubleValue5 = other.doubleValue();
                Double.isNaN(d4);
                numberValueOf = Double.valueOf(d4 * dDoubleValue5);
            }
        } else if (number instanceof Float) {
            float fFloatValue = number.floatValue();
            if (other instanceof Integer) {
                numberValueOf = Float.valueOf(fFloatValue * other.intValue());
            } else if (other instanceof Byte) {
                numberValueOf = Float.valueOf(fFloatValue * other.byteValue());
            } else if (other instanceof Short) {
                numberValueOf = Float.valueOf(fFloatValue * other.shortValue());
            } else if (other instanceof Long) {
                numberValueOf = Float.valueOf(fFloatValue * other.longValue());
            } else if (other instanceof Float) {
                numberValueOf = Float.valueOf(fFloatValue * other.floatValue());
            } else {
                double d5 = fFloatValue;
                double dDoubleValue6 = other.doubleValue();
                Double.isNaN(d5);
                numberValueOf = Double.valueOf(d5 * dDoubleValue6);
            }
        } else {
            double dDoubleValue7 = number.doubleValue();
            if (other instanceof Integer) {
                dDoubleValue = other.intValue();
                Double.isNaN(dDoubleValue);
            } else if (other instanceof Byte) {
                dDoubleValue = other.byteValue();
                Double.isNaN(dDoubleValue);
            } else if (other instanceof Short) {
                dDoubleValue = other.shortValue();
                Double.isNaN(dDoubleValue);
            } else if (other instanceof Long) {
                dDoubleValue = other.longValue();
                Double.isNaN(dDoubleValue);
            } else if (other instanceof Float) {
                dDoubleValue = other.floatValue();
                Double.isNaN(dDoubleValue);
            } else {
                dDoubleValue = other.doubleValue();
            }
            numberValueOf = Double.valueOf(dDoubleValue7 * dDoubleValue);
        }
        if ((other instanceof UTSNumber) || (number instanceof UTSNumber)) {
            return new UTSNumber(numberValueOf);
        }
        return numberValueOf;
    }

    public static final double div(double d, UTSNumber other) {
        Intrinsics.checkNotNullParameter(other, "other");
        return d / other.getValue();
    }

    public static final Number div(Number number, Number other) {
        Number numberValueOf;
        Intrinsics.checkNotNullParameter(number, "<this>");
        Intrinsics.checkNotNullParameter(other, "other");
        boolean z = true;
        boolean z2 = (other instanceof Byte) || (other instanceof Short) || (other instanceof Integer) || (other instanceof Long);
        if (!(number instanceof Byte) && !(number instanceof Short) && !(number instanceof Integer) && !(number instanceof Long)) {
            z = false;
        }
        if (z2) {
            if (other.longValue() == 0) {
                long jLongValue = number.longValue();
                if (jLongValue == 0) {
                    return Double.valueOf(Double.NaN);
                }
                if (jLongValue > 0) {
                    return Double.valueOf(Double.POSITIVE_INFINITY);
                }
                return Double.valueOf(Double.NEGATIVE_INFINITY);
            }
        } else if (other.doubleValue() == 0.0d) {
            double dDoubleValue = number.doubleValue();
            if (dDoubleValue == 0.0d) {
                return Double.valueOf(Double.NaN);
            }
            if (dDoubleValue > 0.0d) {
                return Double.valueOf(Double.POSITIVE_INFINITY);
            }
            return Double.valueOf(Double.NEGATIVE_INFINITY);
        }
        if (z2 && z && Intrinsics.areEqual((java.lang.Object) rem(number, other), (java.lang.Object) 0)) {
            numberValueOf = Long.valueOf(number.longValue() / other.longValue());
        } else {
            numberValueOf = Double.valueOf(number.doubleValue() / other.doubleValue());
        }
        if ((other instanceof UTSNumber) || (number instanceof UTSNumber)) {
            return new UTSNumber(numberValueOf);
        }
        return numberValueOf;
    }

    public static final Number rem(Number number, Number other) {
        double dDoubleValue;
        Number numberValueOf;
        Intrinsics.checkNotNullParameter(number, "<this>");
        Intrinsics.checkNotNullParameter(other, "other");
        if (number instanceof Byte) {
            byte bByteValue = number.byteValue();
            if (other instanceof Integer) {
                numberValueOf = Integer.valueOf(bByteValue % other.intValue());
            } else if (other instanceof Byte) {
                numberValueOf = Integer.valueOf(bByteValue % other.byteValue());
            } else if (other instanceof Short) {
                numberValueOf = Integer.valueOf(bByteValue % other.shortValue());
            } else if (other instanceof Long) {
                numberValueOf = Long.valueOf(((long) bByteValue) % other.longValue());
            } else if (other instanceof Float) {
                numberValueOf = Float.valueOf(bByteValue % other.floatValue());
            } else {
                double d = bByteValue;
                double dDoubleValue2 = other.doubleValue();
                Double.isNaN(d);
                numberValueOf = Double.valueOf(d % dDoubleValue2);
            }
        } else if (number instanceof Short) {
            short sShortValue = number.shortValue();
            if (other instanceof Integer) {
                numberValueOf = Integer.valueOf(sShortValue % other.intValue());
            } else if (other instanceof Byte) {
                numberValueOf = Integer.valueOf(sShortValue % other.byteValue());
            } else if (other instanceof Short) {
                numberValueOf = Integer.valueOf(sShortValue % other.shortValue());
            } else if (other instanceof Long) {
                numberValueOf = Long.valueOf(((long) sShortValue) % other.longValue());
            } else if (other instanceof Float) {
                numberValueOf = Float.valueOf(sShortValue % other.floatValue());
            } else {
                double d2 = sShortValue;
                double dDoubleValue3 = other.doubleValue();
                Double.isNaN(d2);
                numberValueOf = Double.valueOf(d2 % dDoubleValue3);
            }
        } else if (number instanceof Integer) {
            int iIntValue = number.intValue();
            if (other instanceof Integer) {
                numberValueOf = Integer.valueOf(iIntValue % other.intValue());
            } else if (other instanceof Byte) {
                numberValueOf = Integer.valueOf(iIntValue % other.byteValue());
            } else if (other instanceof Short) {
                numberValueOf = Integer.valueOf(iIntValue % other.shortValue());
            } else if (other instanceof Long) {
                numberValueOf = Long.valueOf(((long) iIntValue) % other.longValue());
            } else if (other instanceof Float) {
                numberValueOf = Float.valueOf(iIntValue % other.floatValue());
            } else {
                double d3 = iIntValue;
                double dDoubleValue4 = other.doubleValue();
                Double.isNaN(d3);
                numberValueOf = Double.valueOf(d3 % dDoubleValue4);
            }
        } else if (number instanceof Long) {
            long jLongValue = number.longValue();
            if (other instanceof Integer) {
                numberValueOf = Long.valueOf(jLongValue % ((long) other.intValue()));
            } else if (other instanceof Byte) {
                numberValueOf = Long.valueOf(jLongValue % ((long) other.byteValue()));
            } else if (other instanceof Short) {
                numberValueOf = Long.valueOf(jLongValue % ((long) other.shortValue()));
            } else if (other instanceof Long) {
                numberValueOf = Long.valueOf(jLongValue % other.longValue());
            } else if (other instanceof Float) {
                numberValueOf = Float.valueOf(jLongValue % other.floatValue());
            } else {
                double d4 = jLongValue;
                double dDoubleValue5 = other.doubleValue();
                Double.isNaN(d4);
                numberValueOf = Double.valueOf(d4 % dDoubleValue5);
            }
        } else if (number instanceof Float) {
            float fFloatValue = number.floatValue();
            if (other instanceof Integer) {
                numberValueOf = Float.valueOf(fFloatValue % other.intValue());
            } else if (other instanceof Byte) {
                numberValueOf = Float.valueOf(fFloatValue % other.byteValue());
            } else if (other instanceof Short) {
                numberValueOf = Float.valueOf(fFloatValue % other.shortValue());
            } else if (other instanceof Long) {
                numberValueOf = Float.valueOf(fFloatValue % other.longValue());
            } else if (other instanceof Float) {
                numberValueOf = Float.valueOf(fFloatValue % other.floatValue());
            } else {
                double d5 = fFloatValue;
                double dDoubleValue6 = other.doubleValue();
                Double.isNaN(d5);
                numberValueOf = Double.valueOf(d5 % dDoubleValue6);
            }
        } else {
            double dDoubleValue7 = number.doubleValue();
            if (other instanceof Integer) {
                dDoubleValue = other.intValue();
                Double.isNaN(dDoubleValue);
            } else if (other instanceof Byte) {
                dDoubleValue = other.byteValue();
                Double.isNaN(dDoubleValue);
            } else if (other instanceof Short) {
                dDoubleValue = other.shortValue();
                Double.isNaN(dDoubleValue);
            } else if (other instanceof Long) {
                dDoubleValue = other.longValue();
                Double.isNaN(dDoubleValue);
            } else if (other instanceof Float) {
                dDoubleValue = other.floatValue();
                Double.isNaN(dDoubleValue);
            } else {
                dDoubleValue = other.doubleValue();
            }
            numberValueOf = Double.valueOf(dDoubleValue7 % dDoubleValue);
        }
        if ((other instanceof UTSNumber) || (number instanceof UTSNumber)) {
            return new UTSNumber(numberValueOf);
        }
        return numberValueOf;
    }

    public static final Number inc(Number number) {
        Intrinsics.checkNotNullParameter(number, "<this>");
        return number instanceof UTSNumber ? new UTSNumber(Double.valueOf(((UTSNumber) number).getValue() + 1.0d)) : number instanceof Integer ? Integer.valueOf(number.intValue() + 1) : number instanceof Byte ? Byte.valueOf((byte) (number.byteValue() + 1)) : number instanceof Short ? Short.valueOf((short) (number.shortValue() + 1)) : number instanceof Long ? Long.valueOf(number.longValue() + 1) : number instanceof Float ? Float.valueOf(number.floatValue() + 1.0f) : Double.valueOf(number.doubleValue() + 1.0d);
    }

    public static final Number dec(Number number) {
        Intrinsics.checkNotNullParameter(number, "<this>");
        return number instanceof UTSNumber ? new UTSNumber(Double.valueOf(((UTSNumber) number).getValue() - 1.0d)) : number instanceof Integer ? Integer.valueOf(number.intValue() - 1) : number instanceof Byte ? Byte.valueOf((byte) (number.byteValue() - 1)) : number instanceof Short ? Short.valueOf((short) (number.shortValue() - 1)) : number instanceof Long ? Long.valueOf(number.longValue() - 1) : number instanceof Float ? Float.valueOf(number.floatValue() - 1.0f) : Double.valueOf(number.doubleValue() - 1.0d);
    }

    public static final Number unaryPlus(Number number) {
        Intrinsics.checkNotNullParameter(number, "<this>");
        return number instanceof UTSNumber ? new UTSNumber(Double.valueOf(((UTSNumber) number).getValue())) : number instanceof Integer ? Integer.valueOf(number.intValue()) : number instanceof Byte ? Integer.valueOf(number.byteValue()) : number instanceof Short ? Integer.valueOf(number.shortValue()) : number instanceof Long ? Long.valueOf(number.longValue()) : number instanceof Float ? Float.valueOf(number.floatValue()) : Double.valueOf(number.doubleValue());
    }

    public static final Number unaryMinus(Number number) {
        Intrinsics.checkNotNullParameter(number, "<this>");
        return number instanceof UTSNumber ? new UTSNumber(Double.valueOf(-((UTSNumber) number).getValue())) : number instanceof Integer ? Integer.valueOf(-number.intValue()) : number instanceof Byte ? Integer.valueOf(-number.byteValue()) : number instanceof Short ? Integer.valueOf(-number.shortValue()) : number instanceof Long ? Long.valueOf(-number.longValue()) : number instanceof Float ? Float.valueOf(-number.floatValue()) : Double.valueOf(-number.doubleValue());
    }

    public static final Number and(Number number, Number next) {
        Intrinsics.checkNotNullParameter(number, "<this>");
        Intrinsics.checkNotNullParameter(next, "next");
        return new UTSNumber(Integer.valueOf(number.intValue() & next.intValue()));
    }

    /* JADX INFO: renamed from: or */
    public static final Number m7512or(Number number, Number next) {
        Intrinsics.checkNotNullParameter(number, "<this>");
        Intrinsics.checkNotNullParameter(next, "next");
        return new UTSNumber(Integer.valueOf(number.intValue() | next.intValue()));
    }

    public static final Number xor(Number number, Number next) {
        Intrinsics.checkNotNullParameter(number, "<this>");
        Intrinsics.checkNotNullParameter(next, "next");
        return new UTSNumber(Integer.valueOf(number.intValue() ^ next.intValue()));
    }

    public static final Number inv(Number number) {
        Intrinsics.checkNotNullParameter(number, "<this>");
        return new UTSNumber(Integer.valueOf(number.intValue() ^ (-1)));
    }

    public static final Number shl(Number number, Number next) {
        Intrinsics.checkNotNullParameter(number, "<this>");
        Intrinsics.checkNotNullParameter(next, "next");
        return new UTSNumber(Integer.valueOf(number.intValue() << next.intValue()));
    }

    public static final Number shr(Number number, Number next) {
        Intrinsics.checkNotNullParameter(number, "<this>");
        Intrinsics.checkNotNullParameter(next, "next");
        return new UTSNumber(Integer.valueOf(number.intValue() >> next.intValue()));
    }

    public static final Number ushr(Number number, Number next) {
        Intrinsics.checkNotNullParameter(number, "<this>");
        Intrinsics.checkNotNullParameter(next, "next");
        return new UTSNumber(Integer.valueOf(number.intValue() >>> next.intValue()));
    }

    public static final IntRange rangeTo(Number number, Number other) {
        Intrinsics.checkNotNullParameter(number, "<this>");
        Intrinsics.checkNotNullParameter(other, "other");
        return rangeTo(number.intValue(), other);
    }

    public static final IntRange rangeTo(Number number, int i) {
        Intrinsics.checkNotNullParameter(number, "<this>");
        return new IntRange(number.intValue(), i);
    }

    public static final LongRange rangeTo(Number number, long j) {
        Intrinsics.checkNotNullParameter(number, "<this>");
        return new LongRange(number.longValue(), j);
    }

    public static final IntRange rangeTo(int i, Number other) {
        Intrinsics.checkNotNullParameter(other, "other");
        return new IntRange(i, other.intValue());
    }

    public static final LongRange rangeTo(long j, Number other) {
        Intrinsics.checkNotNullParameter(other, "other");
        return new LongRange(j, other.longValue());
    }
}
