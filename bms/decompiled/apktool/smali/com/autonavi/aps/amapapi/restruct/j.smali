.class public final Lcom/autonavi/aps/amapapi/restruct/j;
.super Ljava/lang/Object;
.source "WifiInfoWrapper.java"


# instance fields
.field private a:Landroid/net/wifi/WifiInfo;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:I


# direct methods
.method public constructor <init>(Landroid/net/wifi/WifiInfo;)V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/autonavi/aps/amapapi/restruct/j;->d:I

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/j;->a:Landroid/net/wifi/WifiInfo;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/j;->c:Ljava/lang/String;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/j;->a:Landroid/net/wifi/WifiInfo;

    .line 27
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/h;->a(Landroid/net/wifi/WifiInfo;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/j;->c:Ljava/lang/String;

    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/j;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final b()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/j;->b:Ljava/lang/String;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/j;->a:Landroid/net/wifi/WifiInfo;

    .line 34
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/h;->b(Landroid/net/wifi/WifiInfo;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/j;->b:Ljava/lang/String;

    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/j;->b:Ljava/lang/String;

    return-object v0
.end method

.method public final c()I
    .locals 2

    iget v0, p0, Lcom/autonavi/aps/amapapi/restruct/j;->d:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/j;->a:Landroid/net/wifi/WifiInfo;

    .line 41
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/h;->c(Landroid/net/wifi/WifiInfo;)I

    move-result v0

    iput v0, p0, Lcom/autonavi/aps/amapapi/restruct/j;->d:I

    :cond_0
    iget v0, p0, Lcom/autonavi/aps/amapapi/restruct/j;->d:I

    return v0
.end method

.method public final d()Z
    .locals 2

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/j;->a:Landroid/net/wifi/WifiInfo;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 55
    :cond_0
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/restruct/j;->b()Ljava/lang/String;

    move-result-object v0

    .line 56
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 60
    :cond_1
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/restruct/j;->a()Ljava/lang/String;

    move-result-object v0

    .line 61
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    return v1

    :cond_2
    const/4 v0, 0x1

    return v0
.end method
