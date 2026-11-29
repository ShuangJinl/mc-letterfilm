package com.letterfilm;
import net.fabricmc.api.ModInitializer;
import net.fabricmc.fabric.api.command.v2.CommandRegistrationCallback;
import net.fabricmc.fabric.api.networking.v1.*;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerTickEvents;
import net.minecraft.commands.Commands;
import net.minecraft.commands.arguments.EntityArgument;
import com.mojang.brigadier.arguments.BoolArgumentType;
public class LetterFilm implements ModInitializer {
 public void onInitialize(){
  PayloadTypeRegistry.playS2C().register(FilmState.TYPE,FilmState.CODEC);
  CommandRegistrationCallback.EVENT.register((d,r,e)->d.register(Commands.literal("letterfilm").requires(s->s.hasPermission(2)).then(Commands.argument("players",EntityArgument.players()).then(Commands.argument("active",BoolArgumentType.bool()).executes(c->{
   boolean active=BoolArgumentType.getBool(c,"active");
   for(var p:EntityArgument.getPlayers(c,"players")){
    if(active)p.addTag("letterfilm_viewer");else p.removeTag("letterfilm_viewer");
    if(ServerPlayNetworking.canSend(p,FilmState.TYPE))ServerPlayNetworking.send(p,new FilmState(active));
   }return 1;
  })))));
  ServerTickEvents.END_SERVER_TICK.register(server->{if(server.getTickCount()%20==0)for(var p:server.getPlayerList().getPlayers())if(ServerPlayNetworking.canSend(p,FilmState.TYPE))ServerPlayNetworking.send(p,new FilmState(p.getTags().contains("letterfilm_viewer")));});
 }
}
