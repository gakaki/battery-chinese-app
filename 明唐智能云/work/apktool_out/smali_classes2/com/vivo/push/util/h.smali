.class public final Lcom/vivo/push/util/h;
.super Ljava/lang/Object;
.source "DefaultNotifyDataAdapter.java"

# interfaces
.implements Lcom/vivo/push/util/BaseNotifyDataAdapter;


# static fields
.field private static e:I

.field private static f:I


# instance fields
.field private a:Landroid/content/res/Resources;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)I
    .locals 6

    const-string v0, "DefaultNotifyDataAdapter"

    .line 92
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, -0x1

    if-nez v1, :cond_3

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    const-string v1, "\\."

    .line 95
    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 96
    array-length v3, v1

    if-lez v3, :cond_1

    const/4 p1, 0x0

    .line 97
    aget-object p1, v1, p1

    .line 100
    :cond_1
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    :goto_0
    if-lez p1, :cond_3

    .line 102
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "vivo_push_ard"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "get notify icon : "

    .line 103
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/vivo/push/util/p;->c(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    iget-object v3, p0, Lcom/vivo/push/util/h;->a:Landroid/content/res/Resources;

    const-string v4, "drawable"

    iget-object v5, p0, Lcom/vivo/push/util/h;->b:Ljava/lang/String;

    invoke-virtual {v3, v1, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-lez v3, :cond_2

    const-string p1, "find notify icon : "

    .line 106
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/vivo/push/util/p;->c(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v3

    :cond_2
    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 111
    invoke-static {v0, p1}, Lcom/vivo/push/util/p;->a(Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_3
    :goto_1
    return v2
.end method

.method private static a(I)Z
    .locals 1

    const/4 v0, -0x1

    if-eq p0, v0, :cond_0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static a(Ljava/lang/String;)Z
    .locals 3

    .line 81
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0x1a

    if-ge v0, v2, :cond_0

    return v1

    .line 84
    :cond_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "DefaultNotifyDataAdapter"

    const-string v0, "systemVersion is not suit "

    .line 85
    invoke-static {p0, v0}, Lcom/vivo/push/util/p;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_1
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public final getDefaultNotifyIcon()I
    .locals 6

    .line 47
    sget v0, Lcom/vivo/push/util/h;->e:I

    invoke-static {v0}, Lcom/vivo/push/util/h;->a(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 48
    sget v0, Lcom/vivo/push/util/h;->e:I

    return v0

    .line 50
    :cond_0
    iget-object v0, p0, Lcom/vivo/push/util/h;->d:Ljava/lang/String;

    .line 1074
    invoke-static {v0}, Lcom/vivo/push/util/h;->a(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "_notifyicon"

    if-nez v1, :cond_1

    const/4 v0, -0x1

    goto :goto_0

    .line 1077
    :cond_1
    invoke-direct {p0, v0, v2}, Lcom/vivo/push/util/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 51
    :goto_0
    sput v0, Lcom/vivo/push/util/h;->e:I

    invoke-static {v0}, Lcom/vivo/push/util/h;->a(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 52
    sget v0, Lcom/vivo/push/util/h;->e:I

    return v0

    .line 54
    :cond_2
    iget-object v0, p0, Lcom/vivo/push/util/h;->c:Ljava/lang/String;

    .line 1119
    :goto_1
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v3, "drawable"

    if-eqz v1, :cond_3

    .line 1120
    iget-object v0, p0, Lcom/vivo/push/util/h;->a:Landroid/content/res/Resources;

    iget-object v1, p0, Lcom/vivo/push/util/h;->b:Ljava/lang/String;

    const-string v2, "vivo_push_notifyicon"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0

    .line 1122
    :cond_3
    iget-object v1, p0, Lcom/vivo/push/util/h;->a:Landroid/content/res/Resources;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "vivo_push_rom"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/vivo/push/util/h;->b:Ljava/lang/String;

    invoke-virtual {v1, v4, v3, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_4

    return v1

    :cond_4
    const/4 v1, 0x0

    .line 1126
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_1
.end method

.method public final getDefaultSmallIconId()I
    .locals 6

    .line 59
    sget v0, Lcom/vivo/push/util/h;->f:I

    invoke-static {v0}, Lcom/vivo/push/util/h;->a(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 60
    sget v0, Lcom/vivo/push/util/h;->f:I

    return v0

    .line 62
    :cond_0
    iget-object v0, p0, Lcom/vivo/push/util/h;->d:Ljava/lang/String;

    .line 1132
    invoke-static {v0}, Lcom/vivo/push/util/h;->a(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "_icon"

    if-nez v1, :cond_1

    const/4 v0, -0x1

    goto :goto_0

    .line 1135
    :cond_1
    invoke-direct {p0, v0, v2}, Lcom/vivo/push/util/h;->a(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 63
    :goto_0
    sput v0, Lcom/vivo/push/util/h;->f:I

    invoke-static {v0}, Lcom/vivo/push/util/h;->a(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 64
    sget v0, Lcom/vivo/push/util/h;->f:I

    return v0

    .line 66
    :cond_2
    iget-object v0, p0, Lcom/vivo/push/util/h;->c:Ljava/lang/String;

    .line 1140
    :goto_1
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v3, "drawable"

    if-eqz v1, :cond_3

    .line 1141
    iget-object v0, p0, Lcom/vivo/push/util/h;->a:Landroid/content/res/Resources;

    iget-object v1, p0, Lcom/vivo/push/util/h;->b:Ljava/lang/String;

    const-string v2, "vivo_push_icon"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0

    .line 1143
    :cond_3
    iget-object v1, p0, Lcom/vivo/push/util/h;->a:Landroid/content/res/Resources;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "vivo_push_rom"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/vivo/push/util/h;->b:Ljava/lang/String;

    invoke-virtual {v1, v4, v3, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_4

    return v1

    :cond_4
    const/4 v1, 0x0

    .line 1147
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_1
.end method

.method public final getNotifyMode(Lcom/vivo/push/model/InsideNotificationItem;)I
    .locals 1

    .line 154
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x15

    if-lt p1, v0, :cond_0

    const/4 p1, 0x2

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public final init(Landroid/content/Context;)V
    .locals 1

    .line 39
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/vivo/push/util/h;->b:Ljava/lang/String;

    .line 40
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iput-object p1, p0, Lcom/vivo/push/util/h;->a:Landroid/content/res/Resources;

    .line 41
    invoke-static {}, Lcom/vivo/push/util/j;->a()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/vivo/push/util/h;->c:Ljava/lang/String;

    .line 42
    sget-object p1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    iput-object p1, p0, Lcom/vivo/push/util/h;->d:Ljava/lang/String;

    return-void
.end method
