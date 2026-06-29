package io.dcloud.uts.gson.internal.bind.util;

import com.taobao.weex.common.WXRequest;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.util.JSUtil;
import java.text.ParseException;
import java.text.ParsePosition;
import java.util.Date;
import java.util.GregorianCalendar;
import java.util.Locale;
import java.util.TimeZone;

/* JADX INFO: loaded from: classes2.dex */
public class ISO8601Utils {
    private static final String UTC_ID = "UTC";
    private static final TimeZone TIMEZONE_UTC = TimeZone.getTimeZone(UTC_ID);

    public static String format(Date date) {
        return format(date, false, TIMEZONE_UTC);
    }

    public static String format(Date date, boolean millis) {
        return format(date, millis, TIMEZONE_UTC);
    }

    public static String format(Date date, boolean millis, TimeZone tz) {
        GregorianCalendar gregorianCalendar = new GregorianCalendar(tz, Locale.US);
        gregorianCalendar.setTime(date);
        StringBuilder sb = new StringBuilder(19 + (millis ? 4 : 0) + (tz.getRawOffset() == 0 ? 1 : 6));
        padInt(sb, gregorianCalendar.get(1), 4);
        sb.append('-');
        padInt(sb, gregorianCalendar.get(2) + 1, 2);
        sb.append('-');
        padInt(sb, gregorianCalendar.get(5), 2);
        sb.append('T');
        padInt(sb, gregorianCalendar.get(11), 2);
        sb.append(Operators.CONDITION_IF_MIDDLE);
        padInt(sb, gregorianCalendar.get(12), 2);
        sb.append(Operators.CONDITION_IF_MIDDLE);
        padInt(sb, gregorianCalendar.get(13), 2);
        if (millis) {
            sb.append(Operators.DOT);
            padInt(sb, gregorianCalendar.get(14), 3);
        }
        int offset = tz.getOffset(gregorianCalendar.getTimeInMillis());
        if (offset != 0) {
            int i = offset / WXRequest.DEFAULT_TIMEOUT_MS;
            int iAbs = Math.abs(i / 60);
            int iAbs2 = Math.abs(i % 60);
            sb.append(offset >= 0 ? '+' : '-');
            padInt(sb, iAbs, 2);
            sb.append(Operators.CONDITION_IF_MIDDLE);
            padInt(sb, iAbs2, 2);
        } else {
            sb.append('Z');
        }
        return sb.toString();
    }

