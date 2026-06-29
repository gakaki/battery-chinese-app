package com.taobao.monitor.d;

import com.taobao.monitor.procedure.Header;
import com.taobao.monitor.procedure.ProcedureImpl;
import com.taobao.monitor.procedure.Value;
import com.taobao.monitor.procedure.model.Biz;
import com.taobao.monitor.procedure.model.Event;
import com.taobao.monitor.procedure.model.Stage;
import com.umeng.analytics.pro.d;
import com.umeng.umcrash.UMCrash;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: ProcedureLifecycleImpl.java */
/* JADX INFO: loaded from: classes2.dex */
public class c implements ProcedureImpl.IProcedureLifeCycle {
    @Override // com.taobao.monitor.procedure.ProcedureImpl.IProcedureLifeCycle
    public void begin(Value value) {
    }

    @Override // com.taobao.monitor.procedure.ProcedureImpl.IProcedureLifeCycle
    public void event(Value value, Event event) {
    }

    @Override // com.taobao.monitor.procedure.ProcedureImpl.IProcedureLifeCycle
    public void stage(Value value, Stage stage) {
    }

    @Override // com.taobao.monitor.procedure.ProcedureImpl.IProcedureLifeCycle
    public void end(final Value value) {
        com.taobao.monitor.a.a.start(new Runnable() { // from class: com.taobao.monitor.d.c.1
            @Override // java.lang.Runnable
            public void run() {
                c.this.m217a(value);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m217a(Value value) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("version", Header.apmVersion);
            jSONObject.put("topic", value.topic());
            JSONObject jSONObject2 = new JSONObject();
            jSONObject2.put("X-timestamp", value.timestamp()).put("X-appId", Header.appId).put("X-appKey", Header.appKey).put("X-appBuild", Header.appBuild).put("X-appPatch", Header.appPatch).put("X-channel", Header.channel).put("X-utdid", Header.utdid).put("X-brand", Header.brand).put("X-deviceModel", Header.deviceModel).put("X-os", Header.os).put("X-osVersion", Header.osVersion).put("X-userId", Header.userId).put("X-userNick", Header.userNick).put("X-session", Header.session).put("X-processName", Header.processName).put("X-appVersion", Header.appVersion).put("X-launcherMode", Header.launcherMode);
            jSONObject.put("headers", jSONObject2);
            jSONObject.put("value", a(value));
        } catch (Exception e) {
            e.printStackTrace();
        }
        String string = jSONObject.toString();
        com.taobao.monitor.c.a.i("NetworkDataUpdate", string);
        b.a().b(value.topic(), string);
    }

    private JSONObject a(Value value) throws Exception {
        boolean z;
        JSONObject jSONObject = new JSONObject();
        JSONObject jSONObject2 = new JSONObject();
        Map<String, Object> mapProperties = value.properties();
        boolean z2 = true;
        if (mapProperties == null || mapProperties.size() == 0) {
            z = false;
        } else {
            for (Map.Entry<String, Object> entry : mapProperties.entrySet()) {
                a(jSONObject2, entry.getKey(), entry.getValue());
            }
            z = true;
        }
        List<Biz> listBizs = value.bizs();
        if (listBizs == null || listBizs.size() == 0) {
            z2 = z;
        } else {
            JSONObject jSONObject3 = new JSONObject();
            for (Biz biz : listBizs) {
                Map<String, ?> mapProperties2 = biz.properties();
                JSONObject jSONObject4 = new JSONObject();
                if (mapProperties2 != null && mapProperties2.size() != 0) {
                    a(jSONObject4, mapProperties2);
                }
                Map<String, ?> mapAbTest = biz.abTest();
                if (mapAbTest != null && mapAbTest.size() != 0) {
                    JSONObject jSONObject5 = new JSONObject();
                    a(jSONObject5, mapAbTest);
                    jSONObject4.put("abtest", jSONObject5);
                }
                Map<String, ?> mapStages = biz.stages();
                if (mapStages != null && mapStages.size() != 0) {
                    JSONObject jSONObject6 = new JSONObject();
                    a(jSONObject6, mapStages);
                    jSONObject4.put("stages", jSONObject6);
                }
                jSONObject3.put(biz.bizID(), jSONObject4);
            }
            jSONObject2.put("bizTags", jSONObject3);
        }
        if (z2) {
            jSONObject.put("properties", jSONObject2);
        }
        Map<String, ?> mapStatistics = value.statistics();
        JSONObject jSONObject7 = new JSONObject();
        if (mapStatistics != null && mapStatistics.size() != 0) {
            a(jSONObject7, mapStatistics);
        }
        Map<String, ?> mapCounters = value.counters();
        if (mapCounters != null && mapCounters.size() != 0) {
            a(jSONObject7, mapCounters);
        }
        if (mapCounters.size() != 0 || mapStatistics.size() != 0) {
            jSONObject.put("stats", jSONObject7);
        }
        List<Event> listEvents = value.events();
        if (listEvents != null && listEvents.size() != 0) {
            JSONArray jSONArray = new JSONArray();
            for (Event event : listEvents) {
                JSONObject jSONObject8 = new JSONObject();
                jSONObject8.put(UMCrash.SP_KEY_TIMESTAMP, event.timestamp());
                jSONObject8.put("name", event.name());
                a(jSONObject8, event.properties());
                jSONArray.put(jSONObject8);
            }
            jSONObject.put(d.ar, jSONArray);
        }
        List<Stage> listStages = value.stages();
        if (listStages != null && listStages.size() != 0) {
            JSONObject jSONObject9 = new JSONObject();
            for (Stage stage : listStages) {
                jSONObject9.put(stage.name(), stage.timestamp());
            }
            jSONObject.put("stages", jSONObject9);
        }
        List<Value> listSubValues = value.subValues();
        if (listSubValues != null && listSubValues.size() != 0) {
            JSONArray jSONArray2 = new JSONArray();
            for (Value value2 : listSubValues) {
                JSONObject jSONObjectA = a(value2);
                JSONObject jSONObject10 = new JSONObject();
                jSONObject10.put(value2.topic(), jSONObjectA);
                jSONArray2.put(jSONObject10);
            }
            jSONObject.put("subProcedures", jSONArray2);
        }
        return jSONObject;
    }

    private void a(JSONObject jSONObject, Map<String, ?> map) throws Exception {
        a(jSONObject, map, 2);
    }

    private void a(JSONObject jSONObject, Map<String, ?> map, int i) throws Exception {
        if (map == null || i <= 0) {
            return;
        }
        for (Map.Entry<String, ?> entry : map.entrySet()) {
            a(jSONObject, entry.getKey(), entry.getValue(), i);
        }
    }

    private void a(JSONObject jSONObject, String str, Object obj) throws Exception {
        a(jSONObject, str, obj, 2);
    }

    private void a(JSONObject jSONObject, String str, Object obj, int i) throws Exception {
        if (obj instanceof Integer) {
            jSONObject.put(str, ((Integer) obj).intValue());
            return;
        }
        if (obj instanceof Long) {
            jSONObject.put(str, ((Long) obj).longValue());
            return;
        }
        if (obj instanceof Float) {
            jSONObject.put(str, ((Float) obj).floatValue());
            return;
        }
        if (obj instanceof Double) {
            jSONObject.put(str, ((Double) obj).doubleValue());
            return;
        }
        if (obj instanceof Boolean) {
            jSONObject.put(str, ((Boolean) obj).booleanValue());
            return;
        }
        if (obj instanceof Character) {
            jSONObject.put(str, (int) ((Character) obj).charValue());
            return;
        }
        if (obj instanceof Short) {
            jSONObject.put(str, (int) ((Short) obj).shortValue());
            return;
        }
        if (obj instanceof Map) {
            Map<String, ?> map = (Map) obj;
            if (map.size() != 0) {
                JSONObject jSONObject2 = new JSONObject();
                a(jSONObject2, map, i - 1);
                jSONObject.put(str, jSONObject2);
                return;
            }
            return;
        }
        jSONObject.put(str, obj);
    }
}
