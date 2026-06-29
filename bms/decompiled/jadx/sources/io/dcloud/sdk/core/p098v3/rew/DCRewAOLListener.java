package io.dcloud.sdk.core.p098v3.rew;

import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public interface DCRewAOLListener {
    void onClick();

    void onClose();

    void onReward(JSONObject jSONObject);

    void onShow();

    void onShowError(int i, String str);

    void onSkip();

    void onVideoPlayEnd();
}
