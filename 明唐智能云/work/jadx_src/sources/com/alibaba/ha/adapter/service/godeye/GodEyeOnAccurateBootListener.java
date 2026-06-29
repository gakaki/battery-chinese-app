package com.alibaba.ha.adapter.service.godeye;

import com.ali.telescope.interfaces.OnAccurateBootListener;
import com.taobao.tao.log.godeye.GodeyeInitializer;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public class GodEyeOnAccurateBootListener implements OnAccurateBootListener {
    @Override // com.ali.telescope.interfaces.OnAccurateBootListener
    public void OnAccurateBootFinished(HashMap<String, String> map) {
        GodeyeInitializer.getInstance().onAccurateBootFinished(map);
    }
}
