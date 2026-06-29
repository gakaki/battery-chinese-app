.class public Lc/t/m/g/l0$a;
.super Lc/t/m/g/z2;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lc/t/m/g/l0;->a(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lc/t/m/g/z2;-><init>()V

    return-void
.end method


# virtual methods
.method public a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    sget-boolean p1, Lc/t/m/g/l0;->a:Z

    if-eqz p1, :cond_0

    .line 2
    invoke-static {p2, p3}, Lc/t/m/g/l0;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
