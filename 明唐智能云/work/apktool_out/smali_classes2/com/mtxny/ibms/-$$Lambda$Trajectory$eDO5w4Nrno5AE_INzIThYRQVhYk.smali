.class public final synthetic Lcom/mtxny/ibms/-$$Lambda$Trajectory$eDO5w4Nrno5AE_INzIThYRQVhYk;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final synthetic f$0:Lcom/mtxny/ibms/Trajectory;

.field private final synthetic f$1:Lcom/google/android/material/bottomsheet/BottomSheetDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/mtxny/ibms/Trajectory;Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mtxny/ibms/-$$Lambda$Trajectory$eDO5w4Nrno5AE_INzIThYRQVhYk;->f$0:Lcom/mtxny/ibms/Trajectory;

    iput-object p2, p0, Lcom/mtxny/ibms/-$$Lambda$Trajectory$eDO5w4Nrno5AE_INzIThYRQVhYk;->f$1:Lcom/google/android/material/bottomsheet/BottomSheetDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lcom/mtxny/ibms/-$$Lambda$Trajectory$eDO5w4Nrno5AE_INzIThYRQVhYk;->f$0:Lcom/mtxny/ibms/Trajectory;

    iget-object v1, p0, Lcom/mtxny/ibms/-$$Lambda$Trajectory$eDO5w4Nrno5AE_INzIThYRQVhYk;->f$1:Lcom/google/android/material/bottomsheet/BottomSheetDialog;

    invoke-virtual {v0, v1, p1}, Lcom/mtxny/ibms/Trajectory;->lambda$showTimeDialog$10$Trajectory(Lcom/google/android/material/bottomsheet/BottomSheetDialog;Landroid/view/View;)V

    return-void
.end method
