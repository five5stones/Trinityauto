package app.avenue.drive;

import android.app.Activity;
import android.content.*;
import android.media.AudioManager;
import android.media.session.*;
import android.net.Uri;
import android.os.*;
import android.speech.tts.TextToSpeech;
import android.webkit.*;
import java.util.function.Consumer;

// Compile-only declaration. The implementation is in the original dex.
class PlaybackResume {
    PlaybackResume(Context c,Handler h){}
    void start(String name, Consumer<Boolean> callback){}
    void cancel(){}
}

public class Drive extends WebChromeClient {
    static Drive current;
    final Activity host;
    final SharedPreferences prefs;
    final Handler timer=new Handler(Looper.getMainLooper());
    final PlaybackResume player;
    final String plex="tv.plex.labs.plexamp";
    TextToSpeech voice;
    boolean ready,awake=true,foreground,armed,wasPlaying;
    int attempts;
    final BroadcastReceiver screen=new BroadcastReceiver(){
        public void onReceive(Context c,Intent i){
            awake=Intent.ACTION_SCREEN_ON.equals(i.getAction());
            if(!awake){
                armed=wasPlaying || playing();
                stop();
            }else schedule();
        }
    };
    public static void attach(Activity a,WebView web){
        if(current!=null) current.close();
        current=new Drive(a);
        web.setWebChromeClient(current);
        web.getSettings().setDomStorageEnabled(true);
    }
    Drive(Activity a){
        host=a;
        prefs=a.getSharedPreferences("drive",0);
        player=new PlaybackResume(a,timer);
        int boot=android.provider.Settings.Global.getInt(a.getContentResolver(),"boot_count",-1);
        armed=prefs.getInt("boot",-2)!=boot && !prefs.getBoolean("paused",false);
        prefs.edit().putInt("boot",boot).apply();
        IntentFilter f=new IntentFilter(Intent.ACTION_SCREEN_ON);
        f.addAction(Intent.ACTION_SCREEN_OFF);
        a.registerReceiver(screen,f);
        voice=new TextToSpeech(a,new TextToSpeech.OnInitListener(){
            public void onInit(int status){ready=status==0;}
        });
    }
    MediaController session(){
        try{
            for(MediaController m:host.getSystemService(MediaSessionManager.class).getActiveSessions(
              new ComponentName(host,"app.avenue.drive.MediaAccess")))
                if(plex.equals(m.getPackageName()))return m;
        }catch(RuntimeException ignored){}
        return null;
    }
    boolean playing(){
        MediaController m=session();
        PlaybackState s=m==null?null:m.getPlaybackState();
        return s!=null && (s.getState()==3 || s.getState()==6);
    }
    void stop(){timer.removeCallbacksAndMessages(null); player.cancel();}
    void schedule(){
        if(armed && awake && foreground && prefs.getBoolean("auto",false)){
            stop();
            attempts=0;
            timer.postDelayed(play,prefs.getInt("delay",4000));
        }
    }
    final Runnable play=new Runnable(){
        public void run(){
            armed=false;
            if(!foreground || !awake || playing() || host.getSystemService(AudioManager.class).isMusicActive())return;
            try{
                MediaController m=session();
                if(m!=null){m.getTransportControls().play();return;}
                player.start(plex,new Consumer<Boolean>(){
                    public void accept(Boolean ok){
                        if(!ok && ++attempts<3 && foreground && awake)timer.postDelayed(play,3500);
                    }
                });
            }catch(RuntimeException ignored){}
        }
    };
    public static void event(Activity a,int code){
        Drive d=current;
        if(d==null || d.host!=a)return;
        if(code==1){d.foreground=true;d.wasPlaying=false;d.schedule();}
        if(code==2){d.foreground=false;d.wasPlaying=d.playing();d.stop();}
        if(code==3){d.close();current=null;}
        if(code==4){d.stop();d.armed=false;d.prefs.edit().putBoolean("paused",d.playing()).apply();}
    }
    void close(){stop();host.unregisterReceiver(screen);voice.shutdown();}
    public boolean onJsPrompt(WebView w,String url,String cmd,String value,JsPromptResult result){
        if(!"https://avenue.local/map.html".equals(url)){result.cancel();return true;}
        String out="";
        if("voice".equals(cmd) && ready && value.length()<200)voice.speak(value,0,null,"turn");
        if("quiet".equals(cmd))voice.stop();
        if("settings".equals(cmd))out=prefs.getBoolean("auto",false)+","+prefs.getInt("delay",4000);
        if("delay".equals(cmd)){prefs.edit().putInt("delay","8".equals(value)?8000:4000).apply();schedule();}
        if("auto".equals(cmd)){
            boolean enable="true".equals(value);
            prefs.edit().putBoolean("auto",enable).putBoolean("paused",false).apply();
            stop();armed=enable;schedule();
        }
        if("maps".equals(cmd) && value.length()>0){
            try{
                host.startActivity(new Intent(Intent.ACTION_VIEW,Uri.parse("google.navigation:q="+Uri.encode(value))).setPackage("com.google.android.apps.maps"));
                out="ok";
            }catch(ActivityNotFoundException ignored){}
        }
        result.confirm(out);return true;
    }
}
