package com.alibaba.ha.adapter.service.activity;

import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class ActivityNameManager {
    public int activityListMaxLength;
    public List<String> activityNameList;

    public ActivityNameManager() {
        this.activityNameList = new ArrayList();
        this.activityListMaxLength = 20;
    }

    public static class InstanceCreater {
        public static ActivityNameManager instance = new ActivityNameManager();
    }

    public static synchronized ActivityNameManager getInstance() {
        return InstanceCreater.instance;
    }

    public void addActivityName(String str) {
        if (str != null) {
            try {
                if (this.activityNameList.size() < this.activityListMaxLength) {
                    this.activityNameList.add(str);
                } else {
                    this.activityNameList.remove(0);
                    if (this.activityNameList.size() < this.activityListMaxLength) {
                        this.activityNameList.add(str);
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    public String getActivityList() {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < this.activityNameList.size(); i++) {
            try {
                sb.append(this.activityNameList.get(i));
                if (i < this.activityNameList.size() - 1) {
                    sb.append("+");
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return sb.toString();
    }

    public String getLastActivity() {
        try {
            int size = this.activityNameList.size() - 1;
            if (size >= 0) {
                return this.activityNameList.get(size);
            }
            return null;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
