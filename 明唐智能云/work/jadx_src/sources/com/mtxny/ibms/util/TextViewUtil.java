package com.mtxny.ibms.util;

import android.graphics.Typeface;
import android.text.Editable;
import android.text.SpannableString;
import android.text.SpannedString;
import android.text.TextWatcher;
import android.text.style.AbsoluteSizeSpan;
import android.widget.EditText;
import android.widget.TextView;

/* JADX INFO: loaded from: classes2.dex */
public class TextViewUtil {
    public static void setEditTextHint(String str, int i, EditText editText) {
        SpannableString spannableString = new SpannableString(str);
        spannableString.setSpan(new AbsoluteSizeSpan(i, true), 0, spannableString.length(), 33);
        editText.setHint(new SpannedString(spannableString));
    }

    public static void setTypeface(Object obj, String str, int i) {
        Typeface typefaceCreate = Typeface.create(str, i);
        if (obj instanceof EditText) {
            ((EditText) obj).setTypeface(typefaceCreate);
        } else if (obj instanceof TextView) {
            ((TextView) obj).setTypeface(typefaceCreate);
        }
    }

    public static void setTypefaceAndSize(Object obj, String str, int i, int i2) {
        Typeface typefaceCreate = Typeface.create(str, i);
        if (obj instanceof EditText) {
            EditText editText = (EditText) obj;
            editText.setTypeface(typefaceCreate);
            editText.setTextSize(i2);
        } else if (obj instanceof TextView) {
            TextView textView = (TextView) obj;
            textView.setTypeface(typefaceCreate);
            textView.setTextSize(i2);
        }
    }

    public static void setLimitTwoDecimalPlaces(EditText editText) {
        editText.addTextChangedListener(new TextWatcher() { // from class: com.mtxny.ibms.util.TextViewUtil.1
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                int iIndexOf = editable.toString().indexOf(".");
                if (iIndexOf > 0 && (r0.length() - iIndexOf) - 1 > 2) {
                    editable.delete(iIndexOf + 3, iIndexOf + 4);
                }
            }
        });
    }
}
