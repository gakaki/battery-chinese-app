.class Lcom/mtxny/ibms/HomeBottomFragment1$14;
.super Ljava/lang/Object;
.source "HomeBottomFragment1.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment1;->getBanner()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment1;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment1;)V
    .locals 0

    .line 1521
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$14;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const-string v0, "http://tools.mtbms.com/btApkTools/banner.txt"

    .line 1526
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v2, 0x0

    .line 1532
    :try_start_0
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 1534
    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 1536
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    .line 1537
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1539
    :goto_0
    :try_start_1
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1540
    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1547
    :cond_0
    :try_start_2
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v2, v3

    goto/16 :goto_3

    :catch_0
    move-exception v0

    move-object v2, v3

    goto :goto_1

    :catchall_1
    move-exception v0

    goto/16 :goto_3

    :catch_1
    move-exception v0

    .line 1543
    :goto_1
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v2, :cond_1

    .line 1547
    :try_start_4
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    .line 1550
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1554
    :cond_1
    :goto_2
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, ";"

    .line 1555
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1556
    array-length v1, v0

    const/4 v2, 0x3

    if-ne v1, v2, :cond_3

    .line 1557
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$14;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    const/4 v2, 0x0

    aget-object v3, v0, v2

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    aget-object v3, v3, v5

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    iput v3, v1, Lcom/mtxny/ibms/HomeBottomFragment1;->bannerId:I

    .line 1558
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$14;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    aget-object v3, v0, v5

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    aget-object v3, v3, v5

    invoke-static {v3}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, v1, Lcom/mtxny/ibms/HomeBottomFragment1;->bannerShow:Z

    .line 1559
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$14;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    const/4 v3, 0x2

    aget-object v6, v0, v3

    aget-object v0, v0, v3

    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    add-int/2addr v0, v5

    invoke-virtual {v6, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/mtxny/ibms/HomeBottomFragment1;->bannerText:Ljava/lang/String;

    const-string v0, "banner"

    .line 1561
    invoke-static {v0, v2}, Lcom/mtxny/ibms/util/PreferenceUtil;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 1563
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "-----bannerCnf="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1564
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "-----bannerId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/mtxny/ibms/HomeBottomFragment1$14;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget v3, v3, Lcom/mtxny/ibms/HomeBottomFragment1;->bannerId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "---"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/mtxny/ibms/HomeBottomFragment1$14;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-boolean v4, v4, Lcom/mtxny/ibms/HomeBottomFragment1;->bannerShow:Z

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/mtxny/ibms/HomeBottomFragment1$14;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object v3, v3, Lcom/mtxny/ibms/HomeBottomFragment1;->bannerText:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1566
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1$14;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget v0, v0, Lcom/mtxny/ibms/HomeBottomFragment1;->bannerId:I

    if-ne v0, v1, :cond_2

    return-void

    .line 1569
    :cond_2
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1$14;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-boolean v0, v0, Lcom/mtxny/ibms/HomeBottomFragment1;->bannerShow:Z

    if-eqz v0, :cond_3

    .line 1570
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1571
    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment1$14$1;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottomFragment1$14$1;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1$14;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_3
    return-void

    :goto_3
    if-eqz v2, :cond_4

    .line 1547
    :try_start_5
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_4

    :catch_3
    move-exception v1

    .line 1550
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 1552
    :cond_4
    :goto_4
    throw v0
.end method
