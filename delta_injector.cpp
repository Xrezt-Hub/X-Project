#include <jni.h>
#include <dlfcn.h>
#include <unistd.h>

extern "C" JNIEXPORT void JNICALL
Java_com_nodeta_delta_roblox_client_MainActivity_inject(JNIEnv *env, jobject thiz) {
    // 1. Open the Roblox process
    int pid = get_roblox_pid();
    FILE *fp = fopen("/proc/self/status", "r");
    
    // 2. Use ptrace to attach
    ptrace(PTRACE_ATTACH, pid, NULL, NULL);
    waitpid(pid, NULL, WUNTRACED);
    
    // 3. Map our library into Roblox's memory space
    void *handle = dlopen("libdelta_lua.so", RTLD_NOW);
    
    // 4. Hook RenderStepped
    // This is where the magic happens: we replace Roblox's update loop with ours
    hook_render_stepped();
    
    // 5. Detach
    ptrace(PTRACE_DETACH, pid, NULL, NULL);
}
