.class public Lcom/taobao/sophix/b/b;
.super Ljava/lang/Object;
.source "Sophix"


# static fields
.field public static volatile a:I

.field public static b:Landroid/app/Application;

.field public static c:Ljava/io/File;

.field public static d:Ljava/io/File;

.field public static e:Ljava/io/File;

.field public static f:Z

.field public static g:Lcom/taobao/sophix/listener/PatchLoadStatusListener;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static a(I)V
    .locals 2

    .line 42
    sput p0, Lcom/taobao/sophix/b/b;->a:I

    .line 43
    sget-object p0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    sget v0, Lcom/taobao/sophix/b/b;->a:I

    const-string v1, "hpatch_version"

    invoke-static {p0, v1, v0}, Lcom/taobao/sophix/e/i;->b(Landroid/content/Context;Ljava/lang/String;I)V

    const/4 p0, 0x2

    new-array p0, p0, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "update patch version"

    aput-object v1, p0, v0

    .line 44
    sget v0, Lcom/taobao/sophix/b/b;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, p0, v1

    const-string v0, "GlobalProperty"

    const-string v1, "addPatch"

    invoke-static {v0, v1, p0}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void
.end method
