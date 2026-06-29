package com.ali.ha.datahub;

import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public interface BizSubscriber {
    void onBizDataReadyStage();

    void onStage(String str, String str2, long j);

    void pub(String str, HashMap<String, String> map);

    void pubAB(String str, HashMap<String, String> map);

    void setMainBiz(String str, String str2);
}
