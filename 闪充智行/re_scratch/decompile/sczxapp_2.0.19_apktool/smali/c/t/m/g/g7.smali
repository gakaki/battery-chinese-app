.class public Lc/t/m/g/g7;
.super Ljava/lang/Object;
.source "TML"


# static fields
.field public static f:J


# instance fields
.field public final a:Lc/t/m/g/k7;

.field public final b:Lc/t/m/g/e7;

.field public final c:Lc/t/m/g/f7;

.field public final d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lc/t/m/g/d7;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lc/t/m/g/e7;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lc/t/m/g/k7;Lc/t/m/g/e7;Lc/t/m/g/f7;Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc/t/m/g/k7;",
            "Lc/t/m/g/e7;",
            "Lc/t/m/g/f7;",
            "Ljava/util/List<",
            "Lc/t/m/g/d7;",
            ">;",
            "Ljava/util/List<",
            "Lc/t/m/g/e7;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lc/t/m/g/g7;->a:Lc/t/m/g/k7;

    .line 3
    iput-object p2, p0, Lc/t/m/g/g7;->b:Lc/t/m/g/e7;

    .line 4
    iput-object p3, p0, Lc/t/m/g/g7;->c:Lc/t/m/g/f7;

    .line 5
    iput-object p4, p0, Lc/t/m/g/g7;->d:Ljava/util/List;

    .line 6
    iput-object p5, p0, Lc/t/m/g/g7;->e:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public a()Lc/t/m/g/k7;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/g7;->a:Lc/t/m/g/k7;

    return-object v0
.end method

.method public final a(Lc/t/m/g/k7;)Lc/t/m/g/k7;
    .locals 4

    .line 127
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p1}, Lc/t/m/g/k7;->b()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 128
    sget-object v1, Lc/t/m/g/p8;->g:Ljava/util/Comparator;

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 129
    new-instance v1, Lc/t/m/g/k7;

    invoke-virtual {p1}, Lc/t/m/g/k7;->f()J

    move-result-wide v2

    invoke-virtual {p1}, Lc/t/m/g/k7;->g()I

    move-result p1

    invoke-direct {v1, v0, v2, v3, p1}, Lc/t/m/g/k7;-><init>(Ljava/util/List;JI)V

    return-object v1
.end method

