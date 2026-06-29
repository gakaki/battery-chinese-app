.class Lcom/ali/telescope/internal/plugins/memleak/b$1;
.super Ljava/lang/Object;
.source "MemoryLeakPlugin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/memleak/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ali/telescope/internal/plugins/memleak/b;


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/plugins/memleak/b;)V
    .locals 0

    .line 159
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/memleak/b$1;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 163
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b$1;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/memleak/b;->a(Lcom/ali/telescope/internal/plugins/memleak/b;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    .line 166
    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    new-instance v3, Ljava/io/FileInputStream;

    iget-object v4, p0, Lcom/ali/telescope/internal/plugins/memleak/b$1;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v4}, Lcom/ali/telescope/internal/plugins/memleak/b;->a(Lcom/ali/telescope/internal/plugins/memleak/b;)Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 168
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    .line 170
    :cond_0
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    const-string v4, "*start"

    .line 171
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 v3, 0x0

    .line 172
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_0

    :cond_1
    const-string v4, "*end"

    .line 173
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 175
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 176
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "InputMethodManager"

    .line 177
    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 178
    new-instance v3, Lcom/ali/telescope/internal/plugins/memleak/a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v4, v5, v2, v6}, Lcom/ali/telescope/internal/plugins/memleak/a;-><init>(JLjava/lang/String;Ljava/lang/String;)V

    .line 179
    iget-object v4, p0, Lcom/ali/telescope/internal/plugins/memleak/b$1;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v4}, Lcom/ali/telescope/internal/plugins/memleak/b;->a(Lcom/ali/telescope/internal/plugins/memleak/b;)Lcom/ali/telescope/base/plugin/ITelescopeContext;

    move-result-object v4

    invoke-interface {v4}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->getBeanReport()Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object v4

    invoke-interface {v4, v3}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    goto :goto_0

    .line 184
    :cond_2
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v2, v3

    goto :goto_0

    .line 193
    :cond_3
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    goto :goto_2

    :catch_1
    move-exception v0

    goto :goto_1

    :catchall_0
    move-exception v1

    move-object v7, v1

    move-object v1, v0

    move-object v0, v7

    goto :goto_4

    :catch_2
    move-exception v1

    move-object v7, v1

    move-object v1, v0

    move-object v0, v7

    .line 189
    :goto_1
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v1, :cond_4

    .line 193
    :try_start_4
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_3

    :catch_3
    move-exception v0

    .line 195
    :goto_2
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 198
    :cond_4
    :goto_3
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b$1;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/memleak/b;->a(Lcom/ali/telescope/internal/plugins/memleak/b;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    goto :goto_6

    :catchall_1
    move-exception v0

    :goto_4
    if-eqz v1, :cond_5

    .line 193
    :try_start_5
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4

    goto :goto_5

    :catch_4
    move-exception v1

    .line 195
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 198
    :cond_5
    :goto_5
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/memleak/b$1;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/memleak/b;->a(Lcom/ali/telescope/internal/plugins/memleak/b;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    throw v0

    :cond_6
    :goto_6
    return-void
.end method
