package com.alibaba.fastjson.support.geo;

import com.alibaba.fastjson.annotation.JSONType;
import java.util.LinkedHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
@JSONType(orders = {"type", "id", "bbox", "coordinates", "properties"}, typeName = "Feature")
public class Feature extends Geometry {
    private Geometry geometry;

    /* JADX INFO: renamed from: id */
    private String f79id;
    private Map<String, String> properties;

    public Geometry getGeometry() {
        return this.geometry;
    }

    public String getId() {
        return this.f79id;
    }

    public Map<String, String> getProperties() {
        return this.properties;
    }

    public void setGeometry(Geometry geometry) {
        this.geometry = geometry;
    }

    public void setId(String str) {
        this.f79id = str;
    }

    public void setProperties(Map<String, String> map) {
        this.properties = map;
    }

    public Feature() {
        super("Feature");
        this.properties = new LinkedHashMap();
    }
}
