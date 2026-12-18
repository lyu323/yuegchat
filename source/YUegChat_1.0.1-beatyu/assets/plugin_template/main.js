// ╔══════════════════════════════════╗
// ║  YUegChat 插件开发模板 v1.0  ║
// ║  保存为 .ycplugin (ZIP格式)  ║
// ╚══════════════════════════════════╝

function onLoad() {
    print('✅ Hello World 插件已加载！');
    
    // 注册命令: /hello
    registerCommand('hello', function(args) {
        var name = args[0] || '世界';
        return '你好，' + name + '！欢迎使用 YUegChat 插件系统。';
    });
    
    // 注册命令: /time
    registerCommand('time', function(args) {
        return '当前时间: ' + new Date().toString();
    });
    
    // 注册命令: /calc
    registerCommand('calc', function(args) {
        try {
            var expr = args.join('');
            var result = eval(expr);
            return expr + ' = ' + result;
        } catch(e) {
            return '计算错误: ' + e.message;
        }
    });
    
    // 注册命令: /storage
    registerCommand('storage', function(args) {
        var key = args[0];
        if (!key) return '用法: /storage <key> [value]\n查看/设置持久化存储';
        if (args.length > 1) {
            setStorage(key, args[1]);
            return '已保存: ' + key + ' = ' + args[1];
        }
        var val = getStorage(key);
        return key + ' = ' + (val || '(空)');
    });
    
    // 注册命令: /info
    registerCommand('info', function(args) {
        return '📦 插件: Hello World\n' +
               '📌 版本: 1.0.0\n' +
               '👤 作者: 你的名字\n' +
               '📝 这是YUegChat插件系统的基础模板';
    });
}

function onUnload() {
    print('👋 Hello World 插件已卸载');
}

/*
╔══════════════════════════════════════╗
║         可用 API 参考               ║
╠══════════════════════════════════════╣
║ print(msg)         - 输出文本到终端 ║
║ registerCommand(n,h) - 注册命令     ║
║ getStorage(key)    - 读取持久化数据 ║
║ setStorage(k,v)    - 写入持久化数据 ║
║ httpGet(url)       - HTTP GET请求   ║
║ httpPost(url,body) - HTTP POST请求  ║
║ showToast(msg)     - 弹出提示      ║
║ getAccountId()     - 获取当前账号  ║
╚══════════════════════════════════════╝
*/