    public static Date parse(String date, ParsePosition pos) throws ParseException {
        String str;
        int i;
        int i2;
        int i3;
        int i4;
        int length;
        TimeZone timeZone;
        char cCharAt;
        try {
            int index = pos.getIndex();
            int i5 = index + 4;
            int i6 = parseInt(date, index, i5);
            if (checkOffset(date, i5, '-')) {
                i5 = index + 5;
            }
            int i7 = i5 + 2;
            int i8 = parseInt(date, i5, i7);
            if (checkOffset(date, i7, '-')) {
                i7 = i5 + 3;
            }
            int i9 = i7 + 2;
            int i10 = parseInt(date, i7, i9);
            boolean zCheckOffset = checkOffset(date, i9, 'T');
            if (!zCheckOffset && date.length() <= i9) {
                GregorianCalendar gregorianCalendar = new GregorianCalendar(i6, i8 - 1, i10);
                pos.setIndex(i9);
                return gregorianCalendar.getTime();
            }
            if (zCheckOffset) {
                int i11 = i7 + 5;
                int i12 = parseInt(date, i7 + 3, i11);
                if (checkOffset(date, i11, Operators.CONDITION_IF_MIDDLE)) {
                    i11 = i7 + 6;
                }
                int i13 = i11 + 2;
                int i14 = parseInt(date, i11, i13);
                if (checkOffset(date, i13, Operators.CONDITION_IF_MIDDLE)) {
                    i13 = i11 + 3;
                }
                if (date.length() <= i13 || (cCharAt = date.charAt(i13)) == 'Z' || cCharAt == '+' || cCharAt == '-') {
                    i2 = i14;
                    i3 = 0;
                    i4 = 0;
                    i9 = i13;
                    i = i12;
                } else {
                    int i15 = i13 + 2;
                    i4 = parseInt(date, i13, i15);
                    if (i4 > 59 && i4 < 63) {
                        i4 = 59;
                    }
                    if (checkOffset(date, i15, Operators.DOT)) {
                        int i16 = i13 + 3;
                        int iIndexOfNonDigit = indexOfNonDigit(date, i13 + 4);
                        int iMin = Math.min(iIndexOfNonDigit, i13 + 6);
                        int i17 = parseInt(date, i16, iMin);
                        int i18 = iMin - i16;
                        if (i18 == 1) {
                            i17 *= 100;
                        } else if (i18 == 2) {
                            i17 *= 10;
                        }
                        i = i12;
                        i9 = iIndexOfNonDigit;
                        i2 = i14;
                        i3 = i17;
                    } else {
                        i = i12;
                        i9 = i15;
                        i2 = i14;
                        i3 = 0;
                    }
                }
            } else {
                i = 0;
                i2 = 0;
                i3 = 0;
                i4 = 0;
            }
            if (date.length() <= i9) {
                throw new IllegalArgumentException("No time zone indicator");
            }
            char cCharAt2 = date.charAt(i9);
            if (cCharAt2 == 'Z') {
                timeZone = TIMEZONE_UTC;
                length = i9 + 1;
            } else {
                if (cCharAt2 != '+' && cCharAt2 != '-') {
                    throw new IndexOutOfBoundsException("Invalid time zone indicator '" + cCharAt2 + "'");
                }
                String strSubstring = date.substring(i9);
                if (strSubstring.length() < 5) {
                    strSubstring = strSubstring + "00";
                }
                length = i9 + strSubstring.length();
                if ("+0000".equals(strSubstring) || "+00:00".equals(strSubstring)) {
                    timeZone = TIMEZONE_UTC;
                } else {
                    String str2 = "GMT" + strSubstring;
                    TimeZone timeZone2 = TimeZone.getTimeZone(str2);
                    String id = timeZone2.getID();
                    if (!id.equals(str2) && !id.replace(":", "").equals(str2)) {
                        throw new IndexOutOfBoundsException("Mismatching time zone indicator: " + str2 + " given, resolves to " + timeZone2.getID());
                    }
                    timeZone = timeZone2;
                }
            }
            GregorianCalendar gregorianCalendar2 = new GregorianCalendar(timeZone);
            gregorianCalendar2.setLenient(false);
            gregorianCalendar2.set(1, i6);
            gregorianCalendar2.set(2, i8 - 1);
            gregorianCalendar2.set(5, i10);
            gregorianCalendar2.set(11, i);
            gregorianCalendar2.set(12, i2);
            gregorianCalendar2.set(13, i4);
            gregorianCalendar2.set(14, i3);
            pos.setIndex(length);
            return gregorianCalendar2.getTime();
        } catch (IndexOutOfBoundsException | NumberFormatException | IllegalArgumentException e) {
            if (date == null) {
                str = null;
            } else {
                str = JSUtil.QUOTE + date + '\"';
            }
            String message = e.getMessage();
            if (message == null || message.isEmpty()) {
                message = Operators.BRACKET_START_STR + e.getClass().getName() + Operators.BRACKET_END_STR;
            }
            ParseException parseException = new ParseException("Failed to parse date [" + str + "]: " + message, pos.getIndex());
            parseException.initCause(e);
            throw parseException;
        }
    }

    private static boolean checkOffset(String value, int offset, char expected) {
        return offset < value.length() && value.charAt(offset) == expected;
    }

    private static int parseInt(String value, int beginIndex, int endIndex) throws NumberFormatException {
        int i;
        int i2;
        if (beginIndex < 0 || endIndex > value.length() || beginIndex > endIndex) {
            throw new NumberFormatException(value);
        }
        if (beginIndex < endIndex) {
            i2 = beginIndex + 1;
            int iDigit = Character.digit(value.charAt(beginIndex), 10);
            if (iDigit < 0) {
                throw new NumberFormatException("Invalid number: " + value.substring(beginIndex, endIndex));
            }
            i = -iDigit;
        } else {
            i = 0;
            i2 = beginIndex;
        }
        while (i2 < endIndex) {
            int i3 = i2 + 1;
            int iDigit2 = Character.digit(value.charAt(i2), 10);
            if (iDigit2 < 0) {
                throw new NumberFormatException("Invalid number: " + value.substring(beginIndex, endIndex));
            }
            i = (i * 10) - iDigit2;
            i2 = i3;
        }
        return -i;
    }

    private static void padInt(StringBuilder buffer, int value, int length) {
        String string = Integer.toString(value);
        for (int length2 = length - string.length(); length2 > 0; length2--) {
            buffer.append('0');
        }
        buffer.append(string);
    }

    private static int indexOfNonDigit(String string, int offset) {
        while (offset < string.length()) {
            char cCharAt = string.charAt(offset);
            if (cCharAt < '0' || cCharAt > '9') {
                return offset;
            }
            offset++;
        }
        return string.length();
    }
}
