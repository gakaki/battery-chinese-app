package com.github.mikephil.charting.formatter;

import com.amap.api.col.s.dd;
import com.github.mikephil.charting.components.YAxis;
import com.github.mikephil.charting.data.Entry;
import com.github.mikephil.charting.utils.ViewPortHandler;
import java.text.DecimalFormat;

/* JADX INFO: loaded from: classes.dex */
public class LargeValueFormatter implements ValueFormatter, YAxisValueFormatter {
    private static final int MAX_LENGTH = 4;
    private static String[] SUFFIX = {"", dd.k, "m", "b", "t"};
    private DecimalFormat mFormat;
    private String mText;

    public LargeValueFormatter() {
        this.mText = "";
        this.mFormat = new DecimalFormat("###E0");
    }

    public LargeValueFormatter(String str) {
        this();
        this.mText = str;
    }

    @Override // com.github.mikephil.charting.formatter.ValueFormatter
    public String getFormattedValue(float f, Entry entry, int i, ViewPortHandler viewPortHandler) {
        return String.valueOf(makePretty(f)) + this.mText;
    }

    @Override // com.github.mikephil.charting.formatter.YAxisValueFormatter
    public String getFormattedValue(float f, YAxis yAxis) {
        return String.valueOf(makePretty(f)) + this.mText;
    }

    public void setAppendix(String str) {
        this.mText = str;
    }

    public void setSuffix(String[] strArr) {
        if (strArr.length == 5) {
            SUFFIX = strArr;
        }
    }

    private String makePretty(double d) {
        String str = this.mFormat.format(d);
        String strReplaceAll = str.replaceAll("E[0-9]", SUFFIX[Character.getNumericValue(str.charAt(str.length() - 1)) / 3]);
        while (true) {
            if (strReplaceAll.length() <= 4 && !strReplaceAll.matches("[0-9]+\\.[a-z]")) {
                return strReplaceAll;
            }
            strReplaceAll = String.valueOf(strReplaceAll.substring(0, strReplaceAll.length() - 2)) + strReplaceAll.substring(strReplaceAll.length() - 1);
        }
    }
}
