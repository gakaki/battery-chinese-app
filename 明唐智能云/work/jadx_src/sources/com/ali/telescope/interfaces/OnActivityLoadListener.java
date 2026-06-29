package com.ali.telescope.interfaces;

import android.app.Activity;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public interface OnActivityLoadListener {
    void onActivityLoadFinish(Activity activity, HashMap<String, String> map);

    void onActivityLoadStart(Activity activity, HashMap<String, String> map);
}
