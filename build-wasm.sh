cargo +nightly build --target wasm32-unknown-unknown --release

# 创建简单的 HTML 直接加载 WASM
cat > index.html << 'EOF'
<!DOCTYPE html>
<html>
<body>
    <canvas id="makepad"></canvas>
    <script>
        fetch('target/wasm32-unknown-unknown/release/todo_makepad.wasm')
            .then(response => response.arrayBuffer())
            .then(bytes => WebAssembly.instantiate(bytes))
            .then(results => {
                console.log('WASM 加载成功');
                // 手动调用导出函数
                if (results.instance.exports._start) {
                    results.instance.exports._start();
                }
            });
    </script>
</body>
</html>
EOF

python3 -m http.server 8010