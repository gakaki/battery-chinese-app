package com.taobao.monitor.procedure;

import android.os.SystemClock;
import android.text.TextUtils;
import com.mtxny.ibms.constant.URLConstant;
import com.taobao.monitor.procedure.model.Biz;
import com.taobao.monitor.procedure.model.Event;
import com.taobao.monitor.procedure.model.Stage;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: loaded from: classes2.dex */
public class Value {
    private static final String TAG = "Value";
    private Map<String, Biz> bizIndex;
    private List<Biz> bizs;
    private Map<String, Integer> counters;
    private List<Event> events;
    private final boolean independent;
    private final boolean parentNeedStats;
    private Map<String, Object> properties;
    private final String simpleTopic;
    private List<Stage> stages;
    private Map<String, Object> statistics;
    private List<Value> subValues;
    private long timestamp = SystemClock.uptimeMillis();
    private final String topic;

    Value(String str, boolean z, boolean z2) {
        int i;
        this.topic = str;
        int iLastIndexOf = str.lastIndexOf(URLConstant.sp);
        if (iLastIndexOf != -1 && str.length() > (i = iLastIndexOf + 1)) {
            this.simpleTopic = str.substring(i);
        } else {
            this.simpleTopic = str;
        }
        this.independent = z;
        this.parentNeedStats = z2;
        initialize();
    }

    private void initialize() {
        this.subValues = new LinkedList();
        this.events = new LinkedList();
        this.stages = new LinkedList();
        this.statistics = new ConcurrentHashMap();
        this.counters = new ConcurrentHashMap();
        this.properties = new ConcurrentHashMap();
        this.bizs = new LinkedList();
        this.bizIndex = new ConcurrentHashMap();
    }

    public String topic() {
        return this.topic;
    }

    Value event(Event event) {
        if (event != null) {
            synchronized (this.events) {
                this.events.add(event);
            }
        }
        return this;
    }

    Value stage(Stage stage) {
        if (stage != null) {
            synchronized (this.stages) {
                this.stages.add(stage);
            }
        }
        return this;
    }

    Value addProperty(String str, Object obj) {
        if (obj != null && str != null) {
            this.properties.put(str, obj);
        }
        return this;
    }

    Value addStatistic(String str, Object obj) {
        if (obj != null && str != null) {
            this.statistics.put(str, obj);
        }
        return this;
    }

    Value addBiz(String str, Map<String, Object> map) {
        if (str != null) {
            Biz biz = this.bizIndex.get(str);
            if (biz == null) {
                biz = new Biz(str, map);
                this.bizIndex.put(str, biz);
                synchronized (this.bizs) {
                    this.bizs.add(biz);
                }
            }
            biz.addProperties(map);
        }
        return this;
    }

    Value addBizAbTest(String str, Map<String, Object> map) {
        if (str != null) {
            Biz biz = this.bizIndex.get(str);
            if (biz == null) {
                biz = new Biz(str, null);
                this.bizIndex.put(str, biz);
                synchronized (this.bizs) {
                    this.bizs.add(biz);
                }
            }
            biz.addAbTest(map);
        }
        return this;
    }

    Value addBizStage(String str, Map<String, Object> map) {
        if (str != null) {
            Biz biz = this.bizIndex.get(str);
            if (biz == null) {
                biz = new Biz(str, null);
                this.bizIndex.put(str, biz);
                synchronized (this.bizs) {
                    this.bizs.add(biz);
                }
            }
            biz.addStage(map);
        }
        return this;
    }

    Value addSubValue(Value value) {
        if (value != null) {
            String str = value.simpleTopic;
            if (TextUtils.isEmpty(str)) {
                return this;
            }
            Integer num = this.counters.get(str);
            if (num == null) {
                this.counters.put(str, 1);
            } else {
                this.counters.put(str, Integer.valueOf(num.intValue() + 1));
            }
            if (value.parentNeedStats) {
                Iterator<Stage> it = value.stages.iterator();
                while (it.hasNext()) {
                    char[] charArray = it.next().name().toCharArray();
                    if (charArray[0] >= 'a') {
                        charArray[0] = (char) (charArray[0] - ' ');
                    }
                    String str2 = str + String.valueOf(charArray);
                    Integer num2 = this.counters.get(str2);
                    if (num2 == null) {
                        this.counters.put(str2, 1);
                    } else {
                        this.counters.put(str2, Integer.valueOf(num2.intValue() + 1));
                    }
                }
            }
            synchronized (this.subValues) {
                if (!value.independent) {
                    this.subValues.add(value);
                }
            }
        }
        return this;
    }

    Value removeSubValue(Value value) {
        if (value != null) {
            synchronized (this.subValues) {
                this.subValues.remove(value);
            }
        }
        return this;
    }

    Value summary() {
        Value value = new Value(this.simpleTopic, this.independent, this.parentNeedStats);
        value.stages = this.stages;
        value.properties = this.properties;
        return value;
    }

    public long timestamp() {
        return this.timestamp;
    }

    public List<Value> subValues() {
        return this.subValues;
    }

    public List<Event> events() {
        return this.events;
    }

    public List<Stage> stages() {
        return this.stages;
    }

    public List<Biz> bizs() {
        return this.bizs;
    }

    public Map<String, Object> statistics() {
        return this.statistics;
    }

    public Map<String, Object> properties() {
        return this.properties;
    }

    public Map<String, Integer> counters() {
        return this.counters;
    }

    public String toString() {
        return this.topic;
    }
}
