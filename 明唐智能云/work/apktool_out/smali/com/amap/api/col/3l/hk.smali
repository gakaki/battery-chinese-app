.class public final Lcom/amap/api/col/3l/hk;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "DB.java"


# static fields
.field private static b:Z = true

.field private static c:Z = false


# instance fields
.field private a:Lcom/amap/api/col/3l/hg;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;ILcom/amap/api/col/3l/hg;)V
    .locals 1

    const/4 v0, 0x0

    .line 25
    invoke-direct {p0, p1, p2, v0, p3}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 26
    iput-object p4, p0, Lcom/amap/api/col/3l/hk;->a:Lcom/amap/api/col/3l/hg;

    return-void
.end method


# virtual methods
.method public final onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    .line 170
    iget-object v0, p0, Lcom/amap/api/col/3l/hk;->a:Lcom/amap/api/col/3l/hg;

    invoke-interface {v0, p1}, Lcom/amap/api/col/3l/hg;->a(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method

.method public final onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    .line 176
    iget-object p3, p0, Lcom/amap/api/col/3l/hk;->a:Lcom/amap/api/col/3l/hg;

    invoke-interface {p3, p1, p2}, Lcom/amap/api/col/3l/hg;->a(Landroid/database/sqlite/SQLiteDatabase;I)V

    return-void
.end method
