.class public abstract Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackFile;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil;
.source "CallBackUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/okhttp/CallBackUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "CallBackFile"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mtxny/ibms/okhttp/CallBackUtil<",
        "Ljava/io/File;",
        ">;"
    }
.end annotation


# instance fields
.field private final mDestFileDir:Ljava/lang/String;

.field private final mdestFileName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 197
    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil;-><init>()V

    .line 198
    iput-object p1, p0, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackFile;->mDestFileDir:Ljava/lang/String;

    .line 199
    iput-object p2, p0, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackFile;->mdestFileName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onParseResponse(Lokhttp3/Call;Lokhttp3/Response;)Ljava/io/File;
    .locals 17

    move-object/from16 v7, p0

    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 210
    :try_start_0
    invoke-virtual/range {p2 .. p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 211
    :try_start_1
    invoke-virtual/range {p2 .. p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/ResponseBody;->contentLength()J

    move-result-wide v10

    const-wide/16 v1, 0x0

    .line 215
    new-instance v3, Ljava/io/File;

    iget-object v4, v7, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackFile;->mDestFileDir:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 216
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_0

    .line 217
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 219
    :cond_0
    new-instance v12, Ljava/io/File;

    iget-object v4, v7, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackFile;->mdestFileName:Ljava/lang/String;

    invoke-direct {v12, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 220
    new-instance v13, Ljava/io/FileOutputStream;

    invoke-direct {v13, v12}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 221
    :goto_0
    :try_start_2
    invoke-virtual {v9, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1

    int-to-long v4, v3

    add-long v14, v1, v4

    const/4 v1, 0x0

    .line 223
    invoke-virtual {v13, v0, v1, v3}, Ljava/io/FileOutputStream;->write([BII)V

    .line 225
    sget-object v5, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackFile;->mMainHandler:Landroid/os/Handler;

    new-instance v6, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackFile$1;

    move-object v1, v6

    move-object/from16 v2, p0

    move-wide v3, v14

    move-object/from16 v16, v0

    move-object v8, v5

    move-object v0, v6

    move-wide v5, v10

    invoke-direct/range {v1 .. v6}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackFile$1;-><init>(Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackFile;JJ)V

    invoke-virtual {v8, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-wide v1, v14

    move-object/from16 v0, v16

    goto :goto_0

    .line 232
    :cond_1
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->flush()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 240
    :try_start_3
    invoke-virtual/range {p2 .. p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->close()V

    if-eqz v9, :cond_2

    .line 241
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    .line 245
    :catch_0
    :cond_2
    :try_start_4
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    return-object v12

    :catch_2
    move-exception v0

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object v8, v9

    goto :goto_1

    :catch_3
    move-exception v0

    goto :goto_2

    :catchall_1
    move-exception v0

    const/4 v8, 0x0

    :goto_1
    const/4 v13, 0x0

    goto :goto_5

    :catch_4
    move-exception v0

    const/4 v9, 0x0

    :goto_2
    const/4 v13, 0x0

    .line 237
    :goto_3
    :try_start_5
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 240
    :try_start_6
    invoke-virtual/range {p2 .. p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->close()V

    if-eqz v9, :cond_3

    .line 241
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_5

    goto :goto_4

    :catch_5
    nop

    :cond_3
    :goto_4
    if-eqz v13, :cond_4

    .line 245
    :try_start_7
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_6

    :catch_6
    :cond_4
    const/4 v1, 0x0

    return-object v1

    :catchall_2
    move-exception v0

    move-object v8, v9

    .line 240
    :goto_5
    :try_start_8
    invoke-virtual/range {p2 .. p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/ResponseBody;->close()V

    if-eqz v8, :cond_5

    .line 241
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_7

    goto :goto_6

    :catch_7
    nop

    :cond_5
    :goto_6
    if-eqz v13, :cond_6

    .line 245
    :try_start_9
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_8

    .line 249
    :catch_8
    :cond_6
    throw v0
.end method

.method public bridge synthetic onParseResponse(Lokhttp3/Call;Lokhttp3/Response;)Ljava/lang/Object;
    .locals 0

    .line 188
    invoke-virtual {p0, p1, p2}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackFile;->onParseResponse(Lokhttp3/Call;Lokhttp3/Response;)Ljava/io/File;

    move-result-object p1

    return-object p1
.end method
