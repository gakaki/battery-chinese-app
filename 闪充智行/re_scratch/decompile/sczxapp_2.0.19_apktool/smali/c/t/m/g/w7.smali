.class public Lc/t/m/g/w7;
.super Ljava/lang/Object;
.source "TML"


# direct methods
.method public static a(I)Ljava/lang/String;
    .locals 5

    const/16 v0, 0x16

    .line 24
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    mul-int/lit8 p0, p0, 0x7

    const/16 v1, 0xf

    add-int/2addr p0, v1

    if-le p0, v1, :cond_0

    const/16 p0, 0x15

    goto :goto_0

    :cond_0
    const/16 p0, 0xf

    .line 28
    :goto_0
    new-array v2, p0, [B

    const/4 v3, 0x0

    :goto_1
    if-ge v3, p0, :cond_2

    if-le p0, v1, :cond_1

    const/16 v4, 0x9

    if-le v3, v4, :cond_1

    add-int/lit8 v4, v3, 0x1

    .line 31
    aget-byte v4, v0, v4

    not-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    goto :goto_2

    .line 33
    :cond_1
    aget-byte v4, v0, v3

    not-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 37
    :cond_2
    :try_start_0
    new-instance p0, Ljava/lang/String;

    const-string v0, "UTF-8"

    invoke-direct {p0, v2, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 39
    invoke-virtual {p0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    const-string p0, ""

    return-object p0

    nop

    :array_0
    .array-data 1
        -0x64t
        -0x70t
        -0x6et
        -0x2ft
        -0x75t
        -0x66t
        -0x6ft
        -0x64t
        -0x66t
        -0x6ft
        -0x75t
        -0x2ft
        -0x6et
        -0x62t
        -0x71t
        -0x2ft
        -0x78t
        -0x62t
        -0x6ct
        -0x66t
        -0x76t
        -0x71t
    .end array-data
.end method

.method public static a(Landroid/content/Context;)V
    .locals 19

    .line 1
    const-string v0, "location_invoke_map_count"

    const-string v1, "location_invoke_map_time"

    const-string v2, "LocationSDK"

    const-string v3, "ManHattanStrategy"

    .line 0
    const-string v4, "invokeMap end, "

    const-string v5, "invokeMap middle, result = "

    const-string v6, "invokeMap start, manufacturer = "

    .line 1
    :try_start_0
    sget-object v7, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 2
    invoke-static {}, Lc/t/m/g/l8;->a()Ljava/util/HashMap;

    move-result-object v8

    const-string v9, "enable_invoke_map"

    invoke-virtual {v8, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v8

    .line 3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v9

    if-eqz v9, :cond_0

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", control = "

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-eqz v8, :cond_4

    const-string v6, "Meizu"

    .line 5
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    const-string v6, "samsung"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    const-string v6, "OnePlus"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    :cond_1
    const-wide/16 v6, 0x0

    .line 7
    invoke-static {v2, v1, v6, v7}, Lc/t/m/g/k8;->a(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v6

    const/4 v8, 0x0

    .line 8
    invoke-static {v2, v0, v8}, Lc/t/m/g/k8;->a(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v9

    .line 9
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    .line 10
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v12

    const/4 v13, 0x5

    const-wide/32 v14, 0x5265c00

    const/16 v16, 0x1

    if-eqz v12, :cond_3

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sub-long v17, v10, v6

    cmp-long v5, v17, v14

    if-lez v5, :cond_2

    if-gt v9, v13, :cond_2

    const/4 v5, 0x1

    goto :goto_0

    :cond_2
    const/4 v5, 0x0

    :goto_0
    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    sub-long/2addr v10, v6

    cmp-long v5, v10, v14

    if-lez v5, :cond_4

    if-gt v9, v13, :cond_4

    .line 12
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {v2, v1, v5, v6}, Lc/t/m/g/k8;->b(Ljava/lang/String;Ljava/lang/String;J)V

    add-int/lit8 v9, v9, 0x1

    .line 13
    invoke-static {v2, v0, v9}, Lc/t/m/g/k8;->b(Ljava/lang/String;Ljava/lang/String;I)V

    .line 14
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 15
    invoke-static {v8}, Lc/t/m/g/w7;->a(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 16
    invoke-static/range {v16 .. v16}, Lc/t/m/g/w7;->a(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "source"

    const-string v2, "location_official"

    .line 17
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-object/from16 v1, p0

    .line 18
    invoke-virtual {v1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 19
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v8}, Lc/t/m/g/w7;->a(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v16 .. v16}, Lc/t/m/g/w7;->a(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 23
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "invokeMap exception"

    invoke-static {v3, v1, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_4
    return-void
.end method
