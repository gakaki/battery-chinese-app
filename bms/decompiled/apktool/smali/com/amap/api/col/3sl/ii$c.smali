.class final Lcom/amap/api/col/3sl/ii$c;
.super Lcom/amap/api/col/3sl/kw;
.source "AuthConfigManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/ii;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "c"
.end annotation


# instance fields
.field private d:Ljava/lang/String;

.field private e:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/amap/api/col/3sl/it;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 934
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/kw;-><init>(Landroid/content/Context;Lcom/amap/api/col/3sl/it;)V

    iput-object p3, p0, Lcom/amap/api/col/3sl/ii$c;->d:Ljava/lang/String;

    iput-object p4, p0, Lcom/amap/api/col/3sl/ii$c;->e:Ljava/util/Map;

    iput-object p5, p0, Lcom/amap/api/col/3sl/ii$c;->f:Ljava/lang/String;

    iput-object p6, p0, Lcom/amap/api/col/3sl/ii$c;->g:Ljava/lang/String;

    iput-object p7, p0, Lcom/amap/api/col/3sl/ii$c;->h:Ljava/lang/String;

    .line 940
    sget-object p1, Lcom/amap/api/col/3sl/lc$c;->b:Lcom/amap/api/col/3sl/lc$c;

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/ii$c;->setHttpProtocol(Lcom/amap/api/col/3sl/lc$c;)V

    .line 941
    sget-object p1, Lcom/amap/api/col/3sl/lc$a;->d:Lcom/amap/api/col/3sl/lc$a;

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/ii$c;->setDegradeAbility(Lcom/amap/api/col/3sl/lc$a;)V

    return-void
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 966
    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 967
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 968
    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/Uri$Builder;->encodedAuthority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p1

    .line 969
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-object p0
.end method


# virtual methods
.method public final c()[B
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final d()[B
    .locals 4

    .line 2002
    iget-object v0, p0, Lcom/amap/api/col/3sl/ii$c;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/3sl/il;->p(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 2004
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 2005
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2006
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->reverse()Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2007
    invoke-static {v0}, Lcom/amap/api/col/3sl/ip;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2009
    :cond_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iget-object v2, p0, Lcom/amap/api/col/3sl/ii$c;->d:Ljava/lang/String;

    .line 2013
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, ""

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/amap/api/col/3sl/ii$c;->d:Ljava/lang/String;

    :goto_0
    const-string v3, "authkey"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "plattype"

    const-string v3, "android"

    .line 2014
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "ccver"

    const-string v3, "1"

    .line 2016
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2017
    iget-object v2, p0, Lcom/amap/api/col/3sl/ii$c;->b:Lcom/amap/api/col/3sl/it;

    invoke-virtual {v2}, Lcom/amap/api/col/3sl/it;->a()Ljava/lang/String;

    move-result-object v2

    const-string v3, "product"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2018
    iget-object v2, p0, Lcom/amap/api/col/3sl/ii$c;->b:Lcom/amap/api/col/3sl/it;

    invoke-virtual {v2}, Lcom/amap/api/col/3sl/it;->b()Ljava/lang/String;

    move-result-object v2

    const-string v3, "version"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "output"

    const-string v3, "json"

    .line 2019
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2020
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "androidversion"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "deviceId"

    .line 2021
    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "manufacture"

    .line 2022
    sget-object v2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/amap/api/col/3sl/ii$c;->e:Ljava/util/Map;

    if-eqz v0, :cond_2

    .line 2023
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/ii$c;->e:Ljava/util/Map;

    .line 2024
    invoke-interface {v1, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 2028
    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/ii$c;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/3sl/iu;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "abitype"

    .line 2031
    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2036
    iget-object v0, p0, Lcom/amap/api/col/3sl/ii$c;->b:Lcom/amap/api/col/3sl/it;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/it;->d()Ljava/lang/String;

    move-result-object v0

    const-string v2, "ext"

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 983
    invoke-static {v1}, Lcom/amap/api/col/3sl/iu;->a(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3sl/iu;->a(Ljava/lang/String;)[B

    move-result-object v0

    return-object v0
.end method

.method protected final e()Ljava/lang/String;
    .locals 1

    const-string v0, "3.0"

    return-object v0
.end method

.method protected final getIPDNSName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ii$c;->h:Ljava/lang/String;

    .line 994
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ii$c;->h:Ljava/lang/String;

    return-object v0

    .line 997
    :cond_0
    invoke-super {p0}, Lcom/amap/api/col/3sl/kw;->getIPDNSName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getIPV6URL()Ljava/lang/String;
    .locals 2

    const-string v0, "https://dualstack-arestapi.amap.com/v3/iasdkauth"

    iget-object v1, p0, Lcom/amap/api/col/3sl/ii$c;->g:Ljava/lang/String;

    .line 961
    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/ii$c;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getRequestHead()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/ii$c;->h:Ljava/lang/String;

    .line 946
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 947
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "host"

    iget-object v2, p0, Lcom/amap/api/col/3sl/ii$c;->h:Ljava/lang/String;

    .line 948
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getURL()Ljava/lang/String;
    .locals 2

    const-string v0, "https://restsdk.amap.com/v3/iasdkauth"

    iget-object v1, p0, Lcom/amap/api/col/3sl/ii$c;->f:Ljava/lang/String;

    .line 956
    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/ii$c;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
