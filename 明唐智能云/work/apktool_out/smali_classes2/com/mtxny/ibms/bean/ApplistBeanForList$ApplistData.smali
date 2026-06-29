.class public Lcom/mtxny/ibms/bean/ApplistBeanForList$ApplistData;
.super Ljava/lang/Object;
.source "ApplistBeanForList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bean/ApplistBeanForList;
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
            "Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/mtxny/ibms/bean/ApplistBeanForList;

.field private total:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/bean/ApplistBeanForList;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList$ApplistData;->this$0:Lcom/mtxny/ibms/bean/ApplistBeanForList;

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
            "Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;",
            ">;"
        }
    .end annotation

    .line 58
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList$ApplistData;->rows:Ljava/util/List;

    return-object v0
.end method

.method public getTotal()Ljava/lang/String;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList$ApplistData;->total:Ljava/lang/String;

    return-object v0
.end method

.method public setRows(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;",
            ">;)V"
        }
    .end annotation

    .line 62
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList$ApplistData;->rows:Ljava/util/List;

    return-void
.end method

.method public setTotal(Ljava/lang/String;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ApplistBeanForList$ApplistData;->total:Ljava/lang/String;

    return-void
.end method
