.class public Lcom/mtxny/ibms/okhttp/OkhttpUtil;
.super Ljava/lang/Object;
.source "OkhttpUtil.java"


# static fields
.field public static final FILE_TYPE_AUDIO:Ljava/lang/String; = "audio/*"

.field public static final FILE_TYPE_FILE:Ljava/lang/String; = "file/*"

.field public static final FILE_TYPE_IMAGE:Ljava/lang/String; = "image/*"

.field public static final FILE_TYPE_VIDEO:Ljava/lang/String; = "video/*"

.field public static final METHOD_DELETE:Ljava/lang/String; = "DELETE"

.field public static final METHOD_GET:Ljava/lang/String; = "GET"

.field public static final METHOD_POST:Ljava/lang/String; = "POST"

.field public static final METHOD_PUT:Ljava/lang/String; = "PUT"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static okHttpDelete(Ljava/lang/String;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 1

    const/4 v0, 0x0

    .line 121
    invoke-static {p0, v0, p1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpDelete(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method public static okHttpDelete(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 131
    invoke-static {p0, p1, v0, p2}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpDelete(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method public static okHttpDelete(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil;",
            ")V"
        }
    .end annotation

    .line 142
    new-instance v6, Lcom/mtxny/ibms/okhttp/RequestUtil;

    const-string v1, "DELETE"

    move-object v0, v6

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/mtxny/ibms/okhttp/RequestUtil;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    invoke-virtual {v6}, Lcom/mtxny/ibms/okhttp/RequestUtil;->execute()V

    return-void
.end method

.method public static okHttpDownloadFile(Ljava/lang/String;Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackFile;)V
    .locals 1

    const/4 v0, 0x0

    .line 284
    invoke-static {p0, v0, p1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpDownloadFile(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackFile;)V

    return-void
.end method

.method public static okHttpDownloadFile(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackFile;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackFile;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 291
    invoke-static {p0, p1, v0, p2}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpGet(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method public static okHttpGet(Ljava/lang/String;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 1

    const/4 v0, 0x0

    .line 32
    invoke-static {p0, v0, v0, p1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpGet(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method public static okHttpGet(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 42
    invoke-static {p0, p1, v0, p2}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpGet(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method public static okHttpGet(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil;",
            ")V"
        }
    .end annotation

    .line 53
    new-instance v6, Lcom/mtxny/ibms/okhttp/RequestUtil;

    const-string v1, "GET"

    move-object v0, v6

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/mtxny/ibms/okhttp/RequestUtil;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    invoke-virtual {v6}, Lcom/mtxny/ibms/okhttp/RequestUtil;->execute()V

    return-void
.end method

.method public static okHttpGetBitmap(Ljava/lang/String;Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackBitmap;)V
    .locals 1

    const/4 v0, 0x0

    .line 297
    invoke-static {p0, v0, p1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpGetBitmap(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackBitmap;)V

    return-void
.end method

.method public static okHttpGetBitmap(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackBitmap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackBitmap;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 303
    invoke-static {p0, p1, v0, p2}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpGet(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method public static okHttpPost(Ljava/lang/String;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 1

    const/4 v0, 0x0

    .line 62
    invoke-static {p0, v0, p1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method public static okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil;",
            ")V"
        }
    .end annotation

    .line 72
    invoke-static {p1}, Lcom/mtxny/ibms/util/LogUtil;->showRequestParams(Ljava/util/Map;)V

    const/4 v0, 0x0

    .line 73
    invoke-static {p0, p1, v0, p2}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method public static okHttpPost(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil;",
            ")V"
        }
    .end annotation

    .line 84
    new-instance v6, Lcom/mtxny/ibms/okhttp/RequestUtil;

    const-string v1, "POST"

    move-object v0, v6

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/mtxny/ibms/okhttp/RequestUtil;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    invoke-virtual {v6}, Lcom/mtxny/ibms/okhttp/RequestUtil;->execute()V

    return-void
.end method

.method public static okHttpPostJson(Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 1

    const/4 v0, 0x0

    .line 152
    invoke-static {p0, p1, v0, p2}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPostJson(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method public static okHttpPostJson(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil;",
            ")V"
        }
    .end annotation

    .line 163
    new-instance v6, Lcom/mtxny/ibms/okhttp/RequestUtil;

    const-string v1, "POST"

    move-object v0, v6

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/mtxny/ibms/okhttp/RequestUtil;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    invoke-virtual {v6}, Lcom/mtxny/ibms/okhttp/RequestUtil;->execute()V

    return-void
.end method

.method public static okHttpPut(Ljava/lang/String;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 1

    const/4 v0, 0x0

    .line 92
    invoke-static {p0, v0, p1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPut(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method public static okHttpPut(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 102
    invoke-static {p0, p1, v0, p2}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPut(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method public static okHttpPut(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil;",
            ")V"
        }
    .end annotation

    .line 113
    new-instance v6, Lcom/mtxny/ibms/okhttp/RequestUtil;

    const-string v1, "PUT"

    move-object v0, v6

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/mtxny/ibms/okhttp/RequestUtil;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    invoke-virtual {v6}, Lcom/mtxny/ibms/okhttp/RequestUtil;->execute()V

    return-void
.end method

.method public static okHttpUploadFile(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 6

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    .line 175
    invoke-static/range {v0 .. v5}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpUploadFile(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method public static okHttpUploadFile(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil;",
            ")V"
        }
    .end annotation

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v6, p5

    .line 188
    invoke-static/range {v0 .. v6}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpUploadFile(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method public static okHttpUploadFile(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil;",
            ")V"
        }
    .end annotation

    .line 202
    new-instance v9, Lcom/mtxny/ibms/okhttp/RequestUtil;

    const-string v1, "POST"

    move-object v0, v9

    move-object v2, p0

    move-object v3, p4

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p5

    move-object/from16 v8, p6

    invoke-direct/range {v0 .. v8}, Lcom/mtxny/ibms/okhttp/RequestUtil;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    invoke-virtual {v9}, Lcom/mtxny/ibms/okhttp/RequestUtil;->execute()V

    return-void
.end method

.method public static okHttpUploadListFile(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil;",
            ")V"
        }
    .end annotation

    const/4 v1, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    .line 214
    invoke-static/range {v0 .. v5}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpUploadListFile(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method public static okHttpUploadListFile(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil;",
            ")V"
        }
    .end annotation

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v6, p5

    .line 227
    invoke-static/range {v0 .. v6}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpUploadListFile(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method public static okHttpUploadListFile(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil;",
            ")V"
        }
    .end annotation

    .line 241
    new-instance v9, Lcom/mtxny/ibms/okhttp/RequestUtil;

    const-string v1, "POST"

    move-object v0, v9

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    move-object/from16 v8, p6

    invoke-direct/range {v0 .. v8}, Lcom/mtxny/ibms/okhttp/RequestUtil;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    invoke-virtual {v9}, Lcom/mtxny/ibms/okhttp/RequestUtil;->execute()V

    return-void
.end method

.method public static okHttpUploadMapFile(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 252
    invoke-static {p0, p1, p2, v0, p3}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpUploadMapFile(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method public static okHttpUploadMapFile(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil;",
            ")V"
        }
    .end annotation

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    .line 264
    invoke-static/range {v0 .. v5}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpUploadMapFile(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method public static okHttpUploadMapFile(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil;",
            ")V"
        }
    .end annotation

    .line 277
    new-instance v8, Lcom/mtxny/ibms/okhttp/RequestUtil;

    const-string v1, "POST"

    move-object v0, v8

    move-object v2, p0

    move-object v3, p3

    move-object v4, p1

    move-object v5, p2

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/mtxny/ibms/okhttp/RequestUtil;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    invoke-virtual {v8}, Lcom/mtxny/ibms/okhttp/RequestUtil;->execute()V

    return-void
.end method
