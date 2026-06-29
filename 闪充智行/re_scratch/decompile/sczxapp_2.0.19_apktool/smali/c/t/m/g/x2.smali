.class public Lc/t/m/g/x2;
.super Ljava/lang/Object;
.source "TML"


# static fields
.field public static volatile a:Lc/t/m/g/z2; = null

.field public static volatile b:Lc/t/m/g/y2; = null

.field public static volatile c:Z = false


# direct methods
.method public static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static a()Ljava/lang/String;
    .locals 1

    const-string v0, "2.3.9_20250213"

    return-object v0
.end method

.method public static final a(Lc/t/m/g/y2;)V
    .locals 0

    .line 2
    sput-object p0, Lc/t/m/g/x2;->b:Lc/t/m/g/y2;

    return-void
.end method

.method public static final a(Lc/t/m/g/z2;)V
    .locals 0

    .line 1
    sput-object p0, Lc/t/m/g/x2;->a:Lc/t/m/g/z2;

    return-void
.end method

.method public static a(Z)V
    .locals 0

    .line 3
    sput-boolean p0, Lc/t/m/g/x2;->c:Z

    return-void
.end method

.method public static b()Lc/t/m/g/y2;
    .locals 1

    .line 1
    sget-object v0, Lc/t/m/g/x2;->b:Lc/t/m/g/y2;

    return-object v0
.end method

.method public static c()Lc/t/m/g/z2;
    .locals 1

    .line 1
    sget-object v0, Lc/t/m/g/x2;->a:Lc/t/m/g/z2;

    return-object v0
.end method

.method public static d()Z
    .locals 1

    .line 1
    sget-boolean v0, Lc/t/m/g/x2;->c:Z

    return v0
.end method
