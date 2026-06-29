.class public final Lcn/com/chinatelecom/account/api/c/b;
.super Lcn/com/chinatelecom/account/api/c/f;


# static fields
.field private static final b:Ljava/lang/String; = "b"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/com/chinatelecom/account/api/c/f;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/String;ILcn/com/chinatelecom/account/api/c/g;)Lcn/com/chinatelecom/account/api/c/h;
    .locals 11

    const-string v7, "-"

    const-string v0, " method : "

    const-string v1, " Http response code :"

    new-instance v8, Lcn/com/chinatelecom/account/api/c/h;

    invoke-direct {v8}, Lcn/com/chinatelecom/account/api/c/h;-><init>()V

    const v9, 0x13881

    const/4 v10, 0x0

    :try_start_0
    invoke-virtual/range {p0 .. p4}, Lcn/com/chinatelecom/account/api/c/b;->b(Ljava/lang/String;Ljava/lang/String;ILcn/com/chinatelecom/account/api/c/g;)Ljava/net/HttpURLConnection;

    move-result-object p1

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p2

    const/16 v2, 0xc8

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne p2, v2, :cond_3

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_9
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_8
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_7
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, p2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/net/UnknownHostException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :goto_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    iput v3, v8, Lcn/com/chinatelecom/account/api/c/h;->a:I

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v2, v8, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    iget-object v0, p4, Lcn/com/chinatelecom/account/api/c/g;->d:Ljava/lang/String;

    iget-object v2, v8, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    invoke-static {v0, v2, v10}, Lcn/com/chinatelecom/account/api/d/f;->a(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    :cond_1
    iget-object v0, p4, Lcn/com/chinatelecom/account/api/c/g;->d:Ljava/lang/String;

    iget-object v2, v8, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    invoke-static {v0, v2, v10}, Lcn/com/chinatelecom/account/api/d/f;->a(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    iget-object v0, p0, Lcn/com/chinatelecom/account/api/c/b;->a:Landroid/content/Context;

    invoke-static {v0, p1, v4}, Lcn/com/chinatelecom/account/api/d/a;->a(Landroid/content/Context;Ljava/net/HttpURLConnection;Z)Lcn/com/chinatelecom/account/api/c/d;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object v0, p1, Lcn/com/chinatelecom/account/api/c/d;->a:Ljava/lang/String;

    iput-object v0, v8, Lcn/com/chinatelecom/account/api/c/h;->c:Ljava/lang/String;

    iget-boolean v0, p1, Lcn/com/chinatelecom/account/api/c/d;->e:Z

    iput-boolean v0, v8, Lcn/com/chinatelecom/account/api/c/h;->d:Z

    iget-object v0, p4, Lcn/com/chinatelecom/account/api/c/g;->d:Ljava/lang/String;

    invoke-static {v0}, Lcn/com/chinatelecom/account/api/d/f;->a(Ljava/lang/String;)Lcn/com/chinatelecom/account/api/d/e;

    move-result-object v0

    iget-object p1, p1, Lcn/com/chinatelecom/account/api/c/d;->c:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcn/com/chinatelecom/account/api/d/e;->f(Ljava/lang/String;)Lcn/com/chinatelecom/account/api/d/e;

    move-result-object p1

    iget-object v0, p0, Lcn/com/chinatelecom/account/api/c/b;->a:Landroid/content/Context;

    invoke-static {v0}, Lcn/com/chinatelecom/account/api/d/g;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcn/com/chinatelecom/account/api/d/e;->b(Ljava/lang/String;)Lcn/com/chinatelecom/account/api/d/e;
    :try_end_2
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/net/UnknownHostException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_2
    move-object v10, v1

    goto/16 :goto_3

    :catchall_0
    move-exception v0

    move-object p1, v0

    goto :goto_1

    :catch_0
    move-exception v0

    move-object p1, v0

    move-object v10, v1

    goto/16 :goto_7

    :catch_1
    move-exception v0

    move-object p1, v0

    move-object v10, v1

    goto/16 :goto_9

    :catch_2
    move-exception v0

    move-object p1, v0

    move-object v10, v1

    goto/16 :goto_a

    :catchall_1
    move-exception v0

    move-object p1, v0

    move-object v1, v10

    :goto_1
    move-object v10, p2

    goto/16 :goto_6

    :catch_3
    move-exception v0

    move-object p1, v0

    goto/16 :goto_7

    :catch_4
    move-exception v0

    move-object p1, v0

    goto/16 :goto_9

    :catch_5
    move-exception v0

    move-object p1, v0

    goto/16 :goto_a

    :cond_3
    const/16 v2, 0x12e

    if-ne p2, v2, :cond_7

    :try_start_3
    iget p2, p4, Lcn/com/chinatelecom/account/api/c/g;->b:I

    const/16 v1, 0xa

    if-ge p2, v1, :cond_6

    iget p2, p4, Lcn/com/chinatelecom/account/api/c/g;->b:I

    add-int/2addr p2, v4

    iput p2, p4, Lcn/com/chinatelecom/account/api/c/g;->b:I

    iput-boolean v3, p4, Lcn/com/chinatelecom/account/api/c/g;->f:Z

    const-string p2, "Location"

    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1}, Lcn/com/chinatelecom/account/api/d/a;->a(Ljava/net/HttpURLConnection;)Lcn/com/chinatelecom/account/api/c/d;

    move-result-object p1

    iget-object p2, p4, Lcn/com/chinatelecom/account/api/c/g;->d:Ljava/lang/String;

    invoke-static {p2}, Lcn/com/chinatelecom/account/api/d/f;->a(Ljava/lang/String;)Lcn/com/chinatelecom/account/api/d/e;

    move-result-object p2

    iget-object v1, p1, Lcn/com/chinatelecom/account/api/c/d;->c:Ljava/lang/String;

    invoke-virtual {p2, v1}, Lcn/com/chinatelecom/account/api/d/e;->f(Ljava/lang/String;)Lcn/com/chinatelecom/account/api/d/e;

    move-result-object p2

    iget-object v1, p0, Lcn/com/chinatelecom/account/api/c/b;->a:Landroid/content/Context;

    invoke-static {v1}, Lcn/com/chinatelecom/account/api/d/g;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcn/com/chinatelecom/account/api/d/e;->b(Ljava/lang/String;)Lcn/com/chinatelecom/account/api/d/e;

    iget-object p2, p1, Lcn/com/chinatelecom/account/api/c/d;->d:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_4

    iget-object p1, p1, Lcn/com/chinatelecom/account/api/c/d;->d:Ljava/lang/String;

    const-string p2, "0"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    :cond_4
    const/4 v4, 0x0

    :cond_5
    sget-object p1, Lcn/com/chinatelecom/account/api/c/b;->b:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcn/com/chinatelecom/account/api/CtAuth;->info(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v5, p4

    invoke-virtual/range {v1 .. v6}, Lcn/com/chinatelecom/account/api/c/b;->a(Ljava/lang/String;Ljava/lang/String;ILcn/com/chinatelecom/account/api/c/g;Z)Lcn/com/chinatelecom/account/api/c/h;

    move-result-object p1

    return-object p1

    :cond_6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p2, Lcn/com/chinatelecom/account/api/d/j;->b:[B

    invoke-static {p2}, Lcn/com/chinatelecom/account/api/a/d;->a([B)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "-Redirect more than 10 times"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v9, p1}, Lcn/com/chinatelecom/account/api/d/j;->a(ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, v8, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    const-string p1, "Redirect more than 10 times"

    iget-object p2, p4, Lcn/com/chinatelecom/account/api/c/g;->d:Ljava/lang/String;

    iget-object v0, v8, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    invoke-static {p2, v0, p1}, Lcn/com/chinatelecom/account/api/d/f;->a(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    goto :goto_2

    :cond_7
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcn/com/chinatelecom/account/api/d/j;->c:[B

    invoke-static {v0}, Lcn/com/chinatelecom/account/api/a/d;->a([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p4, Lcn/com/chinatelecom/account/api/c/g;->c:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "-code : "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const v0, 0x13882

    invoke-static {v0, p1}, Lcn/com/chinatelecom/account/api/d/j;->a(ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, v8, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p4, Lcn/com/chinatelecom/account/api/c/g;->d:Ljava/lang/String;

    iget-object v0, v8, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    invoke-static {p2, v0, p1}, Lcn/com/chinatelecom/account/api/d/f;->a(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    sget-object p2, Lcn/com/chinatelecom/account/api/c/b;->b:Ljava/lang/String;

    invoke-static {p2, p1}, Lcn/com/chinatelecom/account/api/CtAuth;->info(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/net/SocketTimeoutException; {:try_start_3 .. :try_end_3} :catch_9
    .catch Ljava/net/UnknownHostException; {:try_start_3 .. :try_end_3} :catch_8
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_7
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :goto_2
    move-object p2, v10

    :goto_3
    if-eqz v10, :cond_8

    :try_start_4
    invoke-virtual {v10}, Ljava/io/BufferedReader;->close()V

    goto :goto_4

    :catch_6
    move-exception v0

    move-object p1, v0

    goto :goto_5

    :cond_8
    :goto_4
    if-eqz p2, :cond_d

    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_6

    return-object v8

    :goto_5
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_b

    :catchall_2
    move-exception v0

    move-object p1, v0

    move-object v1, v10

    :goto_6
    :try_start_5
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcn/com/chinatelecom/account/api/d/j;->b:[B

    invoke-static {v0}, Lcn/com/chinatelecom/account/api/a/d;->a([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p4, Lcn/com/chinatelecom/account/api/c/g;->c:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v9, p2}, Lcn/com/chinatelecom/account/api/d/j;->a(ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    iput-object p2, v8, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    sget-object p2, Lcn/com/chinatelecom/account/api/c/b;->b:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Throwable-"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p4, Lcn/com/chinatelecom/account/api/c/g;->c:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0, p1}, Lcn/com/chinatelecom/account/api/CtAuth;->warn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Throwable \uff1a"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p4, Lcn/com/chinatelecom/account/api/c/g;->d:Ljava/lang/String;

    iget-object v0, v8, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    invoke-static {p2, v0, p1}, Lcn/com/chinatelecom/account/api/d/f;->a(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    if-eqz v1, :cond_9

    :try_start_6
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    :cond_9
    if-eqz v10, :cond_d

    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_6

    goto/16 :goto_b

    :catchall_3
    move-exception v0

    move-object p1, v0

    goto/16 :goto_c

    :catch_7
    move-exception v0

    move-object p1, v0

    move-object p2, v10

    :goto_7
    :try_start_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcn/com/chinatelecom/account/api/d/j;->h:[B

    invoke-static {v1}, Lcn/com/chinatelecom/account/api/a/d;->a([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p4, Lcn/com/chinatelecom/account/api/c/g;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x13887

    invoke-static {v1, v0}, Lcn/com/chinatelecom/account/api/d/j;->a(ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, v8, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    sget-object v0, Lcn/com/chinatelecom/account/api/c/b;->b:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "IOException-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p4, Lcn/com/chinatelecom/account/api/c/g;->c:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcn/com/chinatelecom/account/api/CtAuth;->warn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "IOException \uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p4, Lcn/com/chinatelecom/account/api/c/g;->d:Ljava/lang/String;

    iget-object v1, v8, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    invoke-static {v0, v1, p1}, Lcn/com/chinatelecom/account/api/d/f;->a(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    if-eqz v10, :cond_a

    :try_start_8
    invoke-virtual {v10}, Ljava/io/BufferedReader;->close()V

    :cond_a
    if-eqz p2, :cond_d

    :goto_8
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_6

    goto/16 :goto_b

    :catch_8
    move-exception v0

    move-object p1, v0

    move-object p2, v10

    :goto_9
    :try_start_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcn/com/chinatelecom/account/api/d/j;->g:[B

    invoke-static {v1}, Lcn/com/chinatelecom/account/api/a/d;->a([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p4, Lcn/com/chinatelecom/account/api/c/g;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/net/UnknownHostException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x13886

    invoke-static {v1, v0}, Lcn/com/chinatelecom/account/api/d/j;->a(ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, v8, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    sget-object v0, Lcn/com/chinatelecom/account/api/c/b;->b:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "UnknownHostException-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p4, Lcn/com/chinatelecom/account/api/c/g;->c:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/net/UnknownHostException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcn/com/chinatelecom/account/api/CtAuth;->warn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UnknownHostException \uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/net/UnknownHostException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p4, Lcn/com/chinatelecom/account/api/c/g;->d:Ljava/lang/String;

    iget-object v1, v8, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    invoke-static {v0, v1, p1}, Lcn/com/chinatelecom/account/api/d/f;->a(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    if-eqz v10, :cond_b

    :try_start_a
    invoke-virtual {v10}, Ljava/io/BufferedReader;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_6

    :cond_b
    if-eqz p2, :cond_d

    goto :goto_8

    :catch_9
    move-exception v0

    move-object p1, v0

    move-object p2, v10

    :goto_a
    :try_start_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcn/com/chinatelecom/account/api/d/j;->f:[B

    invoke-static {v1}, Lcn/com/chinatelecom/account/api/a/d;->a([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p4, Lcn/com/chinatelecom/account/api/c/g;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/net/SocketTimeoutException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x13885

    invoke-static {v1, v0}, Lcn/com/chinatelecom/account/api/d/j;->a(ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, v8, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    sget-object v0, Lcn/com/chinatelecom/account/api/c/b;->b:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SocketTimeoutException-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p4, Lcn/com/chinatelecom/account/api/c/g;->c:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/net/SocketTimeoutException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcn/com/chinatelecom/account/api/CtAuth;->warn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SocketTimeoutException \uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/net/SocketTimeoutException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p4, Lcn/com/chinatelecom/account/api/c/g;->d:Ljava/lang/String;

    iget-object v1, v8, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    invoke-static {v0, v1, p1}, Lcn/com/chinatelecom/account/api/d/f;->a(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    if-eqz v10, :cond_c

    :try_start_c
    invoke-virtual {v10}, Ljava/io/BufferedReader;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_6

    :cond_c
    if-eqz p2, :cond_d

    goto/16 :goto_8

    :cond_d
    :goto_b
    return-object v8

    :catchall_4
    move-exception v0

    move-object p1, v0

    move-object v1, v10

    move-object v10, p2

    :goto_c
    if-eqz v1, :cond_e

    :try_start_d
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    goto :goto_d

    :catch_a
    move-exception v0

    move-object p2, v0

    goto :goto_e

    :cond_e
    :goto_d
    if-eqz v10, :cond_f

    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_a

    goto :goto_f

    :goto_e
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    :cond_f
    :goto_f
    throw p1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;ILcn/com/chinatelecom/account/api/c/g;Z)Lcn/com/chinatelecom/account/api/c/h;
    .locals 1

    invoke-virtual {p0, p1}, Lcn/com/chinatelecom/account/api/c/b;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual/range {p0 .. p5}, Lcn/com/chinatelecom/account/api/c/b;->b(Ljava/lang/String;Ljava/lang/String;ILcn/com/chinatelecom/account/api/c/g;Z)Lcn/com/chinatelecom/account/api/c/h;

    move-result-object p1

    return-object p1

    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcn/com/chinatelecom/account/api/c/b;->a(Ljava/lang/String;Ljava/lang/String;ILcn/com/chinatelecom/account/api/c/g;)Lcn/com/chinatelecom/account/api/c/h;

    move-result-object p1

    return-object p1
.end method

.method public b(Ljava/lang/String;Ljava/lang/String;ILcn/com/chinatelecom/account/api/c/g;Z)Lcn/com/chinatelecom/account/api/c/h;
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v5, p4

    const-string v7, "1"

    const-string v8, "2"

    const-string v9, "-"

    const-string v0, "method : "

    const-string v2, "response code \uff1a"

    new-instance v10, Lcn/com/chinatelecom/account/api/c/h;

    invoke-direct {v10}, Lcn/com/chinatelecom/account/api/c/h;-><init>()V

    const/4 v14, 0x0

    :try_start_0
    iget-object v3, v1, Lcn/com/chinatelecom/account/api/c/b;->a:Landroid/content/Context;

    invoke-static {v3}, Lcn/com/chinatelecom/account/api/d/g;->c(Landroid/content/Context;)Z

    move-result v3

    iget-boolean v4, v5, Lcn/com/chinatelecom/account/api/c/g;->f:Z

    iget-object v6, v5, Lcn/com/chinatelecom/account/api/c/g;->g:Ljava/lang/String;

    invoke-virtual {v1, v4, v6}, Lcn/com/chinatelecom/account/api/c/b;->a(ZLjava/lang/String;)Z

    move-result v15
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_13
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_11
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_10
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    if-eqz v15, :cond_0

    :try_start_1
    iget-object v4, v5, Lcn/com/chinatelecom/account/api/c/g;->h:Ljava/lang/String;

    iget-object v6, v5, Lcn/com/chinatelecom/account/api/c/g;->g:Ljava/lang/String;
    :try_end_1
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/net/UnknownHostException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object/from16 v11, p1

    :try_start_2
    invoke-virtual {v11, v4, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4
    :try_end_2
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/net/UnknownHostException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v11, v4

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catchall_0
    move-exception v0

    const/4 v13, 0x0

    const/4 v14, 0x0

    goto/16 :goto_f

    :catch_1
    move-exception v0

    const/4 v13, 0x0

    const/4 v14, 0x0

    goto/16 :goto_11

    :catch_2
    move-exception v0

    move-object/from16 v11, p1

    :goto_0
    const/4 v13, 0x0

    const/4 v14, 0x0

    goto/16 :goto_12

    :catch_3
    move-exception v0

    const/4 v13, 0x0

    const/4 v14, 0x0

    goto/16 :goto_18

    :cond_0
    move-object/from16 v11, p1

    :goto_1
    :try_start_3
    iget v4, v5, Lcn/com/chinatelecom/account/api/c/g;->b:I
    :try_end_3
    .catch Ljava/net/SocketTimeoutException; {:try_start_3 .. :try_end_3} :catch_f
    .catch Ljava/net/UnknownHostException; {:try_start_3 .. :try_end_3} :catch_e
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_d
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    if-lez v4, :cond_1

    if-nez v3, :cond_1

    :try_start_4
    invoke-virtual {v1}, Lcn/com/chinatelecom/account/api/c/b;->a()Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, v1, Lcn/com/chinatelecom/account/api/c/b;->a:Landroid/content/Context;

    invoke-static {v3, v11}, Lcn/com/chinatelecom/account/api/c/b;->a(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/net/UnknownHostException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :cond_1
    move-object/from16 v3, p2

    move/from16 v4, p3

    :try_start_5
    invoke-virtual {v1, v11, v3, v4, v5}, Lcn/com/chinatelecom/account/api/c/b;->c(Ljava/lang/String;Ljava/lang/String;ILcn/com/chinatelecom/account/api/c/g;)Ljavax/net/ssl/HttpsURLConnection;

    move-result-object v3

    invoke-virtual {v3}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result v4

    const/16 v6, 0xc8

    const-wide/16 v12, 0x0

    if-ne v4, v6, :cond_9

    invoke-virtual {v3}, Ljavax/net/ssl/HttpsURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2
    :try_end_5
    .catch Ljava/net/SocketTimeoutException; {:try_start_5 .. :try_end_5} :catch_f
    .catch Ljava/net/UnknownHostException; {:try_start_5 .. :try_end_5} :catch_e
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_d
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    :try_start_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v4, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/InputStreamReader;

    invoke-direct {v6, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v4, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_6
    .catch Ljava/net/SocketTimeoutException; {:try_start_6 .. :try_end_6} :catch_9
    .catch Ljava/net/UnknownHostException; {:try_start_6 .. :try_end_6} :catch_8
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_7
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :goto_2
    :try_start_7
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_2

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\n"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_2
    iput v14, v10, Lcn/com/chinatelecom/account/api/c/h;->a:I

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_3

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v6, v10, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    iget-object v0, v5, Lcn/com/chinatelecom/account/api/c/g;->d:Ljava/lang/String;

    iget-object v6, v10, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    const/4 v14, 0x0

    invoke-static {v0, v6, v14}, Lcn/com/chinatelecom/account/api/d/f;->a(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    :cond_3
    iget-object v0, v1, Lcn/com/chinatelecom/account/api/c/b;->a:Landroid/content/Context;

    const/4 v6, 0x1

    invoke-static {v0, v3, v6}, Lcn/com/chinatelecom/account/api/d/a;->a(Landroid/content/Context;Ljava/net/HttpURLConnection;Z)Lcn/com/chinatelecom/account/api/c/d;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v3, v0, Lcn/com/chinatelecom/account/api/c/d;->a:Ljava/lang/String;

    iput-object v3, v10, Lcn/com/chinatelecom/account/api/c/h;->c:Ljava/lang/String;

    iget-object v3, v5, Lcn/com/chinatelecom/account/api/c/g;->d:Ljava/lang/String;

    invoke-static {v3}, Lcn/com/chinatelecom/account/api/d/f;->a(Ljava/lang/String;)Lcn/com/chinatelecom/account/api/d/e;

    move-result-object v3

    iget-object v6, v0, Lcn/com/chinatelecom/account/api/c/d;->c:Ljava/lang/String;

    invoke-virtual {v3, v6}, Lcn/com/chinatelecom/account/api/d/e;->f(Ljava/lang/String;)Lcn/com/chinatelecom/account/api/d/e;

    :cond_4
    iget-boolean v0, v0, Lcn/com/chinatelecom/account/api/c/d;->e:Z

    if-eqz v0, :cond_6

    if-eqz p5, :cond_6

    sget-object v0, Lcn/com/chinatelecom/account/api/d/b;->g:[B

    invoke-static {v0}, Lcn/com/chinatelecom/account/api/a/d;->a([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    iput-object v7, v10, Lcn/com/chinatelecom/account/api/c/h;->e:Ljava/lang/String;

    goto :goto_3

    :cond_5
    iput-object v8, v10, Lcn/com/chinatelecom/account/api/c/h;->e:Ljava/lang/String;

    :goto_3
    const/4 v6, 0x1

    iput-boolean v6, v10, Lcn/com/chinatelecom/account/api/c/h;->d:Z

    :cond_6
    if-nez p5, :cond_8

    sget-object v0, Lcn/com/chinatelecom/account/api/d/b;->f:[B

    invoke-static {v0}, Lcn/com/chinatelecom/account/api/a/d;->a([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, v1, Lcn/com/chinatelecom/account/api/c/b;->a:Landroid/content/Context;

    :goto_4
    invoke-static {v0, v12, v13}, Lcn/com/chinatelecom/account/api/d/g;->a(Landroid/content/Context;J)V

    goto :goto_5

    :cond_7
    iget-object v0, v1, Lcn/com/chinatelecom/account/api/c/b;->a:Landroid/content/Context;

    invoke-static {v0, v8}, Lcn/com/chinatelecom/account/api/d/g;->a(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v0, v1, Lcn/com/chinatelecom/account/api/c/b;->a:Landroid/content/Context;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12
    :try_end_7
    .catch Ljava/net/SocketTimeoutException; {:try_start_7 .. :try_end_7} :catch_6
    .catch Ljava/net/UnknownHostException; {:try_start_7 .. :try_end_7} :catch_5
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_4
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_4

    :cond_8
    :goto_5
    move-object v14, v2

    move-object v13, v4

    goto/16 :goto_a

    :catchall_1
    move-exception v0

    move-object v14, v2

    move-object v13, v4

    goto/16 :goto_f

    :catch_4
    move-exception v0

    move-object v14, v2

    move-object v13, v4

    goto/16 :goto_11

    :catch_5
    move-exception v0

    move-object v13, v2

    move-object v14, v4

    goto/16 :goto_12

    :catch_6
    move-exception v0

    move-object v14, v2

    move-object v13, v4

    goto/16 :goto_18

    :catchall_2
    move-exception v0

    const/4 v14, 0x0

    move-object v13, v14

    move-object v14, v2

    goto/16 :goto_f

    :catch_7
    move-exception v0

    const/4 v14, 0x0

    move-object v13, v14

    move-object v14, v2

    goto/16 :goto_11

    :catch_8
    move-exception v0

    const/4 v14, 0x0

    move-object v13, v2

    goto/16 :goto_12

    :catch_9
    move-exception v0

    const/4 v14, 0x0

    move-object v13, v14

    move-object v14, v2

    goto/16 :goto_18

    :cond_9
    const/4 v14, 0x0

    const/16 v6, 0x12e

    if-ne v4, v6, :cond_d

    :try_start_8
    iget v2, v5, Lcn/com/chinatelecom/account/api/c/g;->b:I

    const/16 v4, 0xa

    if-ge v2, v4, :cond_c

    iget v2, v5, Lcn/com/chinatelecom/account/api/c/g;->b:I

    const/16 v16, 0x1

    add-int/lit8 v2, v2, 0x1

    iput v2, v5, Lcn/com/chinatelecom/account/api/c/g;->b:I

    const/4 v2, 0x0

    iput-boolean v2, v5, Lcn/com/chinatelecom/account/api/c/g;->f:Z

    const-string v2, "Location"

    invoke-virtual {v3, v2}, Ljavax/net/ssl/HttpsURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3}, Lcn/com/chinatelecom/account/api/d/a;->a(Ljava/net/HttpURLConnection;)Lcn/com/chinatelecom/account/api/c/d;

    move-result-object v3

    iget-object v4, v5, Lcn/com/chinatelecom/account/api/c/g;->d:Ljava/lang/String;

    invoke-static {v4}, Lcn/com/chinatelecom/account/api/d/f;->a(Ljava/lang/String;)Lcn/com/chinatelecom/account/api/d/e;

    move-result-object v4

    iget-object v6, v3, Lcn/com/chinatelecom/account/api/c/d;->c:Ljava/lang/String;

    invoke-virtual {v4, v6}, Lcn/com/chinatelecom/account/api/d/e;->f(Ljava/lang/String;)Lcn/com/chinatelecom/account/api/d/e;

    move-result-object v4

    iget-object v6, v1, Lcn/com/chinatelecom/account/api/c/b;->a:Landroid/content/Context;

    invoke-static {v6}, Lcn/com/chinatelecom/account/api/d/g;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcn/com/chinatelecom/account/api/d/e;->b(Ljava/lang/String;)Lcn/com/chinatelecom/account/api/d/e;

    iget-object v4, v3, Lcn/com/chinatelecom/account/api/c/d;->d:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_b

    iget-object v3, v3, Lcn/com/chinatelecom/account/api/c/d;->d:Ljava/lang/String;

    const-string v4, "0"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    goto :goto_6

    :cond_a
    const/4 v4, 0x1

    goto :goto_7

    :cond_b
    :goto_6
    const/4 v4, 0x0

    :goto_7
    sget-object v3, Lcn/com/chinatelecom/account/api/c/b;->b:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcn/com/chinatelecom/account/api/CtAuth;->info(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Lcn/com/chinatelecom/account/api/c/b;->a(Ljava/lang/String;Ljava/lang/String;ILcn/com/chinatelecom/account/api/c/g;Z)Lcn/com/chinatelecom/account/api/c/h;

    move-result-object v0

    return-object v0

    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcn/com/chinatelecom/account/api/d/j;->b:[B

    invoke-static {v2}, Lcn/com/chinatelecom/account/api/a/d;->a([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "-Redirect more than 10 times"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v2, 0x13881

    invoke-static {v2, v0}, Lcn/com/chinatelecom/account/api/d/j;->a(ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, v10, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    const-string v0, "Redirect more than 10 times"

    iget-object v2, v5, Lcn/com/chinatelecom/account/api/c/g;->d:Ljava/lang/String;

    iget-object v3, v10, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    invoke-static {v2, v3, v0}, Lcn/com/chinatelecom/account/api/d/f;->a(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    goto :goto_9

    :catchall_3
    move-exception v0

    goto/16 :goto_b

    :catch_a
    move-exception v0

    goto/16 :goto_c

    :catch_b
    move-exception v0

    goto/16 :goto_d

    :catch_c
    move-exception v0

    goto/16 :goto_e

    :cond_d
    if-nez p5, :cond_e

    iget-object v0, v1, Lcn/com/chinatelecom/account/api/c/b;->a:Landroid/content/Context;

    invoke-static {v0, v12, v13}, Lcn/com/chinatelecom/account/api/d/g;->a(Landroid/content/Context;J)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcn/com/chinatelecom/account/api/d/j;->c:[B

    invoke-static {v3}, Lcn/com/chinatelecom/account/api/a/d;->a([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v5, Lcn/com/chinatelecom/account/api/c/g;->c:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "-code : "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v3, 0x13882

    invoke-static {v3, v0}, Lcn/com/chinatelecom/account/api/d/j;->a(ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, v10, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, v5, Lcn/com/chinatelecom/account/api/c/g;->d:Ljava/lang/String;

    iget-object v3, v10, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    invoke-static {v2, v3, v0}, Lcn/com/chinatelecom/account/api/d/f;->a(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    sget-object v2, Lcn/com/chinatelecom/account/api/c/b;->b:Ljava/lang/String;

    invoke-static {v2, v0}, Lcn/com/chinatelecom/account/api/CtAuth;->info(Ljava/lang/String;Ljava/lang/String;)V

    return-object v10

    :cond_e
    sget-object v0, Lcn/com/chinatelecom/account/api/d/b;->g:[B

    invoke-static {v0}, Lcn/com/chinatelecom/account/api/a/d;->a([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    iput-object v7, v10, Lcn/com/chinatelecom/account/api/c/h;->e:Ljava/lang/String;

    goto :goto_8

    :cond_f
    iput-object v8, v10, Lcn/com/chinatelecom/account/api/c/h;->e:Ljava/lang/String;

    :goto_8
    const/4 v6, 0x1

    iput-boolean v6, v10, Lcn/com/chinatelecom/account/api/c/h;->d:Z
    :try_end_8
    .catch Ljava/net/SocketTimeoutException; {:try_start_8 .. :try_end_8} :catch_c
    .catch Ljava/net/UnknownHostException; {:try_start_8 .. :try_end_8} :catch_b
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_a
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :goto_9
    move-object v13, v14

    :goto_a
    if-eqz v13, :cond_10

    :try_start_9
    invoke-virtual {v13}, Ljava/io/BufferedReader;->close()V

    :cond_10
    if-eqz v14, :cond_1d

    invoke-virtual {v14}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_12

    return-object v10

    :catchall_4
    move-exception v0

    const/4 v14, 0x0

    :goto_b
    move-object v13, v14

    goto :goto_f

    :catch_d
    move-exception v0

    const/4 v14, 0x0

    :goto_c
    move-object v13, v14

    goto/16 :goto_11

    :catch_e
    move-exception v0

    const/4 v14, 0x0

    :goto_d
    move-object v13, v14

    goto/16 :goto_12

    :catch_f
    move-exception v0

    const/4 v14, 0x0

    :goto_e
    move-object v13, v14

    goto/16 :goto_18

    :catchall_5
    move-exception v0

    const/4 v14, 0x0

    move-object v13, v14

    const/4 v15, 0x0

    :goto_f
    :try_start_a
    iget-boolean v2, v5, Lcn/com/chinatelecom/account/api/c/g;->e:Z

    if-nez v2, :cond_11

    if-eqz v15, :cond_11

    const/4 v2, 0x0

    iput-boolean v2, v10, Lcn/com/chinatelecom/account/api/c/h;->d:Z

    :cond_11
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcn/com/chinatelecom/account/api/d/j;->b:[B

    invoke-static {v3}, Lcn/com/chinatelecom/account/api/a/d;->a([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v5, Lcn/com/chinatelecom/account/api/c/g;->c:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v3, 0x13881

    invoke-static {v3, v2}, Lcn/com/chinatelecom/account/api/d/j;->a(ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    iput-object v2, v10, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Throwable : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v5, Lcn/com/chinatelecom/account/api/c/g;->d:Ljava/lang/String;

    iget-object v4, v10, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    invoke-static {v3, v4, v2}, Lcn/com/chinatelecom/account/api/d/f;->a(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    sget-object v2, Lcn/com/chinatelecom/account/api/c/b;->b:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Throwable-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v5, Lcn/com/chinatelecom/account/api/c/g;->c:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v0}, Lcn/com/chinatelecom/account/api/CtAuth;->warn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_8

    if-eqz v13, :cond_12

    :try_start_b
    invoke-virtual {v13}, Ljava/io/BufferedReader;->close()V

    :cond_12
    if-eqz v14, :cond_1d

    :goto_10
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_12

    goto/16 :goto_19

    :catch_10
    move-exception v0

    const/4 v14, 0x0

    move-object v13, v14

    const/4 v15, 0x0

    :goto_11
    :try_start_c
    iget-boolean v2, v5, Lcn/com/chinatelecom/account/api/c/g;->e:Z

    if-nez v2, :cond_13

    if-eqz v15, :cond_13

    const/4 v2, 0x0

    iput-boolean v2, v10, Lcn/com/chinatelecom/account/api/c/h;->d:Z

    :cond_13
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcn/com/chinatelecom/account/api/d/j;->h:[B

    invoke-static {v3}, Lcn/com/chinatelecom/account/api/a/d;->a([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v5, Lcn/com/chinatelecom/account/api/c/g;->c:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v3, 0x13887

    invoke-static {v3, v2}, Lcn/com/chinatelecom/account/api/d/j;->a(ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    iput-object v2, v10, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "IOException : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v5, Lcn/com/chinatelecom/account/api/c/g;->d:Ljava/lang/String;

    iget-object v4, v10, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    invoke-static {v3, v4, v2}, Lcn/com/chinatelecom/account/api/d/f;->a(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    sget-object v2, Lcn/com/chinatelecom/account/api/c/b;->b:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "IOException-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v5, Lcn/com/chinatelecom/account/api/c/g;->c:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v0}, Lcn/com/chinatelecom/account/api/CtAuth;->warn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    if-eqz v13, :cond_14

    :try_start_d
    invoke-virtual {v13}, Ljava/io/BufferedReader;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_12

    :cond_14
    if-eqz v14, :cond_1d

    goto/16 :goto_10

    :catch_11
    move-exception v0

    move-object/from16 v11, p1

    const/4 v14, 0x0

    move-object v13, v14

    const/4 v15, 0x0

    :goto_12
    if-nez p5, :cond_16

    :try_start_e
    iget-boolean v2, v5, Lcn/com/chinatelecom/account/api/c/g;->e:Z

    if-nez v2, :cond_15

    if-eqz v15, :cond_15

    const/4 v2, 0x0

    iput-boolean v2, v10, Lcn/com/chinatelecom/account/api/c/h;->d:Z

    :cond_15
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcn/com/chinatelecom/account/api/d/j;->g:[B

    invoke-static {v3}, Lcn/com/chinatelecom/account/api/a/d;->a([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v5, Lcn/com/chinatelecom/account/api/c/g;->c:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/net/UnknownHostException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v3, 0x13886

    invoke-static {v3, v2}, Lcn/com/chinatelecom/account/api/d/j;->a(ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    iput-object v2, v10, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UnknownHostException : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/net/UnknownHostException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v5, Lcn/com/chinatelecom/account/api/c/g;->d:Ljava/lang/String;

    iget-object v4, v10, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    invoke-static {v3, v4, v2}, Lcn/com/chinatelecom/account/api/d/f;->a(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    sget-object v2, Lcn/com/chinatelecom/account/api/c/b;->b:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "UnknownHostException-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v5, Lcn/com/chinatelecom/account/api/c/g;->c:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/net/UnknownHostException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v0}, Lcn/com/chinatelecom/account/api/CtAuth;->warn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_16
    sget-object v0, Lcn/com/chinatelecom/account/api/d/b;->g:[B

    invoke-static {v0}, Lcn/com/chinatelecom/account/api/a/d;->a([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_17

    iput-object v7, v10, Lcn/com/chinatelecom/account/api/c/h;->e:Ljava/lang/String;

    goto :goto_13

    :cond_17
    iput-object v8, v10, Lcn/com/chinatelecom/account/api/c/h;->e:Ljava/lang/String;

    :goto_13
    const/4 v6, 0x1

    iput-boolean v6, v10, Lcn/com/chinatelecom/account/api/c/h;->d:Z
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    if-eqz v14, :cond_18

    :try_start_f
    invoke-virtual {v14}, Ljava/io/BufferedReader;->close()V

    goto :goto_14

    :catchall_6
    nop

    goto :goto_15

    :cond_18
    :goto_14
    if-eqz v13, :cond_19

    invoke-virtual {v13}, Ljava/io/InputStream;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    :cond_19
    :goto_15
    if-eqz v14, :cond_1a

    :try_start_10
    invoke-virtual {v14}, Ljava/io/BufferedReader;->close()V

    goto :goto_16

    :catch_12
    move-exception v0

    goto :goto_17

    :cond_1a
    :goto_16
    if-eqz v13, :cond_1d

    invoke-virtual {v13}, Ljava/io/InputStream;->close()V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_12

    goto/16 :goto_19

    :goto_17
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_19

    :catchall_7
    move-exception v0

    move-object v2, v14

    move-object v14, v13

    move-object v13, v2

    goto/16 :goto_1a

    :catch_13
    move-exception v0

    const/4 v14, 0x0

    move-object v13, v14

    const/4 v15, 0x0

    :goto_18
    :try_start_11
    iget-boolean v2, v5, Lcn/com/chinatelecom/account/api/c/g;->e:Z

    if-nez v2, :cond_1b

    if-eqz v15, :cond_1b

    const/4 v2, 0x0

    iput-boolean v2, v10, Lcn/com/chinatelecom/account/api/c/h;->d:Z

    :cond_1b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcn/com/chinatelecom/account/api/d/j;->f:[B

    invoke-static {v3}, Lcn/com/chinatelecom/account/api/a/d;->a([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v5, Lcn/com/chinatelecom/account/api/c/g;->c:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/net/SocketTimeoutException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v3, 0x13885

    invoke-static {v3, v2}, Lcn/com/chinatelecom/account/api/d/j;->a(ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    iput-object v2, v10, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SocketTimeoutException : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/net/SocketTimeoutException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v5, Lcn/com/chinatelecom/account/api/c/g;->d:Ljava/lang/String;

    iget-object v4, v10, Lcn/com/chinatelecom/account/api/c/h;->b:Lorg/json/JSONObject;

    invoke-static {v3, v4, v2}, Lcn/com/chinatelecom/account/api/d/f;->a(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    sget-object v2, Lcn/com/chinatelecom/account/api/c/b;->b:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "STE_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v5, Lcn/com/chinatelecom/account/api/c/g;->c:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/net/SocketTimeoutException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v0}, Lcn/com/chinatelecom/account/api/CtAuth;->warn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    if-eqz v13, :cond_1c

    :try_start_12
    invoke-virtual {v13}, Ljava/io/BufferedReader;->close()V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_12

    :cond_1c
    if-eqz v14, :cond_1d

    goto/16 :goto_10

    :cond_1d
    :goto_19
    return-object v10

    :catchall_8
    move-exception v0

    :goto_1a
    move-object v2, v0

    if-eqz v13, :cond_1e

    :try_start_13
    invoke-virtual {v13}, Ljava/io/BufferedReader;->close()V

    goto :goto_1b

    :catch_14
    move-exception v0

    goto :goto_1c

    :cond_1e
    :goto_1b
    if-eqz v14, :cond_1f

    invoke-virtual {v14}, Ljava/io/InputStream;->close()V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_14

    goto :goto_1d

    :goto_1c
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_1f
    :goto_1d
    throw v2
.end method
