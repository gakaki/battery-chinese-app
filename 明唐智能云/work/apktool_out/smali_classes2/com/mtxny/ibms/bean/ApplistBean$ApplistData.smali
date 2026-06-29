.class public Lcom/mtxny/ibms/bean/ApplistBean$ApplistData;
.super Ljava/lang/Object;
.source "ApplistBean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bean/ApplistBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ApplistData"
.end annotation


# instance fields
.field private rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/ApplistBean$RowsData;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/mtxny/ibms/bean/ApplistBean;

.field private total:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/bean/ApplistBean;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ApplistBean$ApplistData;->this$0:Lcom/mtxny/ibms/bean/ApplistBean;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getRows()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/ApplistBean$RowsData;",
            ">;"
        }
    .end annotation

    .line 54
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ApplistBean$ApplistData;->rows:Ljava/util/List;

    return-object v0
.end method

.method public getTotal()Ljava/lang/String;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ApplistBean$ApplistData;->total:Ljava/lang/String;

    return-object v0
.end method

.method public setRows(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/ApplistBean$RowsData;",
            ">;)V"
        }
    .end annotation

    .line 58
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ApplistBean$ApplistData;->rows:Ljava/util/List;

    return-void
.end method

.method public setTotal(Ljava/lang/String;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ApplistBean$ApplistData;->total:Ljava/lang/String;

    return-void
.end method
