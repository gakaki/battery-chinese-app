.class Lcom/taobao/sophix/b/a/a/b$1;
.super Ljava/lang/Object;
.source "Sophix"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/sophix/b/a/a/b;->a(Ljava/io/File;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/io/File;

.field final synthetic b:Lcom/taobao/sophix/b/a/a/b;


# direct methods
.method constructor <init>(Lcom/taobao/sophix/b/a/a/b;Ljava/io/File;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lcom/taobao/sophix/b/a/a/b$1;->b:Lcom/taobao/sophix/b/a/a/b;

    iput-object p2, p0, Lcom/taobao/sophix/b/a/a/b$1;->a:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    const-string v0, "patch"

    const-string v1, "ColdDexManager"

    const-string v2, "182"

    const/4 v3, 0x0

    .line 114
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 115
    iget-object v6, p0, Lcom/taobao/sophix/b/a/a/b$1;->b:Lcom/taobao/sophix/b/a/a/b;

    iget-object v7, p0, Lcom/taobao/sophix/b/a/a/b$1;->a:Ljava/io/File;

    invoke-static {v6, v7}, Lcom/taobao/sophix/b/a/a/b;->a(Lcom/taobao/sophix/b/a/a/b;Ljava/io/File;)V

    const-wide/16 v6, 0x0

    .line 118
    iget-object v8, p0, Lcom/taobao/sophix/b/a/a/b$1;->a:Ljava/io/File;

    invoke-virtual {v8}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v8

    array-length v9, v8

    const/4 v10, 0x0

    :goto_0
    if-ge v10, v9, :cond_2

    aget-object v11, v8, v10

    .line 119
    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    const-string v13, ".dex"

    invoke-virtual {v12, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_0

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    const-string v13, "sophix-merged.zip"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1

    .line 120
    :cond_0
    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v11

    add-long/2addr v6, v11

    :cond_1
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 123
    :cond_2
    iget-object v8, p0, Lcom/taobao/sophix/b/a/a/b$1;->b:Lcom/taobao/sophix/b/a/a/b;

    invoke-static {v8}, Lcom/taobao/sophix/b/a/a/b;->a(Lcom/taobao/sophix/b/a/a/b;)Lcom/taobao/sophix/c/c;

    move-result-object v8

    invoke-virtual {v8}, Lcom/taobao/sophix/c/c;->a()V

    .line 124
    iget-object v8, p0, Lcom/taobao/sophix/b/a/a/b$1;->b:Lcom/taobao/sophix/b/a/a/b;

    invoke-static {v8}, Lcom/taobao/sophix/b/a/a/b;->a(Lcom/taobao/sophix/b/a/a/b;)Lcom/taobao/sophix/c/c;

    move-result-object v8

    iput-wide v6, v8, Lcom/taobao/sophix/c/c;->g:J

    .line 125
    iget-object v6, p0, Lcom/taobao/sophix/b/a/a/b$1;->b:Lcom/taobao/sophix/b/a/a/b;

    invoke-static {v6}, Lcom/taobao/sophix/b/a/a/b;->a(Lcom/taobao/sophix/b/a/a/b;)Lcom/taobao/sophix/c/c;

    move-result-object v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v4

    iput-wide v7, v6, Lcom/taobao/sophix/c/c;->e:J

    .line 126
    iget-object v4, p0, Lcom/taobao/sophix/b/a/a/b$1;->b:Lcom/taobao/sophix/b/a/a/b;

    invoke-static {v4}, Lcom/taobao/sophix/b/a/a/b;->a(Lcom/taobao/sophix/b/a/a/b;)Lcom/taobao/sophix/c/c;

    move-result-object v4

    const-string v5, "181"

    iput-object v5, v4, Lcom/taobao/sophix/c/c;->c:Ljava/lang/String;

    .line 127
    iget-object v4, p0, Lcom/taobao/sophix/b/a/a/b$1;->b:Lcom/taobao/sophix/b/a/a/b;

    invoke-static {v4}, Lcom/taobao/sophix/b/a/a/b;->a(Lcom/taobao/sophix/b/a/a/b;)Lcom/taobao/sophix/c/c;

    move-result-object v4

    invoke-static {v4}, Lcom/taobao/sophix/c/b;->a(Lcom/taobao/sophix/c/c;)V

    .line 129
    invoke-static {}, Lcom/taobao/sophix/b/a/a/b;->d()Lcom/taobao/sophix/listener/PatchLoadStatusListener;

    move-result-object v4

    const/16 v5, 0x64

    const-string v6, "preload success"

    iget-object v7, p0, Lcom/taobao/sophix/b/a/a/b$1;->b:Lcom/taobao/sophix/b/a/a/b;

    invoke-static {v7}, Lcom/taobao/sophix/b/a/a/b;->a(Lcom/taobao/sophix/b/a/a/b;)Lcom/taobao/sophix/c/c;

    move-result-object v7

    iget v7, v7, Lcom/taobao/sophix/c/c;->d:I

    invoke-interface {v4, v3, v5, v6, v7}, Lcom/taobao/sophix/listener/PatchLoadStatusListener;->onLoad(IILjava/lang/String;I)V

    .line 130
    invoke-static {}, Lcom/taobao/sophix/b/a/a/b;->d()Lcom/taobao/sophix/listener/PatchLoadStatusListener;

    move-result-object v4

    const/16 v5, 0xc

    const-string v6, "relaunch app"

    iget-object v7, p0, Lcom/taobao/sophix/b/a/a/b$1;->b:Lcom/taobao/sophix/b/a/a/b;

    invoke-static {v7}, Lcom/taobao/sophix/b/a/a/b;->a(Lcom/taobao/sophix/b/a/a/b;)Lcom/taobao/sophix/c/c;

    move-result-object v7

    iget v7, v7, Lcom/taobao/sophix/c/c;->d:I

    invoke-interface {v4, v3, v5, v6, v7}, Lcom/taobao/sophix/listener/PatchLoadStatusListener;->onLoad(IILjava/lang/String;I)V
    :try_end_0
    .catch Lcom/taobao/sophix/a/b; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_1

    :catchall_0
    move-exception v4

    .line 140
    iget-object v5, p0, Lcom/taobao/sophix/b/a/a/b$1;->b:Lcom/taobao/sophix/b/a/a/b;

    invoke-static {v5}, Lcom/taobao/sophix/b/a/a/b;->a(Lcom/taobao/sophix/b/a/a/b;)Lcom/taobao/sophix/c/c;

    move-result-object v5

    invoke-virtual {v5}, Lcom/taobao/sophix/c/c;->a()V

    .line 141
    iget-object v5, p0, Lcom/taobao/sophix/b/a/a/b$1;->b:Lcom/taobao/sophix/b/a/a/b;

    invoke-static {v5}, Lcom/taobao/sophix/b/a/a/b;->a(Lcom/taobao/sophix/b/a/a/b;)Lcom/taobao/sophix/c/c;

    move-result-object v5

    iput-object v2, v5, Lcom/taobao/sophix/c/c;->c:Ljava/lang/String;

    .line 142
    iget-object v2, p0, Lcom/taobao/sophix/b/a/a/b$1;->b:Lcom/taobao/sophix/b/a/a/b;

    invoke-static {v2}, Lcom/taobao/sophix/b/a/a/b;->a(Lcom/taobao/sophix/b/a/a/b;)Lcom/taobao/sophix/c/c;

    move-result-object v2

    const/16 v5, 0x65

    iput v5, v2, Lcom/taobao/sophix/c/c;->i:I

    .line 143
    iget-object v2, p0, Lcom/taobao/sophix/b/a/a/b$1;->b:Lcom/taobao/sophix/b/a/a/b;

    invoke-static {v2}, Lcom/taobao/sophix/b/a/a/b;->a(Lcom/taobao/sophix/b/a/a/b;)Lcom/taobao/sophix/c/c;

    move-result-object v2

    invoke-static {v2}, Lcom/taobao/sophix/c/b;->a(Lcom/taobao/sophix/c/c;)V

    new-array v2, v3, [Ljava/lang/Object;

    .line 145
    invoke-static {v1, v0, v4, v2}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    .line 146
    invoke-static {}, Lcom/taobao/sophix/b/a/a/b;->d()Lcom/taobao/sophix/listener/PatchLoadStatusListener;

    move-result-object v0

    invoke-virtual {v4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/taobao/sophix/b/a/a/b$1;->b:Lcom/taobao/sophix/b/a/a/b;

    invoke-static {v2}, Lcom/taobao/sophix/b/a/a/b;->a(Lcom/taobao/sophix/b/a/a/b;)Lcom/taobao/sophix/c/c;

    move-result-object v2

    iget v2, v2, Lcom/taobao/sophix/c/c;->d:I

    invoke-interface {v0, v3, v5, v1, v2}, Lcom/taobao/sophix/listener/PatchLoadStatusListener;->onLoad(IILjava/lang/String;I)V

    goto :goto_1

    :catch_0
    move-exception v4

    .line 132
    iget-object v5, p0, Lcom/taobao/sophix/b/a/a/b$1;->b:Lcom/taobao/sophix/b/a/a/b;

    invoke-static {v5}, Lcom/taobao/sophix/b/a/a/b;->a(Lcom/taobao/sophix/b/a/a/b;)Lcom/taobao/sophix/c/c;

    move-result-object v5

    invoke-virtual {v5}, Lcom/taobao/sophix/c/c;->a()V

    .line 133
    iget-object v5, p0, Lcom/taobao/sophix/b/a/a/b$1;->b:Lcom/taobao/sophix/b/a/a/b;

    invoke-static {v5}, Lcom/taobao/sophix/b/a/a/b;->a(Lcom/taobao/sophix/b/a/a/b;)Lcom/taobao/sophix/c/c;

    move-result-object v5

    iput-object v2, v5, Lcom/taobao/sophix/c/c;->c:Ljava/lang/String;

    .line 134
    iget-object v2, p0, Lcom/taobao/sophix/b/a/a/b$1;->b:Lcom/taobao/sophix/b/a/a/b;

    invoke-static {v2}, Lcom/taobao/sophix/b/a/a/b;->a(Lcom/taobao/sophix/b/a/a/b;)Lcom/taobao/sophix/c/c;

    move-result-object v2

    invoke-virtual {v4}, Lcom/taobao/sophix/a/b;->a()I

    move-result v5

    iput v5, v2, Lcom/taobao/sophix/c/c;->i:I

    .line 135
    iget-object v2, p0, Lcom/taobao/sophix/b/a/a/b$1;->b:Lcom/taobao/sophix/b/a/a/b;

    invoke-static {v2}, Lcom/taobao/sophix/b/a/a/b;->a(Lcom/taobao/sophix/b/a/a/b;)Lcom/taobao/sophix/c/c;

    move-result-object v2

    invoke-static {v2}, Lcom/taobao/sophix/c/b;->a(Lcom/taobao/sophix/c/c;)V

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    const-string v5, "code"

    aput-object v5, v2, v3

    .line 137
    invoke-virtual {v4}, Lcom/taobao/sophix/a/b;->a()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x1

    aput-object v5, v2, v6

    const/4 v5, 0x2

    const-string v6, "msg"

    aput-object v6, v2, v5

    const/4 v5, 0x3

    invoke-virtual {v4}, Lcom/taobao/sophix/a/b;->getMessage()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v2, v5

    invoke-static {v1, v0, v4, v2}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    .line 138
    invoke-static {}, Lcom/taobao/sophix/b/a/a/b;->d()Lcom/taobao/sophix/listener/PatchLoadStatusListener;

    move-result-object v0

    invoke-virtual {v4}, Lcom/taobao/sophix/a/b;->a()I

    move-result v1

    invoke-virtual {v4}, Lcom/taobao/sophix/a/b;->getMessage()Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lcom/taobao/sophix/b/a/a/b$1;->b:Lcom/taobao/sophix/b/a/a/b;

    invoke-static {v4}, Lcom/taobao/sophix/b/a/a/b;->a(Lcom/taobao/sophix/b/a/a/b;)Lcom/taobao/sophix/c/c;

    move-result-object v4

    iget v4, v4, Lcom/taobao/sophix/c/c;->d:I

    invoke-interface {v0, v3, v1, v2, v4}, Lcom/taobao/sophix/listener/PatchLoadStatusListener;->onLoad(IILjava/lang/String;I)V

    :goto_1
    return-void
.end method
