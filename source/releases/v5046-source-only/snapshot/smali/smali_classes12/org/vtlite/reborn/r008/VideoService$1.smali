.class Lorg/vtlite/reborn/r008/VideoService$1;
.super Landroid/media/session/MediaSession$Callback;
.source "VideoService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/vtlite/reborn/r008/VideoService;->onStartCommand(Landroid/content/Intent;II)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/vtlite/reborn/r008/VideoService;

.field final synthetic val$owner:Lorg/vtlite/reborn/r008/VideoModes$Session;


# direct methods
.method constructor <init>(Lorg/vtlite/reborn/r008/VideoService;Lorg/vtlite/reborn/r008/VideoModes$Session;)V
    .registers 3

    .line 62
    iput-object p1, p0, Lorg/vtlite/reborn/r008/VideoService$1;->this$0:Lorg/vtlite/reborn/r008/VideoService;

    iput-object p2, p0, Lorg/vtlite/reborn/r008/VideoService$1;->val$owner:Lorg/vtlite/reborn/r008/VideoModes$Session;

    invoke-direct {p0}, Landroid/media/session/MediaSession$Callback;-><init>()V

    return-void
.end method

.method private current()Z
    .registers 3

    .line 63
    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoService$1;->this$0:Lorg/vtlite/reborn/r008/VideoService;

    # getter for: Lorg/vtlite/reborn/r008/VideoService;->bound:Lorg/vtlite/reborn/r008/VideoModes$Session;
    invoke-static {v0}, Lorg/vtlite/reborn/r008/VideoService;->access$000(Lorg/vtlite/reborn/r008/VideoService;)Lorg/vtlite/reborn/r008/VideoModes$Session;

    move-result-object v0

    iget-object v1, p0, Lorg/vtlite/reborn/r008/VideoService$1;->val$owner:Lorg/vtlite/reborn/r008/VideoModes$Session;

    if-ne v0, v1, :cond_14

    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoService$1;->val$owner:Lorg/vtlite/reborn/r008/VideoModes$Session;

    iget-object v0, v0, Lorg/vtlite/reborn/r008/VideoModes$Session;->service:Lorg/vtlite/reborn/r008/VideoService;

    iget-object v1, p0, Lorg/vtlite/reborn/r008/VideoService$1;->this$0:Lorg/vtlite/reborn/r008/VideoService;

    if-ne v0, v1, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return v0
.end method


# virtual methods
.method public onPause()V
    .registers 5

    .line 65
    invoke-direct {p0}, Lorg/vtlite/reborn/r008/VideoService$1;->current()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoService$1;->val$owner:Lorg/vtlite/reborn/r008/VideoModes$Session;

    const-string v1, "PAUSE"

    const-wide/16 v2, -0x1

    invoke-virtual {v0, v1, v2, v3}, Lorg/vtlite/reborn/r008/VideoModes$Session;->command(Ljava/lang/String;J)V

    :cond_f
    return-void
.end method

.method public onPlay()V
    .registers 5

    .line 64
    invoke-direct {p0}, Lorg/vtlite/reborn/r008/VideoService$1;->current()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoService$1;->val$owner:Lorg/vtlite/reborn/r008/VideoModes$Session;

    const-string v1, "PLAY"

    const-wide/16 v2, -0x1

    invoke-virtual {v0, v1, v2, v3}, Lorg/vtlite/reborn/r008/VideoModes$Session;->command(Ljava/lang/String;J)V

    :cond_f
    return-void
.end method

.method public onSeekTo(J)V
    .registers 6

    .line 67
    invoke-direct {p0}, Lorg/vtlite/reborn/r008/VideoService$1;->current()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoService$1;->this$0:Lorg/vtlite/reborn/r008/VideoService;

    const-wide/high16 v1, -0x8000000000000000L

    # setter for: Lorg/vtlite/reborn/r008/VideoService;->lastState:J
    invoke-static {v0, v1, v2}, Lorg/vtlite/reborn/r008/VideoService;->access$102(Lorg/vtlite/reborn/r008/VideoService;J)J

    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoService$1;->val$owner:Lorg/vtlite/reborn/r008/VideoModes$Session;

    const-string v1, "SEEK"

    invoke-virtual {v0, v1, p1, p2}, Lorg/vtlite/reborn/r008/VideoModes$Session;->command(Ljava/lang/String;J)V

    :cond_14
    return-void
.end method

.method public onStop()V
    .registers 5

    .line 66
    invoke-direct {p0}, Lorg/vtlite/reborn/r008/VideoService$1;->current()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoService$1;->val$owner:Lorg/vtlite/reborn/r008/VideoModes$Session;

    const-string v1, "STOP"

    const-wide/16 v2, -0x1

    invoke-virtual {v0, v1, v2, v3}, Lorg/vtlite/reborn/r008/VideoModes$Session;->command(Ljava/lang/String;J)V

    :cond_f
    return-void
.end method
