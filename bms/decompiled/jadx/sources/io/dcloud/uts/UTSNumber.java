package io.dcloud.uts;

import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.util.ExifInterface;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: Number.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(m7525d1 = {"\u0000P\n\u0002\u0018\u0002\n\u0002\u0010\u0004\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\u0006\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0005\n\u0000\n\u0002\u0010\f\n\u0002\b\u0002\n\u0002\u0010\u0007\n\u0002\b\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0010\n\n\u0002\b\u0003\u0018\u0000 \u001e2\u00020\u0001:\u0001\u001eB\u000f\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004B\r\u0012\u0006\u0010\u0005\u001a\u00020\u0001¢\u0006\u0002\u0010\u0006J\u0013\u0010\u000b\u001a\u00020\f2\b\u0010\r\u001a\u0004\u0018\u00010\u000eH\u0096\u0002J\b\u0010\u000f\u001a\u00020\u0010H\u0016J\b\u0010\u0011\u001a\u00020\u0012H\u0016J\b\u0010\u0013\u001a\u00020\u0014H\u0016J\b\u0010\u0015\u001a\u00020\bH\u0016J\b\u0010\u0016\u001a\u00020\u0017H\u0016J\b\u0010\u0018\u001a\u00020\u0010H\u0016J\b\u0010\u0019\u001a\u00020\u001aH\u0016J\b\u0010\u001b\u001a\u00020\u001cH\u0016J\b\u0010\u001d\u001a\u00020\u0003H\u0016R\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\n¨\u0006\u001f"}, m7526d2 = {"Lio/dcloud/uts/UTSNumber;", "", "str", "", "(Ljava/lang/String;)V", "input", "(Ljava/lang/Number;)V", "value", "", "getValue", "()D", "equals", "", "other", "", "hashCode", "", "toByte", "", "toChar", "", "toDouble", "toFloat", "", "toInt", "toLong", "", "toShort", "", "toString", "Companion", "utsplugin_release"}, m7527k = 1, m7528mv = {1, 8, 0}, m7530xi = 48)
public final class UTSNumber extends Number {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final double EPSILON = 2.220446049250313E-16d;
    public static final long MAX_SAFE_INTEGER = 9007199254740991L;
    public static final double MAX_VALUE = Double.MAX_VALUE;
    public static final long MIN_SAFE_INTEGER = -9007199254740991L;
    public static final double MIN_VALUE = Double.MIN_VALUE;
    public static final double NEGATIVE_INFINITY = Double.NEGATIVE_INFINITY;
    public static final double NaN = Double.NaN;
    public static final double POSITIVE_INFINITY = Double.POSITIVE_INFINITY;
    private final double value;

    public final double getValue() {
        return this.value;
    }

    public byte toByte() {
        return (byte) this.value;
    }

    public char toChar() {
        return (char) this.value;
    }

    public double toDouble() {
        return this.value;
    }

    public float toFloat() {
        return (float) this.value;
    }

    public int toInt() {
        return (int) this.value;
    }

    public long toLong() {
        return (long) this.value;
    }

    public short toShort() {
        return (short) this.value;
    }

    public UTSNumber(Number input) {
        Intrinsics.checkNotNullParameter(input, "input");
        this.value = input.doubleValue();
    }

    @Override // java.lang.Number
    public final /* bridge */ byte byteValue() {
        return toByte();
    }

    @Override // java.lang.Number
    public final /* bridge */ double doubleValue() {
        return toDouble();
    }

    @Override // java.lang.Number
    public final /* bridge */ float floatValue() {
        return toFloat();
    }

    @Override // java.lang.Number
    public final /* bridge */ int intValue() {
        return toInt();
    }

    @Override // java.lang.Number
    public final /* bridge */ long longValue() {
        return toLong();
    }

