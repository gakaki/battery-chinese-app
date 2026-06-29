.class public Lcom/mtxny/ibms/util/PreferenceUtil;
.super Ljava/lang/Object;
.source "PreferenceUtil.java"


# static fields
.field private static mEditor:Landroid/content/SharedPreferences$Editor;

.field private static mSharedPreferences:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static commintMap(Ljava/lang/String;Ljava/util/HashMap;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 121
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    .line 122
    invoke-static {}, Lcom/mtxny/ibms/util/PreferenceUtil;->init()V

    .line 123
    :cond_0
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sput-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mEditor:Landroid/content/SharedPreferences$Editor;

    .line 124
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 125
    invoke-virtual {p1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 126
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 127
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 128
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 130
    :try_start_0
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 132
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_0

    .line 135
    :cond_1
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 136
    sget-object p1, Lcom/mtxny/ibms/util/PreferenceUtil;->mEditor:Landroid/content/SharedPreferences$Editor;

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p0, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 137
    sget-object p0, Lcom/mtxny/ibms/util/PreferenceUtil;->mEditor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public static commitBoolean(Ljava/lang/String;Z)V
    .locals 1

    .line 107
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    .line 108
    invoke-static {}, Lcom/mtxny/ibms/util/PreferenceUtil;->init()V

    .line 109
    :cond_0
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sput-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mEditor:Landroid/content/SharedPreferences$Editor;

    .line 110
    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 111
    sget-object p0, Lcom/mtxny/ibms/util/PreferenceUtil;->mEditor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public static commitFloat(Ljava/lang/String;F)V
    .locals 1

    .line 79
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    .line 80
    invoke-static {}, Lcom/mtxny/ibms/util/PreferenceUtil;->init()V

    .line 81
    :cond_0
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sput-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mEditor:Landroid/content/SharedPreferences$Editor;

    .line 82
    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 83
    sget-object p0, Lcom/mtxny/ibms/util/PreferenceUtil;->mEditor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public static commitInt(Ljava/lang/String;I)V
    .locals 1

    .line 65
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    .line 66
    invoke-static {}, Lcom/mtxny/ibms/util/PreferenceUtil;->init()V

    .line 67
    :cond_0
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sput-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mEditor:Landroid/content/SharedPreferences$Editor;

    .line 68
    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 69
    sget-object p0, Lcom/mtxny/ibms/util/PreferenceUtil;->mEditor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public static commitLong(Ljava/lang/String;J)V
    .locals 1

    .line 93
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    .line 94
    invoke-static {}, Lcom/mtxny/ibms/util/PreferenceUtil;->init()V

    .line 95
    :cond_0
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sput-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mEditor:Landroid/content/SharedPreferences$Editor;

    .line 96
    invoke-interface {v0, p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 97
    sget-object p0, Lcom/mtxny/ibms/util/PreferenceUtil;->mEditor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public static commitString(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 51
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    .line 52
    invoke-static {}, Lcom/mtxny/ibms/util/PreferenceUtil;->init()V

    .line 53
    :cond_0
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sput-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mEditor:Landroid/content/SharedPreferences$Editor;

    .line 54
    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 55
    sget-object p0, Lcom/mtxny/ibms/util/PreferenceUtil;->mEditor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public static getBoolean(Ljava/lang/String;Z)Ljava/lang/Boolean;
    .locals 1

    .line 115
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    .line 116
    invoke-static {}, Lcom/mtxny/ibms/util/PreferenceUtil;->init()V

    .line 117
    :cond_0
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static getFloat(Ljava/lang/String;F)F
    .locals 1

    .line 87
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    .line 88
    invoke-static {}, Lcom/mtxny/ibms/util/PreferenceUtil;->init()V

    .line 89
    :cond_0
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p0

    return p0
.end method

.method public static getInt(Ljava/lang/String;I)I
    .locals 1

    .line 73
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    .line 74
    invoke-static {}, Lcom/mtxny/ibms/util/PreferenceUtil;->init()V

    .line 75
    :cond_0
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static getLong(Ljava/lang/String;J)J
    .locals 1

    .line 101
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    .line 102
    invoke-static {}, Lcom/mtxny/ibms/util/PreferenceUtil;->init()V

    .line 103
    :cond_0
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0, p1, p2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p0

    return-wide p0
.end method

.method public static getMap(Ljava/lang/String;)Ljava/util/HashMap;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 141
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 142
    sget-object v1, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    const-string v2, ""

    invoke-interface {v1, p0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 144
    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x0

    const/4 v2, 0x0

    .line 145
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 146
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 147
    invoke-virtual {v3}, Lorg/json/JSONObject;->names()Lorg/json/JSONArray;

    move-result-object v4

    if-eqz v4, :cond_0

    const/4 v5, 0x0

    .line 149
    :goto_1
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_0

    .line 150
    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 151
    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 152
    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    :cond_1
    return-object v0
.end method

.method public static getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 59
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    .line 60
    invoke-static {}, Lcom/mtxny/ibms/util/PreferenceUtil;->init()V

    .line 61
    :cond_0
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static init()V
    .locals 1

    .line 28
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    .line 29
    sget-object v0, Lcom/mtxny/ibms/BaseApplication;->instance:Lcom/mtxny/ibms/BaseApplication;

    invoke-virtual {v0}, Lcom/mtxny/ibms/BaseApplication;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    sput-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    :cond_0
    return-void
.end method

.method public static removeAll()V
    .locals 1

    .line 42
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    .line 43
    invoke-static {}, Lcom/mtxny/ibms/util/PreferenceUtil;->init()V

    .line 44
    :cond_0
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sput-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mEditor:Landroid/content/SharedPreferences$Editor;

    .line 45
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 46
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mEditor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public static removeKey(Ljava/lang/String;)V
    .locals 1

    .line 34
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    .line 35
    invoke-static {}, Lcom/mtxny/ibms/util/PreferenceUtil;->init()V

    .line 36
    :cond_0
    sget-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sput-object v0, Lcom/mtxny/ibms/util/PreferenceUtil;->mEditor:Landroid/content/SharedPreferences$Editor;

    .line 37
    invoke-interface {v0, p0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 38
    sget-object p0, Lcom/mtxny/ibms/util/PreferenceUtil;->mEditor:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method
