.class public final Lcom/amap/api/col/3l/fi;
.super Ljava/lang/Exception;
.source "AMapCoreException.java"


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:I

.field private g:I

.field private volatile h:Z

.field private i:Ljava/lang/String;

.field private j:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 133
    invoke-direct/range {p0 .. p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    const-string v2, "\u672a\u77e5\u7684\u9519\u8bef"

    .line 102
    iput-object v2, v0, Lcom/amap/api/col/3l/fi;->a:Ljava/lang/String;

    const-string v3, ""

    .line 103
    iput-object v3, v0, Lcom/amap/api/col/3l/fi;->b:Ljava/lang/String;

    .line 104
    iput-object v3, v0, Lcom/amap/api/col/3l/fi;->c:Ljava/lang/String;

    const-string v3, "1900"

    .line 105
    iput-object v3, v0, Lcom/amap/api/col/3l/fi;->d:Ljava/lang/String;

    const-string v3, "UnknownError"

    .line 106
    iput-object v3, v0, Lcom/amap/api/col/3l/fi;->e:Ljava/lang/String;

    const/4 v3, -0x1

    .line 107
    iput v3, v0, Lcom/amap/api/col/3l/fi;->f:I

    .line 108
    iput v3, v0, Lcom/amap/api/col/3l/fi;->g:I

    const/4 v4, 0x0

    .line 175
    iput-boolean v4, v0, Lcom/amap/api/col/3l/fi;->h:Z

    .line 134
    iput-object v1, v0, Lcom/amap/api/col/3l/fi;->a:Ljava/lang/String;

    const-string v4, "IO \u64cd\u4f5c\u5f02\u5e38 - IOException"

    .line 1185
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "DNS\u89e3\u6790\u5931\u8d25"

    const-string v7, "http\u8fde\u63a5\u5931\u8d25 - ConnectionException"

    const/4 v8, 0x2

    const-string v9, "\u672a\u77e5\u4e3b\u673a - UnKnowHostException"

    const/4 v10, 0x7

    const-string v11, "socket \u8fde\u63a5\u8d85\u65f6 - SocketTimeoutException"

    const-string v12, "socket \u8fde\u63a5\u5f02\u5e38 - SocketException"

    const/4 v13, 0x3

    const/4 v14, 0x6

    if-eqz v5, :cond_0

    const/16 v3, 0x15

    .line 1186
    iput v3, v0, Lcom/amap/api/col/3l/fi;->f:I

    const-string v3, "1902"

    .line 1187
    iput-object v3, v0, Lcom/amap/api/col/3l/fi;->d:Ljava/lang/String;

    const-string v3, "IOException"

    .line 1188
    iput-object v3, v0, Lcom/amap/api/col/3l/fi;->e:Ljava/lang/String;

    goto/16 :goto_0

    .line 1189
    :cond_0
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v3, 0x16

    .line 1190
    iput v3, v0, Lcom/amap/api/col/3l/fi;->f:I

    goto/16 :goto_0

    .line 1191
    :cond_1
    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/16 v3, 0x17

    .line 1192
    iput v3, v0, Lcom/amap/api/col/3l/fi;->f:I

    const-string v3, "1802"

    .line 1193
    iput-object v3, v0, Lcom/amap/api/col/3l/fi;->d:Ljava/lang/String;

    const-string v3, "SocketTimeoutException"

    .line 1194
    iput-object v3, v0, Lcom/amap/api/col/3l/fi;->e:Ljava/lang/String;

    goto/16 :goto_0

    :cond_2
    const-string v5, "\u65e0\u6548\u7684\u53c2\u6570 - IllegalArgumentException"

    .line 1195
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    const/16 v3, 0x18

    .line 1196
    iput v3, v0, Lcom/amap/api/col/3l/fi;->f:I

    const-string v3, "1901"

    .line 1197
    iput-object v3, v0, Lcom/amap/api/col/3l/fi;->d:Ljava/lang/String;

    const-string v3, "IllegalArgumentException"

    .line 1198
    iput-object v3, v0, Lcom/amap/api/col/3l/fi;->e:Ljava/lang/String;

    goto/16 :goto_0

    :cond_3
    const-string v5, "\u7a7a\u6307\u9488\u5f02\u5e38 - NullPointException"

    .line 1199
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/16 v3, 0x19

    .line 1200
    iput v3, v0, Lcom/amap/api/col/3l/fi;->f:I

    const-string v3, "1903"

    .line 1201
    iput-object v3, v0, Lcom/amap/api/col/3l/fi;->d:Ljava/lang/String;

    const-string v3, "NullPointException"

    .line 1202
    iput-object v3, v0, Lcom/amap/api/col/3l/fi;->e:Ljava/lang/String;

    goto/16 :goto_0

    :cond_4
    const-string v5, "url\u5f02\u5e38 - MalformedURLException"

    .line 1203
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    const/16 v3, 0x1a

    .line 1204
    iput v3, v0, Lcom/amap/api/col/3l/fi;->f:I

    const-string v3, "1803"

    .line 1205
    iput-object v3, v0, Lcom/amap/api/col/3l/fi;->d:Ljava/lang/String;

    const-string v3, "MalformedURLException"

    .line 1206
    iput-object v3, v0, Lcom/amap/api/col/3l/fi;->e:Ljava/lang/String;

    goto/16 :goto_0

    .line 1207
    :cond_5
    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    const/16 v3, 0x1b

    .line 1208
    iput v3, v0, Lcom/amap/api/col/3l/fi;->f:I

    const-string v3, "1804"

    .line 1209
    iput-object v3, v0, Lcom/amap/api/col/3l/fi;->d:Ljava/lang/String;

    const-string v3, "UnknownHostException"

    .line 1210
    iput-object v3, v0, Lcom/amap/api/col/3l/fi;->e:Ljava/lang/String;

    goto/16 :goto_0

    :cond_6
    const-string v5, "\u670d\u52a1\u5668\u8fde\u63a5\u5931\u8d25 - UnknownServiceException"

    .line 1211
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    const/16 v3, 0x1c

    .line 1212
    iput v3, v0, Lcom/amap/api/col/3l/fi;->f:I

    const-string v3, "1805"

    .line 1213
    iput-object v3, v0, Lcom/amap/api/col/3l/fi;->d:Ljava/lang/String;

    const-string v3, "CannotConnectToHostException"

    .line 1214
    iput-object v3, v0, Lcom/amap/api/col/3l/fi;->e:Ljava/lang/String;

    goto/16 :goto_0

    :cond_7
    const-string v5, "\u534f\u8bae\u89e3\u6790\u9519\u8bef - ProtocolException"

    .line 1215
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    const/16 v3, 0x1d

    .line 1216
    iput v3, v0, Lcom/amap/api/col/3l/fi;->f:I

    const-string v3, "1801"

    .line 1217
    iput-object v3, v0, Lcom/amap/api/col/3l/fi;->d:Ljava/lang/String;

    const-string v3, "ProtocolException"

    .line 1218
    iput-object v3, v0, Lcom/amap/api/col/3l/fi;->e:Ljava/lang/String;

    goto/16 :goto_0

    .line 1219
    :cond_8
    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v15, "ConnectionException"

    const/16 v3, 0x1e

    if-eqz v5, :cond_9

    .line 1220
    iput v3, v0, Lcom/amap/api/col/3l/fi;->f:I

    const-string v3, "1806"

    .line 1221
    iput-object v3, v0, Lcom/amap/api/col/3l/fi;->d:Ljava/lang/String;

    .line 1222
    iput-object v15, v0, Lcom/amap/api/col/3l/fi;->e:Ljava/lang/String;

    goto/16 :goto_0

    :cond_9
    const-string v5, "\u670d\u52a1QPS\u8d85\u9650"

    .line 1223
    invoke-virtual {v5, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 1224
    iput v3, v0, Lcom/amap/api/col/3l/fi;->f:I

    const-string v3, "2001"

    .line 1225
    iput-object v3, v0, Lcom/amap/api/col/3l/fi;->d:Ljava/lang/String;

    .line 1226
    iput-object v15, v0, Lcom/amap/api/col/3l/fi;->e:Ljava/lang/String;

    goto/16 :goto_0

    .line 1227
    :cond_a
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    const/16 v3, 0x1f

    .line 1228
    iput v3, v0, Lcom/amap/api/col/3l/fi;->f:I

    goto/16 :goto_0

    :cond_b
    const-string v3, "key\u9274\u6743\u5931\u8d25"

    .line 1229
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    const/16 v3, 0x20

    .line 1230
    iput v3, v0, Lcom/amap/api/col/3l/fi;->f:I

    goto/16 :goto_0

    :cond_c
    const-string v3, "requeust is null"

    .line 1231
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    const/4 v3, 0x1

    .line 1232
    iput v3, v0, Lcom/amap/api/col/3l/fi;->f:I

    goto/16 :goto_0

    :cond_d
    const-string v3, "request url is empty"

    .line 1233
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 1234
    iput v8, v0, Lcom/amap/api/col/3l/fi;->f:I

    goto :goto_0

    :cond_e
    const-string v3, "response is null"

    .line 1235
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 1236
    iput v13, v0, Lcom/amap/api/col/3l/fi;->f:I

    goto :goto_0

    :cond_f
    const-string v3, "thread pool has exception"

    .line 1237
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10

    const/4 v3, 0x4

    .line 1238
    iput v3, v0, Lcom/amap/api/col/3l/fi;->f:I

    goto :goto_0

    :cond_10
    const-string v3, "sdk name is invalid"

    .line 1239
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_11

    const/4 v3, 0x5

    .line 1240
    iput v3, v0, Lcom/amap/api/col/3l/fi;->f:I

    goto :goto_0

    :cond_11
    const-string v3, "sdk info is null"

    .line 1241
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    .line 1242
    iput v14, v0, Lcom/amap/api/col/3l/fi;->f:I

    goto :goto_0

    :cond_12
    const-string v3, "sdk packages is null"

    .line 1243
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13

    .line 1244
    iput v10, v0, Lcom/amap/api/col/3l/fi;->f:I

    goto :goto_0

    :cond_13
    const-string v3, "\u7ebf\u7a0b\u6c60\u4e3a\u7a7a"

    .line 1246
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14

    const/16 v3, 0x8

    .line 1247
    iput v3, v0, Lcom/amap/api/col/3l/fi;->f:I

    goto :goto_0

    :cond_14
    const-string v3, "\u83b7\u53d6\u5bf9\u8c61\u9519\u8bef"

    .line 1249
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_15

    const/16 v3, 0x65

    .line 1250
    iput v3, v0, Lcom/amap/api/col/3l/fi;->f:I

    goto :goto_0

    .line 1251
    :cond_15
    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    .line 1252
    iput v13, v0, Lcom/amap/api/col/3l/fi;->f:I

    goto :goto_0

    :cond_16
    const/4 v3, -0x1

    .line 1255
    iput v3, v0, Lcom/amap/api/col/3l/fi;->f:I

    .line 1260
    :goto_0
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_17

    .line 1261
    iput v10, v0, Lcom/amap/api/col/3l/fi;->g:I

    return-void

    .line 1262
    :cond_17
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_18

    .line 1263
    iput v14, v0, Lcom/amap/api/col/3l/fi;->g:I

    return-void

    .line 1264
    :cond_18
    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_19

    .line 1265
    iput v8, v0, Lcom/amap/api/col/3l/fi;->g:I

    return-void

    .line 1266
    :cond_19
    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1b

    .line 1268
    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1a

    .line 1269
    iput v14, v0, Lcom/amap/api/col/3l/fi;->g:I

    return-void

    .line 1270
    :cond_1a
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1b

    .line 1272
    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 1273
    iput v13, v0, Lcom/amap/api/col/3l/fi;->g:I

    return-void

    :cond_1b
    const/16 v1, 0x9

    .line 1276
    iput v1, v0, Lcom/amap/api/col/3l/fi;->g:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 139
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/fi;-><init>(Ljava/lang/String;)V

    .line 140
    iput-object p2, p0, Lcom/amap/api/col/3l/fi;->b:Ljava/lang/String;

    .line 141
    iput-object p3, p0, Lcom/amap/api/col/3l/fi;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/amap/api/col/3l/fi;->a:Ljava/lang/String;

    return-object v0
.end method

.method public final a(I)V
    .locals 0

    .line 161
    iput p1, p0, Lcom/amap/api/col/3l/fi;->f:I

    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .locals 0

    .line 290
    iput-object p1, p0, Lcom/amap/api/col/3l/fi;->i:Ljava/lang/String;

    return-void
.end method

.method public final a(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .line 297
    iput-object p1, p0, Lcom/amap/api/col/3l/fi;->j:Ljava/util/Map;

    return-void
.end method

.method public final b()Ljava/lang/String;
    .locals 1

    .line 147
    iget-object v0, p0, Lcom/amap/api/col/3l/fi;->d:Ljava/lang/String;

    return-object v0
.end method

.method public final c()Ljava/lang/String;
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/amap/api/col/3l/fi;->e:Ljava/lang/String;

    return-object v0
.end method

.method public final d()Ljava/lang/String;
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/amap/api/col/3l/fi;->b:Ljava/lang/String;

    return-object v0
.end method

.method public final e()Ljava/lang/String;
    .locals 1

    .line 157
    iget-object v0, p0, Lcom/amap/api/col/3l/fi;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final f()I
    .locals 1

    .line 164
    iget v0, p0, Lcom/amap/api/col/3l/fi;->f:I

    return v0
.end method

.method public final g()I
    .locals 1

    .line 167
    iget v0, p0, Lcom/amap/api/col/3l/fi;->g:I

    return v0
.end method

.method public final h()I
    .locals 1

    const/16 v0, 0xa

    .line 171
    iput v0, p0, Lcom/amap/api/col/3l/fi;->g:I

    return v0
.end method

.method public final i()Z
    .locals 1

    .line 177
    iget-boolean v0, p0, Lcom/amap/api/col/3l/fi;->h:Z

    return v0
.end method

.method public final j()V
    .locals 1

    const/4 v0, 0x1

    .line 181
    iput-boolean v0, p0, Lcom/amap/api/col/3l/fi;->h:Z

    return-void
.end method