    @Override // java.lang.Number
    public final /* bridge */ short shortValue() {
        return toShort();
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public UTSNumber(String str) {
        this(INSTANCE.from(str));
        Intrinsics.checkNotNullParameter(str, "str");
    }

    /* JADX INFO: compiled from: Number.kt */
    @Metadata(m7525d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010\t\n\u0002\b\u0007\n\u0002\u0010\u0004\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\t\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u000eJ\u0010\u0010\r\u001a\u00020\u000e2\u0006\u0010\u0010\u001a\u00020\u0011H\u0002J\u0010\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001J\u000e\u0010\u0015\u001a\u00020\u00132\u0006\u0010\u000f\u001a\u00020\u0001J\u0010\u0010\u0016\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001J\u0010\u0010\u0017\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001J\u001a\u0010\u0018\u001a\u00020\u000e2\u0006\u0010\u0019\u001a\u00020\u00112\n\b\u0002\u0010\u001a\u001a\u0004\u0018\u00010\u000eJ\u001a\u0010\u001b\u001a\u00020\u000e2\u0006\u0010\u0019\u001a\u00020\u00112\n\b\u0002\u0010\u001a\u001a\u0004\u0018\u00010\u000eR\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0006X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000¨\u0006\u001c"}, m7526d2 = {"Lio/dcloud/uts/UTSNumber$Companion;", "", "()V", "EPSILON", "", "MAX_SAFE_INTEGER", "", "MAX_VALUE", "MIN_SAFE_INTEGER", "MIN_VALUE", "NEGATIVE_INFINITY", "NaN", "POSITIVE_INFINITY", "from", "", "inputNum", "str", "", "isFinite", "", "number", "isInteger", "isNaN", "isSafeInteger", "parseFloat", "string", "radix", "parseInt", "utsplugin_release"}, m7527k = 1, m7528mv = {1, 8, 0}, m7530xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        public final Number from(Number inputNum) {
            Intrinsics.checkNotNullParameter(inputNum, "inputNum");
            return inputNum;
        }

        private Companion() {
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final Number from(String str) {
            if (StringKt.includes$default(str, Operators.DOT_STR, null, 2, null) || StringKt.includes$default(str, "e", null, 2, null) || StringKt.includes$default(str, ExifInterface.LONGITUDE_EAST, null, 2, null)) {
                return Double.valueOf(Double.parseDouble(str));
            }
            try {
                try {
                    try {
                        return Integer.valueOf(Integer.parseInt(str));
                    } catch (NumberFormatException unused) {
                        return Double.valueOf(Double.parseDouble(str));
                    }
                } catch (Exception unused2) {
                    return Long.valueOf(Long.parseLong(str));
                }
            } catch (Exception unused3) {
                return Double.valueOf(Double.NaN);
            }
        }

        public final boolean isNaN(java.lang.Object number) {
            if (!(number instanceof Number)) {
                return false;
            }
            if (number instanceof UTSNumber) {
                return UTSNumber.INSTANCE.isNaN(Double.valueOf(((UTSNumber) number).getValue()));
            }
            Number number2 = (Number) number;
            if (number2 instanceof Double) {
                return Double.isNaN(number2.doubleValue());
            }
            if (number2 instanceof Float) {
                return Float.isNaN(number2.floatValue());
            }
            return false;
        }

        public final boolean isFinite(java.lang.Object number) {
            if (!(number instanceof Number)) {
                return false;
            }
            if (number instanceof UTSNumber) {
                return isFinite(Double.valueOf(((UTSNumber) number).getValue()));
            }
            Number number2 = (Number) number;
            if (number2 instanceof Double) {
                double dDoubleValue = number2.doubleValue();
                if (Double.isInfinite(dDoubleValue) || Double.isNaN(dDoubleValue)) {
                    return false;
                }
            } else if (number2 instanceof Float) {
                float fFloatValue = number2.floatValue();
                if (Float.isInfinite(fFloatValue) || Float.isNaN(fFloatValue)) {
                    return false;
                }
            }
            return true;
        }

        public final boolean isInteger(java.lang.Object inputNum) {
            Intrinsics.checkNotNullParameter(inputNum, "inputNum");
            if (!(inputNum instanceof Number) || !isFinite(inputNum)) {
                return false;
            }
            if ((inputNum instanceof Integer) || (inputNum instanceof Long) || (inputNum instanceof Short) || (inputNum instanceof Byte)) {
                return true;
            }
            return Intrinsics.areEqual(NumberKt.times(Math.INSTANCE.floor((Number) inputNum), Double.valueOf(1.0d)), inputNum);
        }

        public final boolean isSafeInteger(java.lang.Object number) {
            if (!(number instanceof Number)) {
                return false;
            }
            if (number instanceof UTSNumber) {
                return isSafeInteger(Double.valueOf(((UTSNumber) number).getValue()));
            }
            Number number2 = (Number) number;
            return NumberKt.compareTo(number2, Long.valueOf(UTSNumber.MAX_SAFE_INTEGER)) <= 0 && NumberKt.compareTo(number2, Long.valueOf(UTSNumber.MIN_SAFE_INTEGER)) >= 0;
        }

        public static /* synthetic */ Number parseInt$default(Companion companion, String str, Number number, int i, java.lang.Object obj) {
            if ((i & 2) != 0) {
                number = (Number) 0;
            }
            return companion.parseInt(str, number);
        }

        public final Number parseInt(String string, Number radix) {
            Intrinsics.checkNotNullParameter(string, "string");
            return NumberKt.parseInt(string, radix);
        }

        public static /* synthetic */ Number parseFloat$default(Companion companion, String str, Number number, int i, java.lang.Object obj) {
            if ((i & 2) != 0) {
                number = (Number) 0;
            }
            return companion.parseFloat(str, number);
        }

        public final Number parseFloat(String string, Number radix) {
            Intrinsics.checkNotNullParameter(string, "string");
            return NumberKt.parseFloat(string);
        }
    }

    public boolean equals(java.lang.Object other) {
        if (!(other instanceof Number)) {
            return false;
        }
        if (other instanceof UTSNumber) {
            return NumberKt.numberEquals(Double.valueOf(this.value), Double.valueOf(((UTSNumber) other).value));
        }
        return NumberKt.numberEquals(Double.valueOf(this.value), (Number) other);
    }

    public int hashCode() {
        return UTSNumber$$ExternalSyntheticBackport0.m7519m(this.value);
    }

    public String toString() {
        return NumberKt.toString(Double.valueOf(this.value), (Number) 10);
    }
}