.method public a(IILjava/lang/String;Lc/t/m/g/v5;ZZZ)Ljava/lang/String;
    .locals 27

    move-object/from16 v1, p0

    move-object/from16 v3, p4

    const-string v4, "["

    const-string v5, "freq"

    const-string v6, "ssid"

    const-string v7, "ts"

    const-string v8, "[]"

    const-string v9, "TxHybridInfo"

    const/4 v10, 0x0

    if-nez v3, :cond_0

    return-object v10

    .line 2
    :cond_0
    :try_start_0
    iget-object v0, v1, Lc/t/m/g/g7;->b:Lc/t/m/g/e7;

    if-nez v0, :cond_1

    move-object v15, v10

    const/4 v10, 0x1

    goto :goto_1

    .line 5
    :cond_1
    sget-wide v13, Lc/t/m/g/g7;->f:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    move-object v15, v10

    :try_start_1
    iget-wide v10, v0, Lc/t/m/g/e7;->f:J

    cmp-long v0, v13, v10

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 6
    :goto_0
    iget-object v10, v1, Lc/t/m/g/g7;->b:Lc/t/m/g/e7;

    iget-wide v10, v10, Lc/t/m/g/e7;->f:J

    sput-wide v10, Lc/t/m/g/g7;->f:J

    move v10, v0

    .line 10
    :goto_1
    invoke-static {}, Lc/t/m/g/l8;->a()Ljava/util/HashMap;

    move-result-object v0

    const-string v11, "enable_wifi_native_sort"

    invoke-virtual {v0, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v11

    .line 11
    iget-object v0, v1, Lc/t/m/g/g7;->a:Lc/t/m/g/k7;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    if-eqz v0, :cond_4

    if-eqz v11, :cond_3

    .line 13
    :try_start_2
    invoke-virtual {v1, v0}, Lc/t/m/g/g7;->b(Lc/t/m/g/k7;)Lc/t/m/g/k7;

    move-result-object v0

    goto :goto_2

    :cond_3
    invoke-virtual {v1, v0}, Lc/t/m/g/g7;->a(Lc/t/m/g/k7;)Lc/t/m/g/k7;

    move-result-object v0

    :goto_2
    if-eqz v0, :cond_5

    .line 14
    iget-object v13, v1, Lc/t/m/g/g7;->a:Lc/t/m/g/k7;

    invoke-virtual {v13}, Lc/t/m/g/k7;->e()Z

    move-result v13

    invoke-virtual {v0, v13}, Lc/t/m/g/k7;->a(Z)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    goto :goto_3

    :catch_0
    move-exception v0

    .line 16
    :try_start_3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v13

    if-eqz v13, :cond_4

    const-string v13, "wifi sort err"

    invoke-static {v9, v13, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_4
    move-object v0, v15

    :cond_5
    :goto_3
    if-eqz v0, :cond_6

    goto :goto_4

    .line 20
    :cond_6
    iget-object v0, v1, Lc/t/m/g/g7;->a:Lc/t/m/g/k7;

    :goto_4
    invoke-static {v0, v11}, Lc/t/m/g/m8;->a(Lc/t/m/g/k7;Z)Ljava/lang/String;

    move-result-object v13

    .line 21
    iget-object v0, v1, Lc/t/m/g/g7;->b:Lc/t/m/g/e7;

    invoke-static {v0, v10}, Lc/t/m/g/m8;->a(Lc/t/m/g/e7;Z)Ljava/lang/String;

    move-result-object v10

    .line 22
    iget-object v0, v1, Lc/t/m/g/g7;->c:Lc/t/m/g/f7;

    invoke-static {v0}, Lc/t/m/g/m8;->a(Lc/t/m/g/f7;)Ljava/lang/String;

    move-result-object v0

    .line 23
    iget-object v14, v1, Lc/t/m/g/g7;->d:Ljava/util/List;

    invoke-static {v14}, Lc/t/m/g/d7;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v14
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    move-object/from16 v16, v15

    const-string v15, "{}"

    if-eqz p6, :cond_7

    move-object/from16 v17, v15

    goto :goto_5

    :cond_7
    move-object/from16 v17, v0

    .line 27
    :goto_5
    :try_start_4
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    .line 28
    iget-object v0, v1, Lc/t/m/g/g7;->e:Ljava/util/List;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    move-object/from16 p6, v0

    const-string v0, ","

    move/from16 v19, v11

    const-string v11, ""

    if-eqz p6, :cond_9

    .line 29
    :try_start_5
    invoke-interface/range {p6 .. p6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_6
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-eqz v21, :cond_9

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Lc/t/m/g/e7;

    move-object/from16 v22, v14

    .line 30
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_8

    .line 31
    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    :cond_8
    invoke-virtual/range {v21 .. v21}, Lc/t/m/g/e7;->m()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v14, v22

    goto :goto_6

    :cond_9
    move-object/from16 v22, v14

    .line 36
    invoke-virtual {v3}, Lc/t/m/g/v5;->a()Lc/t/m/g/w5;

    move-result-object v14

    if-nez v14, :cond_a

    return-object v16

    :cond_a
    move-object/from16 p6, v14

    .line 40
    invoke-virtual/range {p6 .. p6}, Lc/t/m/g/w5;->f()Ljava/lang/String;

    move-result-object v14

    .line 41
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v20

    if-eqz v20, :cond_b

    move-object/from16 v20, v10

    const-string v10, "device"

    invoke-static {v10, v14}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7

    :cond_b
    move-object/from16 v20, v10

    .line 42
    :goto_7
    invoke-virtual/range {p6 .. p6}, Lc/t/m/g/w5;->a()Ljava/lang/String;

    move-result-object v10

    move-object/from16 v21, v12

    .line 43
    invoke-virtual/range {p6 .. p6}, Lc/t/m/g/w5;->e()Ljava/lang/String;

    move-result-object v12

    move-object/from16 v23, v14

    .line 44
    invoke-static {}, Lc/t/m/g/s4;->a()Lc/t/m/g/s4;

    move-result-object v14

    iget-object v2, v3, Lc/t/m/g/v5;->a:Landroid/content/Context;

    invoke-virtual {v14, v2}, Lc/t/m/g/s4;->b(Landroid/content/Context;)I

    move-result v2

    .line 45
    invoke-static {}, Lc/t/m/g/f8;->c()Z

    move-result v14

    if-eqz v14, :cond_c

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "pState,"

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lc/t/m/g/g5;->k()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lc/t/m/g/b8;->a(Ljava/lang/String;)V

    .line 46
    :cond_c
    invoke-static/range {p4 .. p4}, Lc/t/m/g/p8;->a(Lc/t/m/g/v5;)Ljava/lang/String;

    move-result-object v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 49
    :try_start_6
    iget-object v14, v1, Lc/t/m/g/g7;->a:Lc/t/m/g/k7;

    if-eqz v14, :cond_e

    invoke-virtual {v14}, Lc/t/m/g/k7;->d()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_e

    iget-object v14, v1, Lc/t/m/g/g7;->a:Lc/t/m/g/k7;

    invoke-virtual {v14}, Lc/t/m/g/k7;->i()Z

    move-result v14

    if-nez v14, :cond_e

    iget-object v14, v1, Lc/t/m/g/g7;->a:Lc/t/m/g/k7;

    invoke-virtual {v14}, Lc/t/m/g/k7;->h()Z

    move-result v14

    if-eqz v14, :cond_e

    .line 51
    new-instance v14, Lorg/json/JSONArray;

    invoke-direct {v14, v13}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    const v24, 0x7fffffff

    move/from16 v25, v2

    move-object/from16 v26, v10

    move-object/from16 v24, v12

    const v2, 0x7fffffff

    const/4 v12, 0x0

    .line 52
    :goto_8
    :try_start_7
    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v12, v10, :cond_d

    .line 53
    invoke-virtual {v14, v12}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    .line 54
    invoke-virtual {v10, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    invoke-static {v10, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    add-int/lit8 v12, v12, 0x1

    goto :goto_8

    .line 56
    :cond_d
    new-instance v10, Lorg/json/JSONObject;

    iget-object v12, v1, Lc/t/m/g/g7;->a:Lc/t/m/g/k7;

    invoke-virtual {v12}, Lc/t/m/g/k7;->d()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v10, v12}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 57
    invoke-virtual {v10, v6}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 58
    invoke-virtual {v10, v5}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 59
    invoke-virtual {v10, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 60
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v10, 0x1

    invoke-virtual {v13, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_a

    :catchall_0
    move-exception v0

    goto :goto_9

    :cond_e
    move/from16 v25, v2

    move-object/from16 v26, v10

    move-object/from16 v24, v12

    goto :goto_a

    :catchall_1
    move-exception v0

    move/from16 v25, v2

    move-object/from16 v26, v10

    move-object/from16 v24, v12

    .line 63
    :goto_9
    :try_start_8
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_f

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "add wlan to wifiJson error,"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 66
    :cond_f
    :goto_a
    :try_start_9
    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-virtual {v3, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 67
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    if-eqz v19, :cond_10

    const/4 v2, 0x0

    .line 69
    invoke-virtual {v0, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 70
    :cond_10
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 71
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 72
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    goto :goto_b

    :catchall_2
    move-exception v0

    .line 76
    :try_start_a
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_11

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    :cond_11
    :goto_b
    invoke-virtual/range {p6 .. p6}, Lc/t/m/g/w5;->c()Ljava/lang/String;

    move-result-object v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    const-string v2, "\""

    if-eqz v0, :cond_12

    .line 81
    :try_start_b
    invoke-virtual {v0, v2, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    :cond_12
    if-eqz v0, :cond_13

    const-string v4, "|"

    .line 84
    invoke-virtual {v0, v4, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 87
    :cond_13
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "_"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p6 .. p6}, Lc/t/m/g/w5;->v()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz p7, :cond_14

    if-eqz v24, :cond_14

    .line 91
    invoke-virtual/range {v24 .. v24}, Ljava/lang/String;->hashCode()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    rem-int/lit16 v4, v4, 0x3e8

    add-int/lit16 v4, v4, 0x3e9

    goto :goto_c

    :cond_14
    const/16 v4, 0xcb

    .line 94
    :goto_c
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "{\"version\":\"7.6.1.3.official_1\",\"address\":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v6, p1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 96
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ",\"source\":"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ",\"access_token\":\""

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v4, v26

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\",\"lID\":\""

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "limei_prefs"

    const-string v5, "limei"

    .line 97
    invoke-static {v4, v5, v11}, Lc/t/m/g/k8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\",\"device_id\":\""

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v4, v24

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\",\"app_name\":\""

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v4, p3

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\",\"app_label\":\""

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\",\"bearing\":1"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-ltz p2, :cond_15

    .line 103
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",\"control\":"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v5, p2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 105
    :cond_15
    invoke-virtual/range {p6 .. p6}, Lc/t/m/g/w5;->t()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_16

    .line 106
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",\"smallappname\":\""

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p6 .. p6}, Lc/t/m/g/w5;->t()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_16
    if-eqz p5, :cond_17

    .line 109
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",\"detectgps\":1"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    .line 111
    :cond_17
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",\"detectgps\":0"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 113
    :goto_d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",\"pstat\":"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v4, v25

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 114
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",\"wlan\":"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 115
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",\"attribute\":"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v4, v23

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",\"location\":"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v4, v17

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",\"historycells\":["

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, v21

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "],\"cells\":"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, v20

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",\"wifis\":"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",\"bles\":"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v6, v22

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 117
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_18

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "reqJson: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v9, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    :cond_18
    invoke-virtual {v15, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_19

    invoke-static {}, Lc/t/m/g/o8;->a()Lc/t/m/g/o8;

    move-result-object v2

    iget v3, v2, Lc/t/m/g/o8;->R:I

    const/16 v18, 0x1

    add-int/lit8 v3, v3, 0x1

    iput v3, v2, Lc/t/m/g/o8;->R:I

    .line 120
    :cond_19
    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1a

    invoke-static {}, Lc/t/m/g/o8;->a()Lc/t/m/g/o8;

    move-result-object v2

    iget v3, v2, Lc/t/m/g/o8;->Q:I

    const/16 v18, 0x1

    add-int/lit8 v3, v3, 0x1

    iput v3, v2, Lc/t/m/g/o8;->Q:I

    .line 121
    :cond_1a
    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1b

    invoke-static {}, Lc/t/m/g/o8;->a()Lc/t/m/g/o8;

    move-result-object v2

    iget v3, v2, Lc/t/m/g/o8;->S:I

    const/16 v18, 0x1

    add-int/lit8 v3, v3, 0x1

    iput v3, v2, Lc/t/m/g/o8;->S:I

    .line 122
    :cond_1b
    invoke-virtual {v15, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1c

    invoke-static {}, Lc/t/m/g/o8;->a()Lc/t/m/g/o8;

    move-result-object v2

    iget v3, v2, Lc/t/m/g/o8;->T:I

    const/16 v18, 0x1

    add-int/lit8 v3, v3, 0x1

    iput v3, v2, Lc/t/m/g/o8;->T:I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    :cond_1c
    return-object v0

    :catchall_3
    move-exception v0

    goto :goto_e

    :catchall_4
    move-exception v0

    move-object/from16 v16, v15

    goto :goto_e

    :catchall_5
    move-exception v0

    move-object/from16 v16, v10

    .line 126
    :goto_e
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_1d

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1d
    return-object v16
.end method

.method public a(ILjava/lang/String;Lc/t/m/g/v5;ZZZ)Ljava/lang/String;
    .locals 8

    const/4 v2, 0x0

    move-object v0, p0

    move v1, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    .line 130
    invoke-virtual/range {v0 .. v7}, Lc/t/m/g/g7;->a(IILjava/lang/String;Lc/t/m/g/v5;ZZZ)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final b(Lc/t/m/g/k7;)Lc/t/m/g/k7;
    .locals 11

    .line 2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "TxHybridInfo"

    const-string v1, "wifiSortNative start"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    if-nez p1, :cond_1

    return-object v0

    .line 5
    :cond_1
    invoke-virtual {p1}, Lc/t/m/g/k7;->b()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 6
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_2

    goto :goto_2

    .line 7
    :cond_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 8
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [I

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 9
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_3

    .line 10
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/ScanResult;

    iget v5, v5, Landroid/net/wifi/ScanResult;->level:I

    aput v5, v0, v4

    .line 11
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    const-wide/16 v7, 0x3e8

    div-long/2addr v5, v7

    .line 12
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/net/wifi/ScanResult;

    iget-wide v9, v9, Landroid/net/wifi/ScanResult;->timestamp:J

    div-long/2addr v9, v7

    div-long/2addr v9, v7

    sub-long/2addr v5, v9

    long-to-int v6, v5

    aput v6, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 14
    :cond_3
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    invoke-static {v0, v2, v4, v5}, Lcom/tencent/map/geolocation/util/SoUtils;->fun_s([I[IIZ)[I

    move-result-object v0

    .line 16
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 17
    array-length v4, v0

    :goto_1
    if-ge v3, v4, :cond_4

    aget v5, v0, v3

    .line 18
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 19
    :cond_4
    new-instance v0, Lc/t/m/g/k7;

    invoke-virtual {p1}, Lc/t/m/g/k7;->f()J

    move-result-wide v3

    invoke-virtual {p1}, Lc/t/m/g/k7;->g()I

    move-result p1

    invoke-direct {v0, v2, v3, v4, p1}, Lc/t/m/g/k7;-><init>(Ljava/util/List;JI)V

    :cond_5
    :goto_2
    return-object v0
.end method

.method public b()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/g7;->c:Lc/t/m/g/f7;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
