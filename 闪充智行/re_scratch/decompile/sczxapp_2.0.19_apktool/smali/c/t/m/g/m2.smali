.class public Lc/t/m/g/m2;
.super Lc/t/m/g/j2;
.source "TML"


# instance fields
.field public a:Landroid/location/Location;


# direct methods
.method public constructor <init>(Landroid/location/Location;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Lc/t/m/g/j2;-><init>()V

    .line 2
    new-instance v0, Landroid/location/Location;

    invoke-direct {v0, p1}, Landroid/location/Location;-><init>(Landroid/location/Location;)V

    iput-object v0, p0, Lc/t/m/g/m2;->a:Landroid/location/Location;

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    const/16 v0, 0x2711

    return v0
.end method
