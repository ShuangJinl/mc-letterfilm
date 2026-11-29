package com.letterfilm;
import net.fabricmc.api.ClientModInitializer;
import net.fabricmc.fabric.api.client.networking.v1.*;
import net.fabricmc.fabric.api.client.rendering.v1.HudRenderCallback;
import net.fabricmc.fabric.api.client.event.lifecycle.v1.ClientTickEvents;
public class FilmClient implements ClientModInitializer {
 public static boolean active;
 public void onInitializeClient(){
  ClientPlayNetworking.registerGlobalReceiver(FilmState.TYPE,(p,c)->c.client().execute(()->active=p.active()));
  ClientPlayConnectionEvents.DISCONNECT.register((h,c)->active=false);
  HudRenderCallback.EVENT.register((g,d)->{if(active){int h=g.guiHeight(),w=g.guiWidth(),b=Math.max(1,(int)(h*.115));g.fill(0,0,w,b,0xff000000);g.fill(0,h-b,w,h,0xff000000);}});
  ClientTickEvents.END_CLIENT_TICK.register(c->{if(active){c.options.keyUp.setDown(false);c.options.keyDown.setDown(false);c.options.keyLeft.setDown(false);c.options.keyRight.setDown(false);c.options.keyJump.setDown(false);c.options.keyShift.setDown(false);if(c.player!=null)c.player.setDeltaMovement(0,0,0);}});
 }
}

