.class final Lcom/amap/api/col/3sl/in$b;
.super Ljava/lang/Object;
.source "HttpsDecisionUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/in;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# instance fields
.field protected a:Z

.field private b:I

.field private final c:Z

.field private d:Z


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/amap/api/col/3sl/in$b;->b:I

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/in$b;->a:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/in$b;->c:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/in$b;->d:Z

    return-void
.end method

.method synthetic constructor <init>(B)V
    .locals 0

    .line 108
    invoke-direct {p0}, Lcom/amap/api/col/3sl/in$b;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lcom/amap/api/col/3sl/in$b;->b:I

    if-gtz v0, :cond_1

    .line 139
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    iget p1, p1, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    iput p1, p0, Lcom/amap/api/col/3sl/in$b;->b:I

    :cond_1
    return-void
.end method

.method public final a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/in$b;->a:Z

    return-void
.end method

.method public final a()Z
    .locals 5

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/in$b;->d:Z

    const/4 v1, 0x1

    if-nez v0, :cond_5

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    const/4 v3, 0x0

    if-lt v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-boolean v4, p0, Lcom/amap/api/col/3sl/in$b;->a:Z

    if-eqz v4, :cond_3

    iget v4, p0, Lcom/amap/api/col/3sl/in$b;->b:I

    if-gtz v4, :cond_1

    goto :goto_1

    :cond_1
    if-lt v4, v2, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    goto :goto_2

    :cond_3
    :goto_1
    const/4 v2, 0x1

    :goto_2
    if-eqz v0, :cond_4

    if-eqz v2, :cond_4

    goto :goto_3

    :cond_4
    return v3

    :cond_5
    :goto_3
    return v1
.end method

.method public final b(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/in$b;->d:Z

    return-void
.end method
